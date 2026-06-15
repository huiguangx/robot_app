import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_joystick/flutter_joystick.dart';

import '../controller_view_model.dart';

const double _deadZone = 0.25;

MoveDirection? bucketFromStick(double x, double y) {
  final r = math.sqrt(x * x + y * y);
  if (r < _deadZone) return null;
  if (x.abs() > y.abs()) {
    return x > 0 ? MoveDirection.right : MoveDirection.left;
  }
  return y > 0 ? MoveDirection.down : MoveDirection.up;
}

class JoystickPad extends StatelessWidget {
  const JoystickPad({
    super.key,
    required this.size,
    required this.activeDir,
    required this.onMove,
    required this.onRelease,
  });

  final double size;
  final MoveDirection? activeDir;
  final ValueChanged<MoveDirection?> onMove;
  final VoidCallback onRelease;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Joystick(
        period: const Duration(milliseconds: 50),
        includeInitialAnimation: false,
        base: JoystickBaseWidget(size: size, active: activeDir),
        // Stick 实心黑灰小球。
        stick: _Stick(size: size * 0.30),
        listener: (d) => onMove(bucketFromStick(d.x, d.y)),
        onStickDragEnd: onRelease,
      ),
    );
  }
}

class JoystickBaseWidget extends StatelessWidget {
  const JoystickBaseWidget({
    super.key,
    required this.size,
    required this.active,
  });

  final double size;
  final MoveDirection? active;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: JoystickBasePainter(active: active)),
    );
  }
}

/// Figma 上摇杆是大白玻璃圆 + 内部更亮的圆 + 4 个三角方向标。
class JoystickBasePainter extends CustomPainter {
  JoystickBasePainter({required this.active});
  final MoveDirection? active;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;

    // 1) 外光晕 — Figma 78:1064 用一个 1.8x 的虚化大圆。
    canvas.drawCircle(
      c,
      r * 1.32,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.06)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18),
    );

    // 2) 外圈 dish — 浅玻璃。
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withValues(alpha: 0.22),
            Colors.white.withValues(alpha: 0.10),
          ],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
    canvas.drawCircle(
      c,
      r - 0.5,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = Colors.white.withValues(alpha: 0.35),
    );

    // 3) 内圈 — 更亮一点。
    final innerR = r * 0.78;
    canvas.drawCircle(
      c,
      innerR,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withValues(alpha: 0.32),
            Colors.white.withValues(alpha: 0.18),
          ],
        ).createShader(Rect.fromCircle(center: c, radius: innerR)),
    );
    canvas.drawCircle(
      c,
      innerR - 0.5,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = Colors.white.withValues(alpha: 0.50),
    );

    // 4) 4 个三角方向标 — 紧贴外圈内侧。
    final tickRadius = r * 0.92;
    void tick(MoveDirection dir, double angleRad) {
      final isActive = active == dir;
      final p = Paint()
        ..style = PaintingStyle.fill
        ..color = isActive
            ? Colors.white
            : Colors.white.withValues(alpha: 0.85);
      canvas.save();
      canvas.translate(
        c.dx + tickRadius * math.cos(angleRad),
        c.dy + tickRadius * math.sin(angleRad),
      );
      canvas.rotate(angleRad + math.pi / 2);
      final t = r * 0.07;
      final path = Path()
        ..moveTo(0, -t)
        ..lineTo(t * 0.95, t * 0.7)
        ..lineTo(-t * 0.95, t * 0.7)
        ..close();
      canvas.drawPath(path, p);
      canvas.restore();
    }

    tick(MoveDirection.up, -math.pi / 2);
    tick(MoveDirection.right, 0);
    tick(MoveDirection.down, math.pi / 2);
    tick(MoveDirection.left, math.pi);
  }

  @override
  bool shouldRepaint(covariant JoystickBasePainter old) =>
      old.active != active;
}

/// 实心深色小球，Figma 是中央 33.78×33.78 的实心圆 + 一点高光。
class _Stick extends StatelessWidget {
  const _Stick({required this.size});
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _StickPainter()),
    );
  }
}

class _StickPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;

    // 阴影。
    canvas.drawCircle(
      c.translate(0, 2.5),
      r,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.45)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );
    // 实心球 — 深灰带一点蓝。
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.3, -0.4),
          colors: [Color(0xFF52555E), Color(0xFF1F222A)],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
    // 边线。
    canvas.drawCircle(
      c,
      r - 0.5,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = Colors.white.withValues(alpha: 0.18),
    );
  }

  @override
  bool shouldRepaint(covariant _StickPainter old) => false;
}

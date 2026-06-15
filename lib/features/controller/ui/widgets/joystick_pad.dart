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

/// Figma v2：摇杆变白瓷质感 — 大白圆 + 双层凹槽 + 4 三角 + 中央实心球。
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
        stick: _Stick(size: size * 0.26),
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

class JoystickBasePainter extends CustomPainter {
  JoystickBasePainter({required this.active});
  final MoveDirection? active;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;

    // 1) 落地阴影 — 让白瓷有质量感。
    canvas.drawCircle(
      c.translate(0, 4),
      r * 0.96,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.12)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 16),
    );

    // 2) 主体大白圆。
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.2, -0.3),
          colors: [Color(0xFFFFFFFF), Color(0xFFEEEFF1)],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );

    // 3) 浅描边。
    canvas.drawCircle(
      c,
      r - 0.5,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = const Color(0xFFD9DCE0),
    );

    // 4) 双层凹槽 — Figma 里有两条同心环，外环约 0.86 r，内环 0.62 r。
    void groove(double radius, double w, double alpha) {
      final p = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w
        ..color = const Color(0xFF1F222A).withValues(alpha: alpha);
      canvas.drawCircle(c, radius, p);
    }

    groove(r * 0.86, 1.2, 0.10);
    groove(r * 0.60, 1.0, 0.08);

    // 5) 4 个深色三角方向标 — 紧贴外凹槽内侧。
    final tickRadius = r * 0.74;
    void tick(MoveDirection dir, double angleRad) {
      final isActive = active == dir;
      final p = Paint()
        ..style = PaintingStyle.fill
        ..color = const Color(0xFF1F222A)
            .withValues(alpha: isActive ? 1.0 : 0.55);
      canvas.save();
      canvas.translate(
        c.dx + tickRadius * math.cos(angleRad),
        c.dy + tickRadius * math.sin(angleRad),
      );
      canvas.rotate(angleRad + math.pi / 2);
      final t = r * 0.06;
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

/// 中央实心球 — Figma v2 里是浅灰球，不是深色的了。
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
        ..color = Colors.black.withValues(alpha: 0.18)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );
    // 主体 — 浅灰带高光。
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.3, -0.4),
          colors: [Color(0xFFFAFBFC), Color(0xFFD8DBE0)],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
    // 边线。
    canvas.drawCircle(
      c,
      r - 0.5,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = const Color(0xFFC7CBD2),
    );
    // 中心小点。
    canvas.drawCircle(
      c,
      r * 0.18,
      Paint()..color = const Color(0xFF1F222A).withValues(alpha: 0.20),
    );
  }

  @override
  bool shouldRepaint(covariant _StickPainter old) => false;
}

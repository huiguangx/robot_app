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
  // flutter_joystick: y positive = downward on screen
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      width: size,
      height: size,
      child: Joystick(
        period: const Duration(milliseconds: 50),
        includeInitialAnimation: false,
        base: JoystickBaseWidget(size: size, active: activeDir, isDark: isDark),
        stick: JoystickStickWidget(size: size * 0.36, isDark: isDark),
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
    required this.isDark,
  });

  final double size;
  final MoveDirection? active;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: JoystickBasePainter(active: active, isDark: isDark),
      ),
    );
  }
}

class JoystickStickWidget extends StatelessWidget {
  const JoystickStickWidget({
    super.key,
    required this.size,
    required this.isDark,
  });

  final double size;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: JoystickStickPainter(isDark: isDark)),
    );
  }
}

class JoystickBasePainter extends CustomPainter {
  JoystickBasePainter({required this.active, required this.isDark});

  final MoveDirection? active;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;

    // Outer dish — semi-transparent so the scene shows through.
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = RadialGradient(
          colors: isDark
              ? [
                  const Color(0xFF2A2C33).withValues(alpha: 0.12),
                  const Color(0xFF15161B).withValues(alpha: 0.18),
                ]
              : [
                  const Color(0xFFF2F3F7).withValues(alpha: 0.12),
                  const Color(0xFFC9CCD4).withValues(alpha: 0.18),
                ],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );

    // Outer ring — slightly stronger so the dish edge stays readable.
    canvas.drawCircle(
      c,
      r - 1.5,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = isDark
            ? Colors.white.withValues(alpha: 0.25)
            : Colors.white.withValues(alpha: 0.6),
    );

    // Inner well — hint that this is recessed.
    canvas.drawCircle(
      c,
      r * 0.66,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = Colors.white.withValues(alpha: 0.18),
    );

    // Direction tick triangles, centered around inner well edge.
    final tickRadius = r * 0.86;
    final accent = const Color(0xFF6CC4FF);
    void tick(MoveDirection dir, double angleRad) {
      final isActive = active == dir;
      final glyph = Paint()
        ..style = PaintingStyle.fill
        ..color = isActive
            ? accent.withValues(alpha: 0.85)
            : Colors.white.withValues(alpha: 0.18);
      canvas.save();
      canvas.translate(
        c.dx + tickRadius * math.cos(angleRad),
        c.dy + tickRadius * math.sin(angleRad),
      );
      canvas.rotate(angleRad + math.pi / 2);
      final t = r * 0.06;
      final p = Path()
        ..moveTo(0, -t)
        ..lineTo(t, t * 0.8)
        ..lineTo(-t, t * 0.8)
        ..close();
      canvas.drawPath(p, glyph);
      canvas.restore();
    }

    tick(MoveDirection.up, -math.pi / 2);
    tick(MoveDirection.right, 0);
    tick(MoveDirection.down, math.pi / 2);
    tick(MoveDirection.left, math.pi);
  }

  @override
  bool shouldRepaint(covariant JoystickBasePainter old) =>
      old.active != active || old.isDark != isDark;
}

class JoystickStickPainter extends CustomPainter {
  JoystickStickPainter({required this.isDark});

  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;

    // Drop shadow — lighter so it's not too heavy.
    canvas.drawCircle(
      c.translate(0, 3),
      r,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.35)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );

    // Main cap — semi-transparent gradient.
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDark
              ? [
                  const Color(0xFF4A4E5A).withValues(alpha: 0.5),
                  const Color(0xFF1E2026).withValues(alpha: 0.65),
                ]
              : [
                  const Color(0xFF5A5F6E).withValues(alpha: 0.5),
                  const Color(0xFF2C2F38).withValues(alpha: 0.65),
                ],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );

    // Inner ring.
    canvas.drawCircle(
      c,
      r - 1,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = Colors.black.withValues(alpha: 0.35),
    );

    // Center pip.
    canvas.drawCircle(
      c,
      r * 0.18,
      Paint()..color = Colors.white.withValues(alpha: 0.12),
    );
  }

  @override
  bool shouldRepaint(covariant JoystickStickPainter old) =>
      old.isDark != isDark;
}

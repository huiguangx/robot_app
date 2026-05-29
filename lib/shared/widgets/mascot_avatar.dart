import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../utils/theme_extension.dart';

enum MascotMood { idle, happy, searching }

enum MascotSize { small, medium, large }

/// Round, plush companion-robot mascot — drawn entirely with primitives so
/// it scales without assets. The design intent: looks like a soft pillow with
/// a friendly screen-face.
class MascotAvatar extends StatelessWidget {
  const MascotAvatar({
    super.key,
    this.mood = MascotMood.idle,
    this.size = MascotSize.medium,
    this.animate = true,
  });

  final MascotMood mood;
  final MascotSize size;
  final bool animate;

  double get _diameter => switch (size) {
        MascotSize.small => 56,
        MascotSize.medium => 120,
        MascotSize.large => 220,
      };

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final body = SizedBox(
      width: _diameter,
      height: _diameter * 1.08,
      child: CustomPaint(painter: _MascotPainter(colors: colors, mood: mood)),
    );

    if (!animate) return body;

    return _BreathingWrap(child: body);
  }
}

class _BreathingWrap extends StatefulWidget {
  const _BreathingWrap({required this.child});
  final Widget child;
  @override
  State<_BreathingWrap> createState() => _BreathingWrapState();
}

class _BreathingWrapState extends State<_BreathingWrap>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, child) {
        final t = Curves.easeInOut.transform(_c.value);
        return Transform.translate(
          offset: Offset(0, -2 + 4 * t),
          child: Transform.scale(scale: 0.99 + 0.02 * t, child: child),
        );
      },
      child: widget.child,
    );
  }
}

class _MascotPainter extends CustomPainter {
  _MascotPainter({required this.colors, required this.mood});

  final dynamic colors;
  final MascotMood mood;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Soft shadow puddle.
    final shadowPaint = Paint()
      ..color = colors.textStrong.withValues(alpha: 0.12)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);
    canvas.drawOval(
      Rect.fromCenter(
          center: Offset(w / 2, h * 0.97), width: w * 0.66, height: h * 0.06),
      shadowPaint,
    );

    // Body — pillow oval.
    final bodyRect = Rect.fromLTWH(w * 0.06, h * 0.05, w * 0.88, h * 0.88);
    final bodyPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.2, -0.4),
        radius: 1.1,
        colors: [Colors.white, colors.surfaceSoft as Color],
      ).createShader(bodyRect);
    final bodyPath = Path()
      ..addRRect(RRect.fromRectAndCorners(
        bodyRect,
        topLeft: Radius.circular(w * 0.5),
        topRight: Radius.circular(w * 0.5),
        bottomLeft: Radius.circular(w * 0.42),
        bottomRight: Radius.circular(w * 0.42),
      ));
    canvas.drawPath(bodyPath, bodyPaint);

    // Subtle outline so it reads on cream backgrounds.
    canvas.drawPath(
      bodyPath,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.012
        ..color = (colors.textMuted as Color).withValues(alpha: 0.18),
    );

    // Cheek blush.
    final blush = Paint()
      ..color = (colors.accent as Color).withValues(alpha: 0.35)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, w * 0.04);
    canvas.drawCircle(Offset(w * 0.27, h * 0.55), w * 0.07, blush);
    canvas.drawCircle(Offset(w * 0.73, h * 0.55), w * 0.07, blush);

    // Eyes — change shape with mood.
    final eyePaint = Paint()..color = colors.textStrong as Color;
    final leftEye = Offset(w * 0.34, h * 0.46);
    final rightEye = Offset(w * 0.66, h * 0.46);

    switch (mood) {
      case MascotMood.idle:
        canvas.drawCircle(leftEye, w * 0.055, eyePaint);
        canvas.drawCircle(rightEye, w * 0.055, eyePaint);
        // Sparkle highlights.
        final hl = Paint()..color = Colors.white;
        canvas.drawCircle(
            leftEye.translate(w * 0.018, -w * 0.02), w * 0.018, hl);
        canvas.drawCircle(
            rightEye.translate(w * 0.018, -w * 0.02), w * 0.018, hl);
      case MascotMood.happy:
        // Happy crescent eyes.
        final stroke = Paint()
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeWidth = w * 0.04
          ..color = colors.textStrong as Color;
        for (final c in [leftEye, rightEye]) {
          final rect = Rect.fromCenter(
              center: c.translate(0, w * 0.01),
              width: w * 0.13,
              height: w * 0.10);
          canvas.drawArc(rect, math.pi, math.pi, false, stroke);
        }
      case MascotMood.searching:
        // Wide-open seeking eyes with concentric ring.
        canvas.drawCircle(leftEye, w * 0.06, eyePaint);
        canvas.drawCircle(rightEye, w * 0.06, eyePaint);
        canvas.drawCircle(
          leftEye,
          w * 0.085,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = w * 0.012
            ..color = (colors.brand as Color).withValues(alpha: 0.6),
        );
        canvas.drawCircle(
          rightEye,
          w * 0.085,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = w * 0.012
            ..color = (colors.brand as Color).withValues(alpha: 0.6),
        );
    }

    // Mouth.
    final mouthPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = w * 0.025
      ..color = colors.textStrong as Color;
    final mouthRect = Rect.fromCenter(
        center: Offset(w / 2, h * 0.62), width: w * 0.16, height: w * 0.12);
    canvas.drawArc(mouthRect, 0.2, math.pi - 0.4, false, mouthPaint);

    // A little antenna with a coral bulb on top.
    canvas.drawLine(
      Offset(w / 2, h * 0.10),
      Offset(w / 2, h * 0.02),
      Paint()
        ..strokeWidth = w * 0.018
        ..strokeCap = StrokeCap.round
        ..color = colors.textMuted as Color,
    );
    canvas.drawCircle(
      Offset(w / 2, h * 0.0),
      w * 0.04,
      Paint()..color = colors.accent as Color,
    );
  }

  @override
  bool shouldRepaint(covariant _MascotPainter old) =>
      old.mood != mood || old.colors != colors;
}

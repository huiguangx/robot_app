import 'package:flutter/material.dart';

import '../../../../shared/utils/l10n_extension.dart';
import '../controller_view_model.dart';
import 'action_button.dart';

class ActionButtonCluster extends StatelessWidget {
  const ActionButtonCluster({
    super.key,
    required this.size,
    required this.flashing,
    required this.onTap,
  });

  final double size;
  final ActionButton? flashing;
  final ValueChanged<ActionButton> onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final btnSize = size * 0.30;
    // Distance from dish center to each button center. 0.30 leaves a small
    // breathing margin from the dish edge (~0.05·size) and a comfortable
    // gap between neighbouring buttons (~0.12·size on the diagonals).
    final ringRadius = size * 0.30;

    String label(ActionButton b) => switch (b) {
          ActionButton.eStop => l10n.actionEStop,
          ActionButton.horn => l10n.actionHorn,
          ActionButton.light => l10n.actionLight,
          ActionButton.photo => l10n.actionPhoto,
        };

    IconData icon(ActionButton b) => switch (b) {
          ActionButton.eStop => Icons.stop_circle,
          ActionButton.horn => Icons.volume_up,
          ActionButton.light => Icons.flashlight_on,
          ActionButton.photo => Icons.photo_camera,
        };

    // Single neutral tone — function is conveyed by the icon, not color.
    const buttonTint = Color(0xFF2A2C33);

    Widget button(ActionButton b) => ActionButtonWidget(
          icon: icon(b),
          label: label(b),
          color: buttonTint,
          size: btnSize,
          pressed: flashing == b,
          onPressed: () => onTap(b),
        );

    Widget placed(double dx, double dy, Widget child) => Positioned(
          left: size / 2 + dx - btnSize / 2,
          top: size / 2 + dy - btnSize / 2,
          width: btnSize,
          height: btnSize,
          child: child,
        );

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _DishPainter(isDark: isDark))),
          placed(0, -ringRadius, button(ActionButton.light)),
          placed(ringRadius, 0, button(ActionButton.eStop)),
          placed(0, ringRadius, button(ActionButton.photo)),
          placed(-ringRadius, 0, button(ActionButton.horn)),
        ],
      ),
    );
  }
}

class _DishPainter extends CustomPainter {
  _DishPainter({required this.isDark});
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;
    // Match joystick dish transparency.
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
  }

  @override
  bool shouldRepaint(covariant _DishPainter old) => old.isDark != isDark;
}

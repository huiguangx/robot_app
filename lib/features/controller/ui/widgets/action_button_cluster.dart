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

    // Xbox face-button colors: Y yellow (top), B red (right),
    // A green (bottom), X blue (left).
    Color color(ActionButton b) => switch (b) {
          ActionButton.light => const Color(0xFFEFC72E), // Y, top
          ActionButton.eStop => const Color(0xFFE8443B), // B, right
          ActionButton.photo => const Color(0xFF3CCB4E), // A, bottom
          ActionButton.horn => const Color(0xFF2D8BF0),  // X, left
        };

    Widget button(ActionButton b) => ActionButtonWidget(
          icon: icon(b),
          label: label(b),
          color: color(b),
          size: btnSize,
          pressed: flashing == b,
          onPressed: () => onTap(b),
        );

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _DishPainter(isDark: isDark))),
          // ABXY diamond: Y top, B right, A bottom, X left.
          Align(alignment: const Alignment(0, -0.62), child: button(ActionButton.light)),
          Align(alignment: const Alignment(0.62, 0), child: button(ActionButton.eStop)),
          Align(alignment: const Alignment(0, 0.62), child: button(ActionButton.photo)),
          Align(alignment: const Alignment(-0.62, 0), child: button(ActionButton.horn)),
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
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = RadialGradient(
          colors: isDark
              ? const [Color(0xFF2A2C33), Color(0xFF15161B)]
              : const [Color(0xFFF2F3F7), Color(0xFFC9CCD4)],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
    canvas.drawCircle(
      c,
      r - 1.5,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = isDark
            ? Colors.white.withValues(alpha: 0.06)
            : Colors.white.withValues(alpha: 0.6),
    );
  }

  @override
  bool shouldRepaint(covariant _DishPainter old) => old.isDark != isDark;
}

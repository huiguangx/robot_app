import 'package:flutter/material.dart';

import '../../config/theme.dart';
import '../utils/theme_extension.dart';

/// Primary call-to-action button. Press = subtle scale.
class SoftButton extends StatefulWidget {
  const SoftButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.tone = SoftButtonTone.primary,
    this.minHeight = 52,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final SoftButtonTone tone;
  final double minHeight;

  @override
  State<SoftButton> createState() => _SoftButtonState();
}

enum SoftButtonTone { primary, soft, ghost }

class _SoftButtonState extends State<SoftButton> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final enabled = widget.onPressed != null;
    final (bg, fg, border) = switch (widget.tone) {
      SoftButtonTone.primary => (
          colors.brand,
          Theme.of(context).brightness == Brightness.light
              ? colors.cream
              : colors.textStrong,
          null,
        ),
      SoftButtonTone.soft => (
          colors.surfaceSoft,
          colors.textStrong,
          null,
        ),
      SoftButtonTone.ghost => (
          Colors.transparent,
          colors.brand,
          colors.brand.withValues(alpha: 0.5),
        ),
    };

    return AnimatedScale(
      scale: _down && enabled ? 0.96 : 1,
      duration: const Duration(milliseconds: 140),
      curve: Curves.easeOut,
      child: GestureDetector(
        onTapDown: enabled ? (_) => setState(() => _down = true) : null,
        onTapUp: enabled ? (_) => setState(() => _down = false) : null,
        onTapCancel: enabled ? () => setState(() => _down = false) : null,
        onTap: widget.onPressed,
        child: Container(
          height: widget.minHeight,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: enabled ? bg : bg.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(AppShapes.radiusM),
            border: border == null ? null : Border.all(color: border, width: 1.5),
            boxShadow: widget.tone == SoftButtonTone.primary && enabled
                ? AppShapes.shadow(colors.brand)
                : null,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: 18, color: fg),
                const SizedBox(width: 8),
              ],
              Text(
                widget.label,
                style: TextStyle(
                  color: enabled ? fg : fg.withValues(alpha: 0.5),
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

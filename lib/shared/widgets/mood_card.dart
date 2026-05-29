import 'package:flutter/material.dart';

import '../../config/theme.dart';
import '../utils/theme_extension.dart';

/// Soft, pillowy card. Replaces ad-hoc Card / Container usage.
class MoodCard extends StatelessWidget {
  const MoodCard({
    super.key,
    this.padding = const EdgeInsets.all(20),
    this.color,
    this.borderRadius = AppShapes.radiusXL,
    this.onTap,
    required this.child,
  });

  final EdgeInsetsGeometry padding;
  final Color? color;
  final double borderRadius;
  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final radius = BorderRadius.circular(borderRadius);
    final body = AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? colors.surfaceSoft,
        borderRadius: radius,
        boxShadow: AppShapes.shadow(colors.textStrong),
      ),
      child: child,
    );

    if (onTap == null) return body;

    return Material(
      color: Colors.transparent,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        splashColor: colors.brand.withValues(alpha: 0.10),
        highlightColor: colors.brand.withValues(alpha: 0.06),
        child: body,
      ),
    );
  }
}

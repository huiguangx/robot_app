import 'package:flutter/material.dart';

import '../../../../shared/utils/theme_extension.dart';

/// "社区 / 教学" 那种大灰卡：标题在左上角，主体留白，等内容接入再填。
class ExploreSectionCard extends StatelessWidget {
  const ExploreSectionCard({
    super.key,
    required this.title,
    required this.height,
    this.onTap,
  });

  final String title;
  final double height;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = context.textTheme;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(28),
        child: Ink(
          height: height,
          decoration: BoxDecoration(
            color: colors.surfaceWarm.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 22, 24, 22),
            child: Align(
              alignment: Alignment.topLeft,
              child: Text(
                title,
                style: t.titleLarge?.copyWith(
                  color: colors.textStrong,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

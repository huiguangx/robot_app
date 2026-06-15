import 'package:flutter/material.dart';

import '../../../../shared/utils/theme_extension.dart';

/// "更多功能" 网格里的单元格：圆角灰方块 + 下方居中标题。
class ExploreFeatureTile extends StatelessWidget {
  const ExploreFeatureTile({
    super.key,
    required this.title,
    this.onTap,
  });

  final String title;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = context.textTheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(20),
              child: Ink(
                decoration: BoxDecoration(
                  color: colors.surfaceWarm.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: t.bodyMedium?.copyWith(
            color: colors.textStrong,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';

import '../../../../shared/utils/theme_extension.dart';
import 'explore_feature_tile.dart';

/// "更多功能" 区块外壳：左上标题 + 2 行 3 列等宽方格。
class ExploreFeatureGrid extends StatelessWidget {
  const ExploreFeatureGrid({
    super.key,
    required this.title,
    required this.tiles,
  });

  final String title;
  final List<ExploreTileData> tiles;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = context.textTheme;
    // 内边距和卡片对齐——和上方两个 sectionCard 视觉上一致。
    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceWarm.withValues(alpha: 0.30),
        borderRadius: BorderRadius.circular(28),
      ),
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: t.titleLarge?.copyWith(
              color: colors.textStrong,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 16,
            crossAxisSpacing: 12,
            childAspectRatio: 0.82,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              for (final tile in tiles)
                ExploreFeatureTile(title: tile.title, onTap: tile.onTap),
            ],
          ),
        ],
      ),
    );
  }
}

class ExploreTileData {
  const ExploreTileData({required this.title, this.onTap});
  final String title;
  final VoidCallback? onTap;
}

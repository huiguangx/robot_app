import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../shared/theme/cool_theme.dart';
import '../../../shared/utils/l10n_extension.dart';
import '../../../shared/utils/theme_extension.dart';
import 'explore_view_model.dart';
import 'widgets/explore_feature_grid.dart';
import 'widgets/explore_section_card.dart';

/// 探索页对应 Figma 109-4828：标题 / 社区 / 教学 / 更多功能 2×3 网格。
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CoolThemeScope(
      child: ChangeNotifierProvider(
        create: (_) => ExploreViewModel(),
        child: const _ExploreBody(),
      ),
    );
  }
}

class _ExploreBody extends StatelessWidget {
  const _ExploreBody();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final t = context.textTheme;

    final featureTiles = <ExploreTileData>[
      ExploreTileData(title: l10n.exploreFeatureManualTeach),
      ExploreTileData(title: l10n.exploreFeatureCodeCat),
      ExploreTileData(title: l10n.exploreFeatureMusic),
      ExploreTileData(title: l10n.exploreFeatureAbc),
      ExploreTileData(title: l10n.exploreFeatureAlbum),
      const ExploreTileData(title: ''),
    ];

    return Scaffold(
      backgroundColor: colors.cream,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.exploreTitle,
                style: t.displayMedium?.copyWith(
                  color: colors.textStrong,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 18),
              ExploreSectionCard(
                title: l10n.exploreSectionCommunity,
                height: 200,
              ),
              const SizedBox(height: 16),
              ExploreSectionCard(
                title: l10n.exploreSectionTutorial,
                height: 220,
              ),
              const SizedBox(height: 16),
              ExploreFeatureGrid(
                title: l10n.exploreSectionMore,
                tiles: featureTiles,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

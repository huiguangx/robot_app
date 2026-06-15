import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/theme/cool_theme.dart';
import '../../../shared/utils/l10n_extension.dart';
import '../../../shared/widgets/app_bottom_nav_bar.dart';

/// 三个底部 tab 的外壳：用 [StatefulNavigationShell] 让每个分支独立保留导航栈。
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    return CoolThemeScope(child: Builder(builder: _build));
  }

  Widget _build(BuildContext context) {
    final l10n = context.l10n;
    final items = <AppNavItem>[
      AppNavItem(tab: AppNavTab.home, icon: AppNavIcons.home, label: l10n.tabHome),
      AppNavItem(tab: AppNavTab.explore, icon: AppNavIcons.explore, label: l10n.tabExplore),
      AppNavItem(tab: AppNavTab.profile, icon: AppNavIcons.profile, label: l10n.tabProfile),
    ];

    return Scaffold(
      // 让导航条悬浮在内容上面，避免某些 tab 的背景色和胶囊冲突。
      extendBody: true,
      body: shell,
      bottomNavigationBar: AppBottomNavBar(
        items: items,
        currentIndex: shell.currentIndex,
        onChanged: (i) => shell.goBranch(i, initialLocation: i == shell.currentIndex),
      ),
    );
  }
}

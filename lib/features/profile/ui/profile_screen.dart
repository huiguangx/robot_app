import 'package:flutter/material.dart';

import '../../../shared/utils/l10n_extension.dart';
import '../../../shared/utils/theme_extension.dart';

/// 第三个 tab — 暂时占位，等产品给设计稿后再补。
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = context.textTheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              context.l10n.profileComingSoon,
              style: t.titleMedium?.copyWith(color: colors.textMuted),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}

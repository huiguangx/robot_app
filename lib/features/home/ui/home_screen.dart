import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/eame_app.dart';
import '../../../shared/utils/l10n_extension.dart';
import '../../../shared/utils/theme_extension.dart';
import '../../../shared/widgets/language_toggle.dart';
import '../../../shared/widgets/mascot_avatar.dart';
import '../../../shared/widgets/mood_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final t = context.textTheme;
    final hour = DateTime.now().hour;
    final greeting = hour < 11
        ? l10n.homeGreetingMorning
        : hour < 18
            ? l10n.homeGreetingAfternoon
            : l10n.homeGreetingEvening;

    // Presence probe for the status dot: EameApp is registered in main.dart
    // when a backend is configured, absent in pure-UI previews.
    EameApp? backend;
    try {
      backend = context.read<EameApp>();
    } catch (_) {
      backend = null;
    }
    final isSimulated = backend == null;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    greeting,
                    style: t.labelMedium?.copyWith(
                      color: colors.textMuted,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const LanguageToggle(),
                ],
              ),
              const SizedBox(height: 4),
              Text(l10n.homeMascotPrompt, style: t.displayMedium),
              const SizedBox(height: 24),
              const Center(child: MascotAvatar(size: MascotSize.medium)),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: _ActionTile(
                      tone: colors.brandSoft,
                      title: l10n.homeCardController,
                      hint: l10n.homeCardControllerHint,
                      icon: Icons.gamepad_rounded,
                      onTap: () => context.push('/controller'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _ActionTile(
                      tone: colors.surfaceWarm,
                      title: l10n.homeCardBlocks,
                      hint: l10n.homeCardBlocksHint,
                      icon: Icons.extension_rounded,
                      onTap: () => context.push('/blocks'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              MoodCard(
                color: colors.surfaceWarm,
                onTap: () => context.push('/connectivity'),
                child: Row(
                  children: [
                    Icon(Icons.wifi_tethering_rounded,
                        color: colors.textStrong, size: 22),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Connectivity test',
                        style: t.titleMedium
                            ?.copyWith(color: colors.textStrong),
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded, color: colors.textMuted),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              MoodCard(
                color: colors.surfaceSoft,
                child: Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: isSimulated ? colors.warning : colors.success,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color:
                                (isSimulated ? colors.warning : colors.success)
                                    .withValues(alpha: 0.5),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        isSimulated
                            ? l10n.homeStatusSimulated
                            : l10n.homeStatusOnline,
                        style: t.bodyMedium
                            ?.copyWith(color: colors.textStrong),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.tone,
    required this.title,
    required this.hint,
    required this.icon,
    required this.onTap,
  });
  final Color tone;
  final String title;
  final String hint;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = context.textTheme;
    return MoodCard(
      color: tone,
      onTap: onTap,
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: colors.cream.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: colors.textStrong, size: 24),
          ),
          const SizedBox(height: 18),
          Text(title, style: t.titleLarge),
          const SizedBox(height: 4),
          Text(
            hint,
            style: t.bodyMedium?.copyWith(color: colors.textMuted),
          ),
        ],
      ),
    );
  }
}

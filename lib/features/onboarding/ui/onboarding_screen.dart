import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../shared/utils/l10n_extension.dart';
import '../../../shared/utils/theme_extension.dart';
import '../../../shared/widgets/mascot_avatar.dart';
import '../../../shared/widgets/mood_card.dart';
import '../../../shared/widgets/soft_button.dart';
import 'onboarding_view_model.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OnboardingViewModel(),
      child: const _OnboardingBody(),
    );
  }
}

class _OnboardingBody extends StatelessWidget {
  const _OnboardingBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<OnboardingViewModel>();
    final l10n = context.l10n;
    final colors = context.colors;
    final t = context.textTheme;
    final step = vm.current;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _Dots(index: vm.index, total: vm.total, accent: colors.brand,
                      track: colors.surfaceWarm),
                  TextButton(
                    onPressed: () => context.go('/bluetooth'),
                    child: Text(l10n.onboardingSkip),
                  ),
                ],
              ),
              const Spacer(),
              const MascotAvatar(size: MascotSize.large),
              const SizedBox(height: 36),
              MoodCard(
                color: colors.surfaceSoft,
                padding: const EdgeInsets.fromLTRB(22, 20, 22, 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(step.title(l10n), style: t.titleLarge),
                    const SizedBox(height: 8),
                    Text(
                      step.hint(l10n),
                      style: t.bodyLarge?.copyWith(color: colors.textMuted),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              SoftButton(
                label: vm.isLast ? l10n.onboardingStart : l10n.onboardingNext,
                onPressed: () {
                  if (vm.isLast) {
                    context.go('/bluetooth');
                  } else {
                    vm.next();
                  }
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({
    required this.index,
    required this.total,
    required this.accent,
    required this.track,
  });
  final int index;
  final int total;
  final Color accent;
  final Color track;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(total, (i) {
        final active = i == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          margin: const EdgeInsets.only(right: 6),
          width: active ? 22 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: active ? accent : track,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}

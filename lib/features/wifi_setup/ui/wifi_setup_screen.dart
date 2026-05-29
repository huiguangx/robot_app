import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/robot_repository.dart';
import '../../../shared/utils/l10n_extension.dart';
import '../../../shared/utils/theme_extension.dart';
import '../../../shared/widgets/mascot_avatar.dart';
import '../../../shared/widgets/mood_text_field.dart';
import '../../../shared/widgets/soft_button.dart';
import 'wifi_setup_view_model.dart';

class WifiSetupScreen extends StatelessWidget {
  const WifiSetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => WifiSetupViewModel(
        repository: ctx.read<RobotRepository>(),
      ),
      child: const _WifiSetupBody(),
    );
  }
}

class _WifiSetupBody extends StatelessWidget {
  const _WifiSetupBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<WifiSetupViewModel>();
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wifiTitle)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: switch (vm.state) {
            WifiSetupState.input => _Form(vm: vm),
            WifiSetupState.sending => _Status(
                mood: MascotMood.searching,
                title: l10n.wifiSending,
                hint: l10n.wifiSendingHint,
              ),
            WifiSetupState.success => _Status(
                mood: MascotMood.happy,
                title: l10n.wifiSuccess,
                hint: l10n.wifiSuccessHint,
                action: SoftButton(
                  label: l10n.wifiFinish,
                  onPressed: () => context.go('/'),
                ),
              ),
            WifiSetupState.failed => _Status(
                mood: MascotMood.idle,
                title: vm.errorMessage ?? l10n.wifiSubtitle,
                hint: l10n.wifiSubtitle,
                action: SoftButton(
                  label: l10n.wifiRetry,
                  onPressed: vm.retry,
                ),
              ),
          },
        ),
      ),
    );
  }
}

class _Form extends StatelessWidget {
  const _Form({required this.vm});
  final WifiSetupViewModel vm;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final t = context.textTheme;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          const Center(child: MascotAvatar(size: MascotSize.medium)),
          const SizedBox(height: 24),
          Text(
            l10n.wifiSubtitle,
            style: t.bodyLarge?.copyWith(color: colors.textMuted),
          ),
          const SizedBox(height: 24),
          MoodTextField(
            label: l10n.wifiSsidHint,
            icon: Icons.wifi_rounded,
            onChanged: vm.setSsid,
          ),
          const SizedBox(height: 14),
          MoodTextField(
            label: l10n.wifiPasswordHint,
            icon: Icons.lock_outline_rounded,
            obscureText: true,
            onChanged: vm.setPassword,
          ),
          const SizedBox(height: 32),
          SoftButton(
            label: l10n.wifiSubmit,
            onPressed: vm.canSubmit ? vm.submit : null,
          ),
          const SizedBox(height: 8),
          Center(
            child: TextButton(
              onPressed: () => context.go('/'),
              child: Text(l10n.wifiSkip),
            ),
          ),
        ],
      ),
    );
  }
}

class _Status extends StatelessWidget {
  const _Status({
    required this.mood,
    required this.title,
    required this.hint,
    this.action,
  });
  final MascotMood mood;
  final String title;
  final String hint;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = context.textTheme;
    return Column(
      children: [
        const Spacer(),
        MascotAvatar(mood: mood, size: MascotSize.large),
        const SizedBox(height: 28),
        Text(title, style: t.titleLarge, textAlign: TextAlign.center),
        const SizedBox(height: 8),
        Text(
          hint,
          style: t.bodyLarge?.copyWith(color: colors.textMuted),
          textAlign: TextAlign.center,
        ),
        const Spacer(),
        ?action,
        const SizedBox(height: 24),
      ],
    );
  }
}

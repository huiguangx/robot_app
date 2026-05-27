import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/robot_repository.dart';
import '../../../shared/utils/l10n_extension.dart';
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
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wifiTitle)),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: switch (vm.state) {
          WifiSetupState.input => _buildForm(context, vm),
          WifiSetupState.sending => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 16),
                  Text(l10n.wifiSending),
                ],
              ),
            ),
          WifiSetupState.success => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check_circle, size: 96, color: Colors.green),
                  const SizedBox(height: 16),
                  Text(l10n.wifiSuccess, style: theme.textTheme.titleLarge),
                  const SizedBox(height: 32),
                  FilledButton(
                    onPressed: () => context.go('/'),
                    child: Text(l10n.wifiFinish),
                  ),
                ],
              ),
            ),
          WifiSetupState.failed => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 96, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    vm.errorMessage ?? 'Unknown error',
                    style: theme.textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  FilledButton(
                    onPressed: vm.retry,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
        },
      ),
    );
  }

  Widget _buildForm(BuildContext context, WifiSetupViewModel vm) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 48),
        Text(
          l10n.wifiSubtitle,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: 32),
        TextField(
          decoration: InputDecoration(
            labelText: l10n.wifiSsidHint,
            border: const OutlineInputBorder(),
            prefixIcon: const Icon(Icons.wifi),
          ),
          onChanged: vm.setSsid,
        ),
        const SizedBox(height: 16),
        TextField(
          obscureText: true,
          decoration: InputDecoration(
            labelText: l10n.wifiPasswordHint,
            border: const OutlineInputBorder(),
            prefixIcon: const Icon(Icons.lock_outline),
          ),
          onChanged: vm.setPassword,
        ),
        const SizedBox(height: 32),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: FilledButton(
            onPressed: vm.canSubmit ? vm.submit : null,
            child: Text(l10n.wifiSubmit),
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: TextButton(
            onPressed: () => context.go('/'),
            child: Text(l10n.wifiSkip),
          ),
        ),
      ],
    );
  }
}

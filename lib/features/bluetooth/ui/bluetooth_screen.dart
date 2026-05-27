import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../shared/utils/l10n_extension.dart';
import '../../../l10n/app_localizations.dart';
import 'bluetooth_view_model.dart';

class BluetoothScreen extends StatelessWidget {
  const BluetoothScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => BluetoothViewModel(),
      child: const _BluetoothBody(),
    );
  }
}

class _BluetoothBody extends StatelessWidget {
  const _BluetoothBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<BluetoothViewModel>();
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.bluetoothTitle)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildIcon(vm.state, theme),
            const SizedBox(height: 24),
            Text(
              _statusText(vm.state, l10n),
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 32),
            _buildAction(context, vm),
          ],
        ),
      ),
    );
  }

  Widget _buildIcon(BluetoothState state, ThemeData theme) {
    final (IconData icon, Color color) = switch (state) {
      BluetoothState.scanning => (Icons.bluetooth_searching, theme.colorScheme.primary),
      BluetoothState.found => (Icons.bluetooth, theme.colorScheme.primary),
      BluetoothState.pairing => (Icons.bluetooth_searching, theme.colorScheme.primary),
      BluetoothState.paired => (Icons.bluetooth_connected, Colors.green),
      BluetoothState.poweringOn => (Icons.power, theme.colorScheme.tertiary),
      BluetoothState.poweredOn => (Icons.power, Colors.green),
    };
    return Icon(icon, size: 96, color: color);
  }

  String _statusText(BluetoothState state, AppLocalizations l10n) {
    return switch (state) {
      BluetoothState.scanning => l10n.bluetoothScanning,
      BluetoothState.found => l10n.bluetoothFound,
      BluetoothState.pairing => l10n.bluetoothPairing,
      BluetoothState.paired => l10n.bluetoothPaired,
      BluetoothState.poweringOn => l10n.bluetoothPoweringOn,
      BluetoothState.poweredOn => l10n.bluetoothPoweredOn,
    };
  }

  Widget _buildAction(BuildContext context, BluetoothViewModel vm) {
    final l10n = context.l10n;
    return switch (vm.state) {
      BluetoothState.scanning ||
      BluetoothState.pairing ||
      BluetoothState.poweringOn =>
        const CircularProgressIndicator(),
      BluetoothState.found => FilledButton(
          onPressed: vm.pair,
          child: Text(l10n.bluetoothPair),
        ),
      BluetoothState.paired => FilledButton(
          onPressed: vm.powerOn,
          child: Text(l10n.bluetoothPowerOn),
        ),
      BluetoothState.poweredOn => FilledButton(
          onPressed: () => context.go('/wifi-setup'),
          child: Text(l10n.bluetoothContinue),
        ),
    };
  }
}

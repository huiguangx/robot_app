import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/utils/l10n_extension.dart';
import '../../../shared/utils/theme_extension.dart';
import '../../../shared/widgets/mascot_avatar.dart';
import '../../../shared/widgets/soft_button.dart';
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
    final colors = context.colors;
    final t = context.textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.bluetoothTitle)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              const Spacer(),
              _MascotWithRing(state: vm.state),
              const SizedBox(height: 32),
              Text(
                _statusText(vm.state, l10n),
                style: t.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                _statusHint(vm.state, l10n),
                style: t.bodyLarge?.copyWith(color: colors.textMuted),
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              _Action(state: vm.state, onPair: vm.pair, onPowerOn: vm.powerOn),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  String _statusText(BluetoothState state, AppLocalizations l10n) =>
      switch (state) {
        BluetoothState.scanning => l10n.bluetoothScanning,
        BluetoothState.found => l10n.bluetoothFound,
        BluetoothState.pairing => l10n.bluetoothPairing,
        BluetoothState.paired => l10n.bluetoothPaired,
        BluetoothState.poweringOn => l10n.bluetoothPoweringOn,
        BluetoothState.poweredOn => l10n.bluetoothPoweredOn,
      };

  String _statusHint(BluetoothState state, AppLocalizations l10n) =>
      switch (state) {
        BluetoothState.scanning => l10n.bluetoothScanningHint,
        BluetoothState.found => l10n.bluetoothFoundHint,
        BluetoothState.pairing => l10n.bluetoothPairingHint,
        BluetoothState.paired => l10n.bluetoothPairedHint,
        BluetoothState.poweringOn => l10n.bluetoothPoweringOnHint,
        BluetoothState.poweredOn => l10n.bluetoothPoweredOnHint,
      };
}

class _MascotWithRing extends StatefulWidget {
  const _MascotWithRing({required this.state});
  final BluetoothState state;

  @override
  State<_MascotWithRing> createState() => _MascotWithRingState();
}

class _MascotWithRingState extends State<_MascotWithRing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final mood = switch (widget.state) {
      BluetoothState.scanning ||
      BluetoothState.pairing ||
      BluetoothState.poweringOn =>
        MascotMood.searching,
      BluetoothState.found => MascotMood.idle,
      BluetoothState.paired ||
      BluetoothState.poweredOn =>
        MascotMood.happy,
    };

    final settled = mood == MascotMood.happy;

    return SizedBox(
      width: 260,
      height: 260,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _c,
            builder: (_, _) {
              return CustomPaint(
                size: const Size.square(260),
                painter: _RingPainter(
                  brand: colors.brand,
                  accent: colors.accent,
                  surface: colors.surfaceWarm,
                  progress: _c.value,
                  pulsing: settled,
                  searching: !settled,
                ),
              );
            },
          ),
          MascotAvatar(mood: mood, size: MascotSize.large),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.brand,
    required this.accent,
    required this.surface,
    required this.progress,
    required this.pulsing,
    required this.searching,
  });

  final Color brand;
  final Color accent;
  final Color surface;
  final double progress;
  final bool pulsing;
  final bool searching;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2 - 10;

    canvas.drawCircle(
        c,
        r,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = surface);

    if (searching) {
      final sweep = math.pi * 0.7;
      canvas.drawArc(
        Rect.fromCircle(center: c, radius: r),
        progress * 2 * math.pi,
        sweep,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeWidth = 4
          ..color = brand,
      );
    }

    if (pulsing) {
      final pulse = (0.5 - (progress - 0.5).abs()) * 2;
      canvas.drawCircle(
        c,
        r + pulse * 16,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..color = accent.withValues(alpha: 0.6 * (1 - pulse)),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) => true;
}

class _Action extends StatelessWidget {
  const _Action({
    required this.state,
    required this.onPair,
    required this.onPowerOn,
  });
  final BluetoothState state;
  final Future<void> Function() onPair;
  final Future<void> Function() onPowerOn;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return switch (state) {
      BluetoothState.scanning ||
      BluetoothState.pairing ||
      BluetoothState.poweringOn =>
        const SizedBox(height: 52),
      BluetoothState.found => SoftButton(
          label: l10n.bluetoothPair,
          onPressed: onPair,
        ),
      BluetoothState.paired => SoftButton(
          label: l10n.bluetoothPowerOn,
          onPressed: onPowerOn,
        ),
      BluetoothState.poweredOn => SoftButton(
          label: l10n.bluetoothContinue,
          onPressed: () => context.go('/wifi-setup'),
        ),
    };
  }
}

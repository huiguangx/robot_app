import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/eame/system_repo.dart';
import '../../../data/repositories/eame_app.dart';
import '../../../data/services/grpc_service.dart';
import '../../../features/debug_settings/ui/debug_settings_screen.dart';
import '../../../shared/utils/theme_extension.dart';
import 'connectivity_view_model.dart';

class ConnectivityScreen extends StatefulWidget {
  const ConnectivityScreen({super.key});

  @override
  State<ConnectivityScreen> createState() => _ConnectivityScreenState();
}

class _ConnectivityScreenState extends State<ConnectivityScreen> {
  @override
  Widget build(BuildContext context) {
    SystemRepo? repo;
    String endpoint = 'localhost:50051';
    try {
      repo = context.read<EameApp>().system;
      final grpc = context.read<GrpcService>();
      endpoint = '${grpc.host}:${grpc.port}';
    } catch (_) {
      repo = null;
    }
    return ChangeNotifierProvider(
      // Recreate VM on rebuild after debug-settings reconnect, so probes run
      // against the new channel via the repo we just re-read above.
      key: ValueKey(endpoint),
      create: (_) => ConnectivityViewModel(repo),
      child: _ConnectivityView(
        endpoint: endpoint,
        onOpenDebug: kDebugMode
            ? () async {
                await Navigator.of(context).push(DebugSettingsScreen.route());
                if (mounted) setState(() {});
              }
            : null,
      ),
    );
  }
}

class _ConnectivityView extends StatelessWidget {
  const _ConnectivityView({required this.endpoint, this.onOpenDebug});

  final String endpoint;
  final VoidCallback? onOpenDebug;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ConnectivityViewModel>();
    final colors = context.colors;
    final t = context.textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Connectivity test'),
        actions: [
          if (onOpenDebug != null)
            IconButton(
              tooltip: 'Debug · gRPC endpoint',
              icon: const Icon(Icons.tune_rounded),
              onPressed: onOpenDebug,
            ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'EameApp @ $endpoint',
                style: t.bodyMedium?.copyWith(color: colors.textMuted),
              ),
              const SizedBox(height: 4),
              if (!vm.hasBackend)
                Text(
                  'No backend injected — start the gateway and relaunch.',
                  style: t.bodyMedium?.copyWith(color: colors.warning),
                ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  itemCount: vm.probes.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, i) {
                    final p = vm.probes[i];
                    return _ProbeTile(
                      label: p.label,
                      result: vm.resultFor(p.key),
                      onTap: vm.hasBackend ? () => vm.runOne(p.key) : null,
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed:
                    vm.hasBackend && !vm.running ? () => vm.runAll() : null,
                icon: vm.running
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.bolt_rounded),
                label: Text(vm.running ? 'Testing…' : 'Run all 4'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProbeTile extends StatelessWidget {
  const _ProbeTile({
    required this.label,
    required this.result,
    required this.onTap,
  });

  final String label;
  final ProbeResult result;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = context.textTheme;

    final (Color tone, IconData icon, String subtitle) = switch (result.status) {
      ProbeStatus.success => (
          colors.success,
          Icons.check_circle_rounded,
          result.data ?? 'OK',
        ),
      ProbeStatus.failure => (
          colors.warning,
          Icons.error_rounded,
          '${result.code != null ? '[${result.code}] ' : ''}${result.error ?? 'failed'}',
        ),
      ProbeStatus.running => (colors.textMuted, Icons.sync_rounded, 'calling…'),
      ProbeStatus.idle => (colors.textMuted, Icons.radio_button_unchecked, 'tap to call'),
    };

    return Material(
      color: colors.surfaceSoft,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Row(
            children: [
              if (result.isRunning)
                SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2, color: tone),
                )
              else
                Icon(icon, color: tone, size: 22),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label,
                        style: t.titleMedium
                            ?.copyWith(color: colors.textStrong)),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: t.bodySmall?.copyWith(color: tone),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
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

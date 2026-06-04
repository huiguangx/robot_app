import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/eame/system_repo.dart';
import '../../../data/repositories/eame_app.dart';
import '../../../data/services/endpoint_resolver.dart';
import '../../../data/services/grpc_service.dart';
import '../../../data/services/rpc_result.dart';
import '../../../shared/utils/theme_extension.dart';

/// Debug-only screen for inspecting and overriding the live gRPC endpoint.
///
/// Hard-gated by [kDebugMode]: the entry button on [ConnectivityScreen] only
/// renders in debug builds, and any release build that *did* navigate here
/// (e.g. via deeplink) sees a placeholder explaining why it's disabled. Both
/// layers exist on purpose — `kDebugMode` is the editor-friendly compile-time
/// gate (Flutter's tree-shaker drops the body in release), and the runtime
/// check belt-and-braces against any path that bypasses the navigation guard.
class DebugSettingsScreen extends StatefulWidget {
  const DebugSettingsScreen({super.key});

  static Route<void> route() => MaterialPageRoute(
        builder: (_) => const DebugSettingsScreen(),
      );

  @override
  State<DebugSettingsScreen> createState() => _DebugSettingsScreenState();
}

class _DebugSettingsScreenState extends State<DebugSettingsScreen> {
  final _hostCtrl = TextEditingController();
  final _portCtrl = TextEditingController();
  bool _busy = false;
  String? _status;
  bool _statusOk = true;

  @override
  void initState() {
    super.initState();
    final grpc = context.read<GrpcService>();
    _hostCtrl.text = grpc.host;
    _portCtrl.text = grpc.port.toString();
  }

  @override
  void dispose() {
    _hostCtrl.dispose();
    _portCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final host = _hostCtrl.text.trim();
    final port = int.tryParse(_portCtrl.text.trim()) ?? 0;
    if (host.isEmpty || port <= 0 || port > 65535) {
      setState(() {
        _status = 'Invalid host or port';
        _statusOk = false;
      });
      return;
    }
    setState(() => _busy = true);
    final grpc = context.read<GrpcService>();
    await grpc.reconnect(host: host, port: port);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _status = 'Saved & reconnected → $host:$port';
      _statusOk = true;
    });
  }

  Future<void> _clearOverride() async {
    setState(() => _busy = true);
    await GrpcService.clearOverride();
    if (!mounted) return;
    setState(() {
      _busy = false;
      _status = 'Override cleared. Resolver chain takes over on next launch.';
      _statusOk = true;
    });
  }

  Future<void> _probe() async {
    setState(() {
      _busy = true;
      _status = 'Pinging…';
    });
    final SystemRepo repo = context.read<EameApp>().system;
    final r = await repo.heartbeat();
    if (!mounted) return;
    setState(() {
      _busy = false;
      switch (r) {
        case RpcSuccess(:final data):
          _status = 'heartbeat OK (code ${data.code})';
          _statusOk = true;
        case RpcFailure(:final message, :final code):
          _status = 'heartbeat failed: ${code != null ? '[$code] ' : ''}$message';
          _statusOk = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!kDebugMode) {
      return const Scaffold(
        body: Center(child: Text('Debug settings are disabled in release.')),
      );
    }

    final colors = context.colors;
    final t = context.textTheme;
    final grpc = context.read<GrpcService>();

    return Scaffold(
      appBar: AppBar(title: const Text('Debug · gRPC endpoint')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: [
            Text('Live endpoint',
                style: t.labelLarge?.copyWith(color: colors.textMuted)),
            const SizedBox(height: 4),
            Text(grpc.endpoint, style: t.titleMedium),
            const SizedBox(height: 4),
            FutureBuilder<({String host, int port})?>(
              future: GrpcService.readOverride(),
              builder: (context, snap) => Text(
                snap.data == null
                    ? 'No persisted override'
                    : 'Override stored: ${snap.data!.host}:${snap.data!.port}',
                style: t.bodySmall?.copyWith(color: colors.textMuted),
              ),
            ),
            const SizedBox(height: 24),
            Text('Manual override',
                style: t.labelLarge?.copyWith(color: colors.textMuted)),
            const SizedBox(height: 8),
            TextField(
              controller: _hostCtrl,
              decoration: const InputDecoration(
                labelText: 'Host',
                hintText: 'e.g. 10.204.65.181',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _portCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Port',
                hintText: '50051',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: _busy ? null : _save,
                  icon: const Icon(Icons.save_rounded),
                  label: const Text('Save & reconnect'),
                ),
                OutlinedButton.icon(
                  onPressed: _busy ? null : _probe,
                  icon: const Icon(Icons.bolt_rounded),
                  label: const Text('Ping heartbeat'),
                ),
                OutlinedButton.icon(
                  onPressed: _busy ? null : _clearOverride,
                  icon: const Icon(Icons.delete_outline_rounded),
                  label: const Text('Clear override'),
                ),
              ],
            ),
            if (_status != null) ...[
              const SizedBox(height: 16),
              Text(
                _status!,
                style: t.bodyMedium?.copyWith(
                  color: _statusOk ? colors.success : colors.warning,
                ),
              ),
            ],
            const SizedBox(height: 32),
            const Divider(),
            const SizedBox(height: 12),
            Text('Resolver priority',
                style: t.labelLarge?.copyWith(color: colors.textMuted)),
            const SizedBox(height: 8),
            ...EndpointSource.values.map((s) {
              final desc = switch (s) {
                EndpointSource.override =>
                  'Manual entry above (highest priority).',
                EndpointSource.mdns =>
                  '_biped-robot-mdns._tcp.local. — disabled until backend TXT schema settles.',
                EndpointSource.dartDefine =>
                  '--dart-define=ROBOT_HOST=… baked at build.',
                EndpointSource.fallback => 'localhost:50051 (last resort).',
              };
              return Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text('• ${s.name}: $desc',
                    style: t.bodySmall?.copyWith(color: colors.textMuted)),
              );
            }),
          ],
        ),
      ),
    );
  }
}

import '../../../data/repositories/eame_app_repository.dart';
import '../../../data/services/rpc_result.dart';
import '../../../shared/utils/base_view_model.dart';

enum ProbeStatus { idle, running, success, failure }

/// Result of one connectivity probe (one RPC call).
class ProbeResult {
  final ProbeStatus status;

  /// Human-readable payload on success (e.g. "sn: ABC123").
  final String? data;

  /// Error message on failure.
  final String? error;

  /// gRPC status code on failure, when available.
  final int? code;

  const ProbeResult({
    this.status = ProbeStatus.idle,
    this.data,
    this.error,
    this.code,
  });

  bool get isSuccess => status == ProbeStatus.success;
  bool get isRunning => status == ProbeStatus.running;
}

/// One probe descriptor: a label + the call that produces a [ProbeResult].
class _Probe {
  final String key;
  final String label;
  final Future<ProbeResult> Function() run;
  const _Probe(this.key, this.label, this.run);
}

class ConnectivityViewModel extends BaseViewModel {
  final EameAppRepository? _repo;

  ConnectivityViewModel(this._repo);

  bool get hasBackend => _repo != null;

  /// Per-probe results, keyed by probe key. Read by the view.
  final Map<String, ProbeResult> _results = {};
  ProbeResult resultFor(String key) =>
      _results[key] ?? const ProbeResult();

  bool _running = false;
  bool get running => _running;

  /// Stable list of probes the UI renders, in order.
  late final List<_Probe> _probes = [
    _Probe('heartbeat', 'heartbeat', () async {
      final r = await _repo!.heartbeat();
      return switch (r) {
        RpcSuccess(:final data) =>
          ProbeResult(status: ProbeStatus.success, data: 'code: ${data.code}'),
        RpcFailure(:final message, :final code) =>
          ProbeResult(status: ProbeStatus.failure, error: message, code: code),
      };
    }),
    _Probe('getDeviceSN', 'getDeviceSN', () async {
      final r = await _repo!.getDeviceSN();
      return switch (r) {
        RpcSuccess(:final data) => ProbeResult(
            status: ProbeStatus.success,
            data: 'sn: ${data.sn.isEmpty ? '(empty)' : data.sn}',
          ),
        RpcFailure(:final message, :final code) =>
          ProbeResult(status: ProbeStatus.failure, error: message, code: code),
      };
    }),
    _Probe('getVersionNum', 'getVersionNum', () async {
      final r = await _repo!.getVersionNum();
      return switch (r) {
        RpcSuccess(:final data) =>
          ProbeResult(status: ProbeStatus.success, data: 'num: ${data.num}'),
        RpcFailure(:final message, :final code) =>
          ProbeResult(status: ProbeStatus.failure, error: message, code: code),
      };
    }),
    _Probe('checkConfigs', 'checkCommonConfigsUpdate', () async {
      final r = await _repo!.checkCommonConfigsUpdate();
      return switch (r) {
        RpcSuccess(:final data) => ProbeResult(
            status: ProbeStatus.success,
            data: 'version: ${data.version.isEmpty ? '(empty)' : data.version}',
          ),
        RpcFailure(:final message, :final code) =>
          ProbeResult(status: ProbeStatus.failure, error: message, code: code),
      };
    }),
  ];

  List<({String key, String label})> get probes =>
      _probes.map((p) => (key: p.key, label: p.label)).toList();

  /// Run all four probes sequentially, updating UI after each.
  Future<void> runAll() async {
    if (_repo == null || _running) return;
    _running = true;
    for (final p in _probes) {
      _results[p.key] = const ProbeResult(status: ProbeStatus.running);
    }
    notifyListeners();

    for (final p in _probes) {
      _results[p.key] = const ProbeResult(status: ProbeStatus.running);
      notifyListeners();
      _results[p.key] = await p.run();
      notifyListeners();
    }

    _running = false;
    notifyListeners();
  }

  /// Run a single probe by key.
  Future<void> runOne(String key) async {
    if (_repo == null) return;
    final probe = _probes.firstWhere((p) => p.key == key);
    _results[key] = const ProbeResult(status: ProbeStatus.running);
    notifyListeners();
    _results[key] = await probe.run();
    notifyListeners();
  }
}

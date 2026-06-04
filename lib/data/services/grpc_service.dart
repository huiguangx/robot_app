import 'package:grpc/grpc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../generated/eame_app.pbgrpc.dart';
import '../../generated/robot.pbgrpc.dart';

/// Long-lived gRPC connection holder.
///
/// Owns one [ClientChannel] at a time. The channel can be **replaced at
/// runtime** via [reconnect] — useful for the debug-settings override and for
/// mDNS-driven robot switching. Listeners registered with [addOnChannelReplaced]
/// are notified after the new channel is in place so they can re-subscribe to
/// long-lived server streams (e.g. [RobotStateStore]).
///
/// `host` / `port` reflect the live target; the last manually-overridden values
/// are persisted to [SharedPreferences] so the app reconnects to the same
/// robot on the next launch.
class GrpcService {
  ClientChannel? _channel;
  RobotServiceClient? _robotClient;
  EameAppClient? _eameAppClient;

  final List<void Function()> _onChannelReplaced = [];

  GrpcService({required this.host, this.port = 50051});

  String host;
  int port;

  String get endpoint => '$host:$port';

  ClientChannel get channel {
    _channel ??= ClientChannel(
      host,
      port: port,
      options: const ChannelOptions(
        credentials: ChannelCredentials.insecure(),
      ),
    );
    return _channel!;
  }

  RobotServiceClient get robotClient =>
      _robotClient ??= RobotServiceClient(channel);

  EameAppClient get eameAppClient =>
      _eameAppClient ??= EameAppClient(channel);

  /// Register a callback to run after the channel has been replaced.
  /// Returns a disposer that unregisters the callback.
  void Function() addOnChannelReplaced(void Function() cb) {
    _onChannelReplaced.add(cb);
    return () => _onChannelReplaced.remove(cb);
  }

  /// Point the service at a new (host, port). Closes the old channel, clears
  /// the cached clients, persists the override to [SharedPreferences], and
  /// notifies listeners so they can resubscribe.
  ///
  /// Idempotent: a no-op if the target is unchanged.
  Future<void> reconnect({required String host, int port = 50051}) async {
    if (host == this.host && port == this.port && _channel != null) return;
    final old = _channel;
    _channel = null;
    _robotClient = null;
    _eameAppClient = null;
    this.host = host;
    this.port = port;
    // Force-create the new channel before notifying listeners so callbacks
    // that read [channel] / [eameAppClient] hit the new one.
    channel;
    await old?.shutdown();
    await persistOverride(host: host, port: port);
    for (final cb in List.of(_onChannelReplaced)) {
      cb();
    }
  }

  /// Clear the manual override so the next launch falls back through the
  /// resolver chain (mDNS → dart-define → default). Does NOT reconnect — the
  /// current channel keeps working until the app restarts or [reconnect] is
  /// called.
  static Future<void> clearOverride() async {
    final sp = await SharedPreferences.getInstance();
    await sp.remove(_kHostKey);
    await sp.remove(_kPortKey);
  }

  static Future<void> persistOverride({
    required String host,
    required int port,
  }) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_kHostKey, host);
    await sp.setInt(_kPortKey, port);
  }

  /// Returns the persisted (host, port) override, or null if none.
  static Future<({String host, int port})?> readOverride() async {
    final sp = await SharedPreferences.getInstance();
    final host = sp.getString(_kHostKey);
    final port = sp.getInt(_kPortKey);
    if (host == null || host.isEmpty || port == null) return null;
    return (host: host, port: port);
  }

  Future<void> dispose() async {
    await _channel?.shutdown();
    _channel = null;
    _robotClient = null;
    _eameAppClient = null;
    _onChannelReplaced.clear();
  }

  static const _kHostKey = 'grpc_override_host';
  static const _kPortKey = 'grpc_override_port';
}

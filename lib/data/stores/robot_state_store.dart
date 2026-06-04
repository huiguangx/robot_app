import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../generated/eame_app.pbgrpc.dart';
import '../../shared/utils/app_logger.dart';
import '../services/grpc_service.dart';

/// Single owner of the long-lived `subscribeRobotState` stream.
///
/// The backend exposes robot telemetry (battery, mode, pose, alarms, …) as one
/// server-side stream. Many widgets care about different slices of it, so this
/// store subscribes **once** for the whole app, caches the latest [RobotState],
/// and exposes derived getters. Widgets `watch` this [ChangeNotifier] instead
/// of opening their own gRPC streams.
///
/// On stream error/close it schedules a reconnect with a capped backoff, so a
/// flaky link self-heals without UI code intervening.
class RobotStateStore extends ChangeNotifier {
  final GrpcService _grpc;
  final String senderIp;

  StreamSubscription<RobotState>? _sub;
  Timer? _reconnectTimer;
  bool _started = false;
  bool _disposed = false;
  Duration _backoff = _minBackoff;

  static const _minBackoff = Duration(seconds: 1);
  static const _maxBackoff = Duration(seconds: 15);

  RobotStateStore(this._grpc, {this.senderIp = ''});

  RobotState? _state;
  Object? _connectionError;

  /// Latest snapshot, or null before the first frame arrives.
  RobotState? get state => _state;

  /// True once at least one frame has been received and the link is healthy.
  bool get isConnected => _state != null && _connectionError == null;

  /// Last stream error, cleared on the next successful frame.
  Object? get connectionError => _connectionError;

  // --- derived getters (null-safe over [state]) ---
  BatteryState? get battery =>
      _state != null && _state!.hasBatteryState() ? _state!.batteryState : null;
  CheckoutMode_request_Mode? get mode => _state?.robotMode;
  Pose2D? get pose => _state?.robotPose;
  MajorAlarm? get majorAlarm =>
      _state != null && _state!.hasMajorAlarm() ? _state!.majorAlarm : null;
  bool get isMapping => _state?.isMapping ?? false;
  bool get isOtaUpgrading => _state?.otaUpgrading ?? false;
  bool get isLocalized => _state?.localizationSucceed ?? false;
  int get wifiSignal => _state?.wifiSignalStrength ?? 0;
  int get currentGaitId => _state?.gaitId ?? 0;
  int get currentOrderId => _state?.orderId ?? 0;
  TTSState? get ttsState =>
      _state != null && _state!.hasTtsState() ? _state!.ttsState : null;

  /// Begin streaming. Idempotent — repeated calls are ignored.
  void start() {
    if (_started || _disposed) return;
    _started = true;
    _connect();
  }

  void _connect() {
    _reconnectTimer?.cancel();
    _sub?.cancel();
    final stream = _grpc.eameAppClient
        .subscribeRobotState(EmptyRequest(senderIp: senderIp));
    _sub = stream.listen(
      (s) {
        _state = s;
        _connectionError = null;
        _backoff = _minBackoff; // healthy frame → reset backoff
        notifyListeners();
      },
      onError: _onDisconnect,
      onDone: () => _onDisconnect('stream closed'),
      cancelOnError: true,
    );
  }

  void _onDisconnect(Object error, [StackTrace? _]) {
    if (_disposed) return;
    _connectionError = error;
    notifyListeners();
    log.w('robot state stream lost: $error — retrying in '
        '${_backoff.inMilliseconds}ms', category: 'robot-state');
    _reconnectTimer = Timer(_backoff, () {
      if (_disposed) return;
      _backoff = Duration(
        milliseconds:
            (_backoff.inMilliseconds * 2).clamp(0, _maxBackoff.inMilliseconds),
      );
      _connect();
    });
  }

  /// Tear down the stream (e.g. on logout). [start] can be called again after.
  void stop() {
    _reconnectTimer?.cancel();
    _sub?.cancel();
    _sub = null;
    _started = false;
    _backoff = _minBackoff;
  }

  /// Hook for [GrpcService.addOnChannelReplaced]: when the underlying channel
  /// is swapped (debug override, mDNS switch), drop the old stream and resub
  /// against the new channel — but only if we were already streaming.
  void onChannelReplaced() {
    if (!_started || _disposed) return;
    _state = null;
    _connectionError = null;
    _backoff = _minBackoff;
    notifyListeners();
    _connect();
  }

  @override
  void dispose() {
    _disposed = true;
    _reconnectTimer?.cancel();
    _sub?.cancel();
    super.dispose();
  }
}

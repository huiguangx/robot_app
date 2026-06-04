import '../../../generated/eame_app.pbgrpc.dart';
import '../../services/rpc_result.dart';
import 'eame_repo_base.dart';

/// System / device-level RPCs: liveness, identity, wifi, time, volume, OTA,
/// common configs, session control. Maps to the "APP专用" + "公共" basics.
class SystemRepo extends EameRepoBase {
  const SystemRepo(super.grpc, {super.senderIp});

  // --- liveness & identity ---
  Future<RpcResult<Result>> heartbeat() => safeCall(() => client.heartbeat(empty));

  Future<RpcResult<DeviceSN>> getDeviceSN() =>
      safeCall(() => client.getDeviceSN(empty));

  Future<RpcResult<VersionNum>> getVersionNum() =>
      unwrap(() => client.getVersionNum(empty), (r) => r.result);

  // --- session / connection ---
  Future<RpcResult<Result>> sessionCtrl({
    required String receiverIp,
    required bool connect,
    SessionRequest_ConnectionType? connectionType,
  }) {
    final req = SessionRequest(
      senderIp: senderIp,
      receiverIp: receiverIp,
      sessionCtrl: connect,
    );
    if (connectionType != null) req.connectionType = connectionType.value;
    return safeCall(() => client.sessionCtrl(req));
  }

  // --- volume ---
  Future<RpcResult<Result>> setVolume(int volume) =>
      safeCall(() => client.setVolume(Volume(senderIp: senderIp, volume: volume)));

  Future<RpcResult<VolumeResponse>> getVolume() =>
      unwrap(() => client.getVolume(empty), (r) => r.result);

  // --- wifi (saved list) & time zone ---
  Future<RpcResult<SavedWifiList>> getSavedWifiList() =>
      safeCall(() => client.getSavedWifiList(empty));

  Future<RpcResult<Result>> delOneSavedWifi(String ssid) => safeCall(
      () => client.delOneSavedWifi(OneSavedWifi(senderIp: senderIp, ssid: ssid)));

  Future<RpcResult<Result>> setTimeZone(String timeZone) => safeCall(() =>
      client.setTimeZone(SetTimeZone(senderIp: senderIp, timeZone: timeZone)));

  // --- common configs ---
  Future<RpcResult<CommonConfigsResponse>> getCommonConfigs(
          Localization localization) =>
      unwrap(
        () => client.getCommonConfigs(
            CommonConfigsRequest(localization: localization)),
        (r) => r.result,
      );

  Future<RpcResult<CheckConfigsUpdateResponse>> checkCommonConfigsUpdate() =>
      unwrap(() => client.checkCommonConfigsUpdate(empty), (r) => r.result);

  // --- OTA ---
  Future<RpcResult<GetOtaTypeRes>> getOtaType() =>
      unwrap(() => client.getOtaType(empty), (r) => r.result);

  Future<RpcResult<Result>> setOtaType(OtaType_OTA_TYPE type) => safeCall(
        () => client.setOtaType(SetOtaTypeReq(
          senderIp: senderIp,
          otaType: OtaType(otaType: type.value),
        )),
      );

  Future<RpcResult<CheckUpdate>> checkUpdate() =>
      unwrap(() => client.checkUpdate(empty), (r) => r.result);

  Future<RpcResult<Result>> doUpdate({
    required String url,
    required String newVersion,
  }) =>
      safeCall(() => client.doUpdate(
          OtaRequest(senderIp: senderIp, url: url, newVersion: newVersion)));

  /// On-demand stream: OTA progress. Caller cancels the subscription.
  Stream<UpdateState> getUpdateState() => client.getUpdateState(empty);
}

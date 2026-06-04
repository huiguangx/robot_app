import '../../../generated/eame_app.pbgrpc.dart';
import '../../services/rpc_result.dart';
import 'eame_repo_base.dart';

/// Audio / TTS, voice config, custom audio, media files, Scratch, RGBD
/// calibration and SDK camera + bridge-channel controls. Groups the remaining
/// media-ish RPCs from "APP专用" + "SDK专用".
class MediaRepo extends EameRepoBase {
  const MediaRepo(super.grpc, {super.senderIp});

  // --- TTS (new, general purpose) ---
  Future<RpcResult<Result>> updateTts({required String id, required String content}) =>
      safeCall(() => client.updateTts(UpdateTts(id: id, content: content)));

  Future<RpcResult<Result>> ctrlTts({
    required String id,
    required TtsActionEntity_Action action,
  }) =>
      safeCall(() => client.ctrlTts(TtsActionEntity(id: id, action: action)));

  Future<RpcResult<TtsDurationResponse>> getTtsDuration({
    required String id,
    required String content,
  }) =>
      unwrap(
        () => client.getTtsDuration(UpdateTts(id: id, content: content)),
        (r) => r.result,
      );

  // --- TTS (SDK) ---
  Future<RpcResult<Result>> playTts({
    required String id,
    required String content,
    TtsCommand_TtsPriority priority = TtsCommand_TtsPriority.HIGH,
    TtsCommand_TtsMode mode = TtsCommand_TtsMode.CLEARTOP,
  }) =>
      safeCall(() => client.playTts(TtsCommand(
            senderIp: senderIp,
            id: id,
            content: content,
            priority: priority,
            mode: mode,
          )));

  Future<RpcResult<Result>> stopTts() => safeCall(() => client.stopTts(empty));

  // --- voice config ---
  Future<RpcResult<VoiceConfigInfo>> getVoiceConfig() =>
      unwrap(() => client.getVoiceConfig(empty), (r) => r.result);

  /// [region] e.g. "苏州吴中区".
  Future<RpcResult<VoiceConfigInfo>> getVoiceConfig2(String region) => unwrap(
        () => client.getVoiceConfig2(BaseMsgString(senderIp: senderIp, data: region)),
        (r) => r.result,
      );

  Future<RpcResult<Result>> setVoiceConfig({
    required String data,
    String modelData = '',
  }) =>
      safeCall(() => client.setVoiceConfig(
          SetVoiceConfig_Request(data: data, modelData: modelData)));

  // --- custom audio ---
  Future<RpcResult<Result>> sendCustomAudio(CustomAudio audio) =>
      safeCall(() => client.sendCustomAudio(audio));

  Future<RpcResult<CustomAudio>> gainCustomAudio() =>
      safeCall(() => client.gainCustomAudio(empty));

  // --- media files & feedback ---
  Future<RpcResult<Result>> deleteMediaFile({
    required int mediaFileType,
    required List<String> fileNames,
  }) =>
      safeCall(() => client.deleteMediaFile(DeleteMediaFile(
            senderIp: senderIp,
            mediaFileType: mediaFileType,
            mediaFileName: fileNames,
          )));

  Future<RpcResult<Result>> mediaActionFeedback({
    required MediaInfo_MediaAction action,
    required MediaInfo_MediaState state,
  }) =>
      safeCall(() =>
          client.mediaActionFeedback(MediaInfo(action: action, state: state)));

  // --- Scratch ---
  Future<RpcResult<Result>> scratchRun(ScratchRunRequest request) {
    request.senderIp = senderIp;
    return safeCall(() => client.scratchRun(request));
  }

  Future<RpcResult<Result>> scratchStop(String vpTaskId) => safeCall(
      () => client.scratchStop(ScracthStopReuqest(vpTaskId: vpTaskId)));

  /// Server-stream: Scratch run status. On-demand.
  Stream<ScratchRuningStatus> subscribeScratchRuningStatus() =>
      client.subscribeScratchRuningStatus(empty);

  // --- RGBD calibration (server-stream) ---
  Stream<CalibrationState> rgbdCalibration() => client.rgbdCalibration(empty);

  // --- remote-controller TTS switch ---
  Future<RpcResult<Result>> setRcTtsSwitch(bool on) => safeCall(
      () => client.setRcTtsSwitch(BaseMsgBool(senderIp: senderIp, data: on)));

  Future<RpcResult<BaseMsgBool>> getRcTtsSwitch() =>
      safeCall(() => client.getRcTtsSwitch(empty));

  // --- SDK: cameras & bridge channels ---
  Future<RpcResult<Result>> openRgbdCamera() =>
      safeCall(() => client.openRgbdCamera(empty));
  Future<RpcResult<Result>> closeRgbdCamera() =>
      safeCall(() => client.closeRgbdCamera(empty));
  Future<RpcResult<Result>> openBinocularCamera() =>
      safeCall(() => client.openBinocularCamera(empty));
  Future<RpcResult<Result>> closeBinocularCamera() =>
      safeCall(() => client.closeBinocularCamera(empty));

  Future<RpcResult<Result>> setChannelBridgeSwitch(
          List<BridgeSwitchStatus> status) =>
      safeCall(() => client.setChannelBridgeSwitch(
          BridgeSwitchRequest(senderIp: senderIp, status: status)));

  Future<RpcResult<BridgeSwitchResponse>> getChannelBridgeSwitch() =>
      safeCall(() => client.getChannelBridgeSwitch(empty));
}

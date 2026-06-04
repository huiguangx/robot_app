import '../../../generated/eame_app.pbgrpc.dart';
import '../../services/rpc_result.dart';
import 'eame_repo_base.dart';

/// Mapping, map management, geofencing (virtual walls / forbidden zones /
/// obstacles), localization, SLAM & navigation. Maps to map-related "公共" +
/// "SDK专用" RPCs.
class MapRepo extends EameRepoBase {
  const MapRepo(super.grpc, {super.senderIp});

  // --- map info ---
  Future<RpcResult<AllMapInfoResponse>> getAllMapInfo() =>
      unwrap(() => client.getAllMapInfo(empty), (r) => r.result);

  // --- mapping ---
  /// [MappingCmd.cmd] is an int; pass [MappingCmd_CMD].value. [cmdParam] holds
  /// the save-map parameter for the SAVE_* commands.
  Future<RpcResult<Result>> mappingCmd({
    required MappingCmd_CMD cmd,
    String cmdParam = '',
  }) =>
      safeCall(() => client.mappingCmd(MappingCmd(
            senderIp: senderIp,
            cmd: cmd.value,
            cmdParam: cmdParam,
          )));

  /// Server-stream: live mapping point cloud (humanoid). On-demand.
  Stream<PointCloud2> subMappingData() => client.subMappingData(empty);

  // --- map manager (L1: delete/rename/set-default) ---
  Future<RpcResult<Result>> mapManagerL1({
    required MapManagerL1_CMD cmd,
    String param1 = '',
    String param2 = '',
  }) =>
      safeCall(() => client.mapManagerL1(MapManagerL1(
            senderIp: senderIp,
            cmd: cmd.value,
            cmdParam1: param1,
            cmdParam2: param2,
          )));

  /// L2: list/delete/enable inside a two-level folder structure.
  Future<RpcResult<MapManagerL2Result>> mapManagerL2({
    required MapManagerL2_CMD cmd,
    String folderL1 = '',
    String folderL2 = '',
  }) =>
      unwrap(
        () => client.mapManagerL2(MapManagerL2(
          senderIp: senderIp,
          cmd: cmd.value,
          folderL1: folderL1,
          folderL2: folderL2,
        )),
        (r) => Result(code: r.code, message: r.message),
      );

  // --- localization ---
  Future<RpcResult<Result>> initialPose(Pose2D pose) => safeCall(
      () => client.initialPose(InitialPose(senderIp: senderIp, pose: pose)));

  // --- geofencing (heavy nested payloads → accept the built message) ---
  Future<RpcResult<OneMapInfoResponse>> setVirtualWall(
          SetVirtualWallRequest request) =>
      unwrap(() {
        request.senderIp = senderIp;
        return client.setVirtualWall(request);
      }, (r) => r.result);

  Future<RpcResult<OneMapInfoResponse>> setForbiddenZone(
          ForbiddenZoneRequest request) =>
      unwrap(() => client.setForbiddenZone(request), (r) => r.result);

  Future<RpcResult<OneMapInfoResponse>> setObstacle(ObstacleRequest request) =>
      unwrap(() => client.setObstacle(request), (r) => r.result);

  Future<RpcResult<OneMapInfoResponse>> wipeMapNoise(
          MapNoiseWipeRequest request) =>
      unwrap(() => client.wipeMapNoise(request), (r) => r.result);

  // --- SLAM / navigation (SDK) ---
  Future<RpcResult<Result>> setSlamMode({
    required SlamMode mode,
    String reusedMapPath = '',
  }) =>
      safeCall(() => client.setSlamMode(SetSlamModeRequest(
            senderIp: senderIp,
            mode: mode,
            reusedMapPath: reusedMapPath,
          )));

  Future<RpcResult<Result>> setNavMode({
    required NavMode mode,
    String dir = '',
  }) =>
      safeCall(() => client
          .setNavMode(SetNavModeRequest(senderIp: senderIp, mode: mode, dir: dir)));

  Future<RpcResult<Result>> setTargetGoal({
    required int goalId,
    required String frameId,
    required Vector3 position,
    required Quaternion orientation,
  }) =>
      safeCall(() => client.setTargetGoal(SetTargetGoalRequest(
            senderIp: senderIp,
            goalId: goalId,
            frameId: frameId,
            position: position,
            orientation: orientation,
          )));

  Future<RpcResult<Result>> sendNavTaskCmd(TaskCmd cmd) => safeCall(() =>
      client.sendNavTaskCmd(SendNavTaskCmdRequest(senderIp: senderIp, cmd: cmd)));

  Future<RpcResult<getPointCloudMapResponse>> getPointCloudMap() =>
      unwrap(() => client.getPointCloudMap(empty), (r) => r.result);

  Future<RpcResult<Result>> enablePerception(bool active) => safeCall(() =>
      client.enablePerception(
          enablePerceptionRequest(senderIp: senderIp, isActive: active)));
}

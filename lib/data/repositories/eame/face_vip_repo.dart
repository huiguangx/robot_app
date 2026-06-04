import '../../../generated/eame_app.pbgrpc.dart';
import '../../services/rpc_result.dart';
import 'eame_repo_base.dart';

/// Face registration, user white/black lists, detection-box stream and the VIP
/// reception library. Maps to the face/VIP parts of "APP专用".
class FaceVipRepo extends EameRepoBase {
  const FaceVipRepo(super.grpc, {super.senderIp});

  // --- face registration ---
  /// [userName] / [renameUserName] are required by specific [cmd]s — see the
  /// proto's FaceRegisterCmd.CMD comments.
  Future<RpcResult<Result>> faceRegisterCmd({
    required FaceRegisterCmd_CMD cmd,
    String userName = '',
    String renameUserName = '',
  }) =>
      safeCall(() => client.faceRegisterCmd(FaceRegisterCmd(
            senderIp: senderIp,
            cmd: cmd.value,
            userName: userName,
            renameUserName: renameUserName,
          )));

  /// Server-stream: live face-registration feedback. On-demand.
  Stream<FaceRegisterStatus> subfaceRegisterStatus() =>
      client.subfaceRegisterStatus(empty);

  /// Server-stream: scene-camera detection boxes (tracking / face). On-demand.
  Stream<DetectionBoxes> subscribeDetectionBox() =>
      client.subscribeDetectionBox(empty);

  Future<RpcResult<UserList>> getUserList() =>
      safeCall(() => client.getUserList(empty));

  // --- VIP library ---
  Future<RpcResult<VipLibResponse>> getVipLib() =>
      unwrap(() => client.getVipLib(empty), (r) => r.result);

  Future<RpcResult<VipFaceImgs>> getVipFaceImgs(String vipId) => unwrap(
        () => client.getVipFaceImgs(BaseMsgString(senderIp: senderIp, data: vipId)),
        (r) => r.result,
      );

  Future<RpcResult<VipLibResponse>> createNewVipClient(
          VipClientCreateRequest request) =>
      unwrap(() => client.createNewVipClient(request), (r) => r.result);

  Future<RpcResult<VipLibResponse>> editVipClientById(
          VipClientEditRequest request) =>
      unwrap(() => client.editVipClientById(request), (r) => r.result);
}

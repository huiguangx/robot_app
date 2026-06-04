import 'package:fixnum/fixnum.dart';

import '../../../generated/eame_app.pbgrpc.dart';
import '../../services/rpc_result.dart';
import 'eame_repo_base.dart';

/// Motion control: mode switching, rocker, head/arm jogging, gait & specific
/// orders, motion speed config. Maps to the movement parts of "APP专用" + "公共".
class MotionRepo extends EameRepoBase {
  const MotionRepo(super.grpc, {super.senderIp});

  /// Server-stream: switch motion mode and observe feedback. On-demand.
  Stream<CheckoutMode_respond> setMode(int mode) => client
      .setMode(CheckoutMode_request(senderIp: senderIp, mode: mode));

  /// Client-stream: feed rocker samples, resolves once with the final [Result].
  Future<RpcResult<Result>> sendRockerCtl(Stream<Rocker> samples) =>
      safeCall(() => client.sendRockerCtl(samples));

  // --- head / arm jogging ---
  Future<RpcResult<Result>> sendHeadCtl({
    required HeadCtlNew_BUTTON_TYPE button,
    required bool pressed,
  }) =>
      safeCall(() => client.sendHeadCtlNew(HeadCtlNew(
            senderIp: senderIp,
            buttonType: button.value,
            buttonState: pressed,
          )));

  Future<RpcResult<Result>> sendArmCtrl({
    required ArmCtrl_ARM_TYPE arm,
    required int jointIndex,
    required ArmCtrl_BUTTON_TYPE button,
    required bool pressed,
    required int speedLevel,
  }) =>
      safeCall(() => client.sendArmCtrl(ArmCtrl(
            senderIp: senderIp,
            armType: arm.value,
            jntIndex: jointIndex,
            buttonType: button.value,
            buttonState: pressed,
            speedLevel: speedLevel,
          )));

  /// Direct head pose (SDK): angles in radians.
  Future<RpcResult<Result>> headMove({
    required double shakeAngle,
    required double nodAngle,
  }) =>
      safeCall(() => client.headMove(HeadMoveRequest(
            senderIp: senderIp,
            shakeAngle: shakeAngle,
            nodAngle: nodAngle,
          )));

  // --- gait velocity ratio ---
  Future<RpcResult<Result>> setGaitVelRatio(List<GaitVelRatio> ratios) =>
      safeCall(() =>
          client.setGaitVelRatio(SetGaitVelRatioArray(ratioArray: ratios)));

  Future<RpcResult<GetGaitVelRatioCfgArray>> getGaitVelRatio() =>
      unwrap(() => client.getGaitVelRatio(empty), (r) => r.result);

  // --- head move speed gear ---
  Future<RpcResult<Result>> setHeadMoveSpeed(HEAD_SPEED_GEAR gear) => safeCall(
      () => client.setHeadMoveSpeed(HeadSpeed(senderIp: senderIp, headSpeedGear: gear)));

  Future<RpcResult<HeadSpeedResponse>> getHeadMoveSpeed() =>
      unwrap(() => client.getHeadMoveSpeed(empty), (r) => r.result);

  // --- swing-arm toggle ---
  Future<RpcResult<BaseMsgBool>> getSwingArm() =>
      safeCall(() => client.getSwingArm(empty));

  Future<RpcResult<Result>> setSwingArm(bool on) => safeCall(
      () => client.setSwingArm(BaseMsgBool(senderIp: senderIp, data: on)));

  // --- gait / order primitives ---
  Future<RpcResult<Result>> sendRobotAction({
    required int actionId,
    required ActionType actionType,
    int? sendTimestampMs,
  }) {
    final req = ActionRequest(actionId: actionId, actionType: actionType);
    if (sendTimestampMs != null) {
      req.sendTimestampMs = Int64(sendTimestampMs);
    }
    return safeCall(() => client.sendRobotAction(req));
  }

  Future<RpcResult<Result>> sendSpecificGait(SpecificGaitType gait) =>
      safeCall(() => client.sendSpecificGait(SpecificGaitRequest(gait: gait)));

  Future<RpcResult<CurrentGait>> getCurrentGait() =>
      safeCall(() => client.getCurrentGait(empty));

  Future<RpcResult<Result>> sendSpecificOrder(SpecificOrderType order) =>
      safeCall(
          () => client.sendSpecificOrder(SpecificOrderRequest(order: order)));

  // --- motion-order speed ratios ---
  Future<RpcResult<Result>> setMotionOrderSpeed(
          List<MotionOrderSpeedRatio> configs) =>
      safeCall(() =>
          client.setMotionOrderSpeed(MotionOrderSpeedConfig(configs: configs)));

  Future<RpcResult<MotionOrderSpeedConfig>> getMotionOrderSpeed() =>
      safeCall(() => client.getMotionOrderSpeed(empty));

  // --- full-body movement (dance / boxing) ---
  /// Server-stream: run a full-body movement, observe progress. On-demand.
  Stream<MovementResponse> setFullbodyMovement(int movementId) =>
      client.setFullbodyMovement(MovementRequest(movementId: movementId));

  Future<RpcResult<MovementMusicResponse>> getFullbodyMovementMusic() =>
      unwrap(() => client.getFullbodyMovementMusic(empty), (r) => r.result);

  Future<RpcResult<Result>> setFullbodyMovementMusic(bool enable) => safeCall(
      () => client.setFullbodyMovementMusic(
          MovementMusicRequest(enableMusic: enable)));

  // --- motion capture ---
  /// Server-stream: motion-capture session state. On-demand.
  Stream<MocapState> setMocapCmd({
    required MocapCmd_MOCAP_CMD cmd,
    String mocapIp = '',
  }) =>
      client.setMocapCmd(MocapCmd(mocapCmd: cmd, mocapIp: mocapIp));
}

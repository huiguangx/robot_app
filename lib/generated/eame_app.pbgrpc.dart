// This is a generated file - do not edit.
//
// Generated from eame_app.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'eame_app.pb.dart' as $0;

export 'eame_app.pb.dart';

@$pb.GrpcServiceName('eame_zs_app.EameApp')
class EameAppClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  EameAppClient(super.channel, {super.options, super.interceptors});

  /// 设置机器人的运动模式
  $grpc.ResponseStream<$0.CheckoutMode_respond> setMode(
    $0.CheckoutMode_request request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$setMode, $async.Stream.fromIterable([request]),
        options: options);
  }

  /// 设置跟随图像
  $grpc.ResponseFuture<$0.Result> setTrackImage(
    $0.NeedTrackImage request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setTrackImage, request, options: options);
  }

  /// head控制
  $grpc.ResponseFuture<$0.Result> sendHeadCtlNew(
    $0.HeadCtlNew request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$sendHeadCtlNew, request, options: options);
  }

  /// arm控制
  $grpc.ResponseFuture<$0.Result> sendArmCtrl(
    $0.ArmCtrl request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$sendArmCtrl, request, options: options);
  }

  /// 设置步态速度系数
  $grpc.ResponseFuture<$0.Result> setGaitVelRatio(
    $0.SetGaitVelRatioArray request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setGaitVelRatio, request, options: options);
  }

  /// 获取步态速度系数
  $grpc.ResponseFuture<$0.GetGaitVelRatioCfgArray> getGaitVelRatio(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getGaitVelRatio, request, options: options);
  }

  /// 设置转头速度
  $grpc.ResponseFuture<$0.Result> setHeadMoveSpeed(
    $0.HeadSpeed request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setHeadMoveSpeed, request, options: options);
  }

  /// 获取转头速度
  $grpc.ResponseFuture<$0.HeadSpeedResponse> getHeadMoveSpeed(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getHeadMoveSpeed, request, options: options);
  }

  /// 设置虚拟墙
  $grpc.ResponseFuture<$0.OneMapInfoResponse> setVirtualWall(
    $0.SetVirtualWallRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setVirtualWall, request, options: options);
  }

  /// 获取用户列表
  $grpc.ResponseFuture<$0.UserList> getUserList(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getUserList, request, options: options);
  }

  /// 人脸录入命令
  $grpc.ResponseFuture<$0.Result> faceRegisterCmd(
    $0.FaceRegisterCmd request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$faceRegisterCmd, request, options: options);
  }

  /// 获取设备SN号
  $grpc.ResponseFuture<$0.DeviceSN> getDeviceSN(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getDeviceSN, request, options: options);
  }

  /// 获取保存的wifi列表
  $grpc.ResponseFuture<$0.SavedWifiList> getSavedWifiList(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getSavedWifiList, request, options: options);
  }

  /// 设置时区
  $grpc.ResponseFuture<$0.Result> setTimeZone(
    $0.SetTimeZone request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setTimeZone, request, options: options);
  }

  /// 删除已保存wifi列表中的某个wifi
  $grpc.ResponseFuture<$0.Result> delOneSavedWifi(
    $0.OneSavedWifi request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$delOneSavedWifi, request, options: options);
  }

  /// 获取姿态展示行进摆臂开关状态
  $grpc.ResponseFuture<$0.BaseMsgBool> getSwingArm(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getSwingArm, request, options: options);
  }

  /// 开启、关闭姿态展示行进摆臂
  $grpc.ResponseFuture<$0.Result> setSwingArm(
    $0.BaseMsgBool request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setSwingArm, request, options: options);
  }

  /// 遥控器语音播报开关（不影响动作播报）
  $grpc.ResponseFuture<$0.Result> setRcTtsSwitch(
    $0.BaseMsgBool request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setRcTtsSwitch, request, options: options);
  }

  /// 遥控器语音播报状态查询
  $grpc.ResponseFuture<$0.BaseMsgBool> getRcTtsSwitch(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getRcTtsSwitch, request, options: options);
  }

  /// 心跳检测
  $grpc.ResponseFuture<$0.Result> heartbeat(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$heartbeat, request, options: options);
  }

  /// Scratch运行
  $grpc.ResponseFuture<$0.Result> scratchRun(
    $0.ScratchRunRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$scratchRun, request, options: options);
  }

  /// Scratch停止
  $grpc.ResponseFuture<$0.Result> scratchStop(
    $0.ScracthStopReuqest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$scratchStop, request, options: options);
  }

  /// 读取ota更新方式：手动/自动
  $grpc.ResponseFuture<$0.GetOtaTypeRes> getOtaType(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getOtaType, request, options: options);
  }

  /// 设置ota更新方式：手动/自动
  $grpc.ResponseFuture<$0.Result> setOtaType(
    $0.SetOtaTypeReq request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setOtaType, request, options: options);
  }

  /// 检查版本升级
  $grpc.ResponseFuture<$0.CheckUpdate> checkUpdate(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$checkUpdate, request, options: options);
  }

  /// 获取语音配置, 参数data为地区信息，如苏州吴中区
  $grpc.ResponseFuture<$0.VoiceConfigInfo> getVoiceConfig2(
    $0.BaseMsgString request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getVoiceConfig2, request, options: options);
  }

  $grpc.ResponseFuture<$0.VoiceConfigInfo> getVoiceConfig(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getVoiceConfig, request, options: options);
  }

  $grpc.ResponseFuture<$0.Result> setVoiceConfig(
    $0.SetVoiceConfig_Request request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setVoiceConfig, request, options: options);
  }

  /// 删除图片和视频文件
  $grpc.ResponseFuture<$0.Result> deleteMediaFile(
    $0.DeleteMediaFile request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteMediaFile, request, options: options);
  }

  /// RGBD标定
  $grpc.ResponseStream<$0.CalibrationState> rgbdCalibration(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$rgbdCalibration, $async.Stream.fromIterable([request]),
        options: options);
  }

  /// 升级软件版本
  $grpc.ResponseFuture<$0.Result> doUpdate(
    $0.OtaRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$doUpdate, request, options: options);
  }

  /// 获取升级状态
  $grpc.ResponseStream<$0.UpdateState> getUpdateState(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$getUpdateState, $async.Stream.fromIterable([request]),
        options: options);
  }

  /// 订阅场景相机数据
  $grpc.ResponseStream<$0.DetectionBoxes> subscribeDetectionBox(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$subscribeDetectionBox, $async.Stream.fromIterable([request]),
        options: options);
  }

  /// 人脸录入实时反馈
  $grpc.ResponseStream<$0.FaceRegisterStatus> subfaceRegisterStatus(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$subfaceRegisterStatus, $async.Stream.fromIterable([request]),
        options: options);
  }

  /// 订阅所建立的地图(人形)
  $grpc.ResponseStream<$0.PointCloud2> subMappingData(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$subMappingData, $async.Stream.fromIterable([request]),
        options: options);
  }

  /// 新增监听 - mode 切换为 scr
  /// Scratch运行状态
  $grpc.ResponseStream<$0.ScratchRuningStatus> subscribeScratchRuningStatus(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$subscribeScratchRuningStatus, $async.Stream.fromIterable([request]),
        options: options);
  }

  /// 上报媒体动作
  $grpc.ResponseFuture<$0.Result> mediaActionFeedback(
    $0.MediaInfo request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$mediaActionFeedback, request, options: options);
  }

  $grpc.ResponseFuture<$0.Result> sendCustomAudio(
    $0.CustomAudio request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$sendCustomAudio, request, options: options);
  }

  $grpc.ResponseFuture<$0.CustomAudio> gainCustomAudio(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$gainCustomAudio, request, options: options);
  }

  /// 设置特技动作速度倍率
  $grpc.ResponseFuture<$0.Result> setMotionOrderSpeed(
    $0.MotionOrderSpeedConfig request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setMotionOrderSpeed, request, options: options);
  }

  $grpc.ResponseFuture<$0.MotionOrderSpeedConfig> getMotionOrderSpeed(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getMotionOrderSpeed, request, options: options);
  }

  $grpc.ResponseStream<$0.MocapState> setMocapCmd(
    $0.MocapCmd request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$setMocapCmd, $async.Stream.fromIterable([request]),
        options: options);
  }

  $grpc.ResponseFuture<$0.VersionNum> getVersionNum(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getVersionNum, request, options: options);
  }

  /// 获取CommonConfigs
  $grpc.ResponseFuture<$0.CommonConfigsResponse> getCommonConfigs(
    $0.CommonConfigsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getCommonConfigs, request, options: options);
  }

  /// 检查是否需要更新CommonConfigs
  $grpc.ResponseFuture<$0.CheckConfigsUpdateResponse> checkCommonConfigsUpdate(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$checkCommonConfigsUpdate, request,
        options: options);
  }

  /// 设置单一的序列指令(手势、步态)
  $grpc.ResponseFuture<$0.Result> sendRobotAction(
    $0.ActionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$sendRobotAction, request, options: options);
  }

  /// 设置全身动作(舞蹈、拳击)
  $grpc.ResponseStream<$0.MovementResponse> setFullbodyMovement(
    $0.MovementRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$setFullbodyMovement, $async.Stream.fromIterable([request]),
        options: options);
  }

  /// 获取全身动作音乐
  $grpc.ResponseFuture<$0.MovementMusicResponse> getFullbodyMovementMusic(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getFullbodyMovementMusic, request,
        options: options);
  }

  /// 设置全身动作音乐
  $grpc.ResponseFuture<$0.Result> setFullbodyMovementMusic(
    $0.MovementMusicRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setFullbodyMovementMusic, request,
        options: options);
  }

  /// 禁区
  $grpc.ResponseFuture<$0.OneMapInfoResponse> setForbiddenZone(
    $0.ForbiddenZoneRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setForbiddenZone, request, options: options);
  }

  /// 障碍物
  $grpc.ResponseFuture<$0.OneMapInfoResponse> setObstacle(
    $0.ObstacleRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setObstacle, request, options: options);
  }

  /// 获取Vip管理库全部内容
  $grpc.ResponseFuture<$0.VipLibResponse> getVipLib(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getVipLib, request, options: options);
  }

  /// 获取单个VIP客户的人脸数据
  $grpc.ResponseFuture<$0.VipFaceImgs> getVipFaceImgs(
    $0.BaseMsgString request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getVipFaceImgs, request, options: options);
  }

  /// 创建一个新的VIP客户
  $grpc.ResponseFuture<$0.VipLibResponse> createNewVipClient(
    $0.VipClientCreateRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createNewVipClient, request, options: options);
  }

  /// 对一个已有的VIP客户进行编辑
  $grpc.ResponseFuture<$0.VipLibResponse> editVipClientById(
    $0.VipClientEditRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$editVipClientById, request, options: options);
  }

  /// 拖动示教接口-开始
  ///  获取动作列表
  $grpc.ResponseFuture<$0.TrajListResponse> getTrajList(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getTrajList, request, options: options);
  }

  /// 删除轨迹
  $grpc.ResponseFuture<$0.Result> deleteTraj(
    $0.TrajDeleteRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteTraj, request, options: options);
  }

  /// 获取动作详情
  $grpc.ResponseFuture<$0.TrajDetailResponse> getTrajDetail(
    $0.TrajDetailRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getTrajDetail, request, options: options);
  }

  /// 轨迹生成
  $grpc.ResponseStream<$0.TrajGenResponse> trajGen(
    $async.Stream<$0.TrajGenRequest> request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(_$trajGen, request, options: options);
  }

  /// 轨迹生成控制命令
  $grpc.ResponseFuture<$0.TrajGenCmdResponse> trajGenCmd(
    $0.TrajGenCmdRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$trajGenCmd, request, options: options);
  }

  /// 轨迹优化
  $grpc.ResponseFuture<$0.Result> trajOpt(
    $0.TrajOptRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$trajOpt, request, options: options);
  }

  /// 轨迹播放
  $grpc.ResponseStream<$0.TrajPlayResponse> trajPlay(
    $async.Stream<$0.TrajPlayRequest> request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(_$trajPlay, request, options: options);
  }

  /// 轨迹播放控制命令
  $grpc.ResponseFuture<$0.Result> trajPlayCmd(
    $0.TrajPlayCmdRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$trajPlayCmd, request, options: options);
  }

  /// 更新TTS内容（新版通用）
  $grpc.ResponseFuture<$0.Result> updateTts(
    $0.UpdateTts request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateTts, request, options: options);
  }

  /// 开始or停止TTS播报（新版通用）
  $grpc.ResponseFuture<$0.Result> ctrlTts(
    $0.TtsActionEntity request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$ctrlTts, request, options: options);
  }

  /// 获取TTS播报时长（新版通用）
  $grpc.ResponseFuture<$0.TtsDurationResponse> getTtsDuration(
    $0.UpdateTts request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getTtsDuration, request, options: options);
  }

  /// ***************导览模式 start***************
  /// 更新导览任务
  $grpc.ResponseFuture<$0.UpdateGuideTaskResponse> updateGuideTask(
    $0.UpdateGuideTask request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateGuideTask, request, options: options);
  }

  /// 更新导览的TTS内容（Deprecated）
  $grpc.ResponseFuture<$0.Result> updateTtsForGuide(
    $0.UpdateTts request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateTtsForGuide, request, options: options);
  }

  /// 开始or停止TTS播报（Deprecated）
  $grpc.ResponseStream<$0.CtrlTtsResponse> ctrlTtsForGuide(
    $0.TtsActionEntity request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$ctrlTtsForGuide, $async.Stream.fromIterable([request]),
        options: options);
  }

  /// 获取TTS播报时长（Deprecated）
  $grpc.ResponseFuture<$0.TtsDurationResponse> getTtsDurationForGuide(
    $0.UpdateTts request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getTtsDurationForGuide, request,
        options: options);
  }

  /// 获取导览动作列表
  $grpc.ResponseFuture<$0.GuideActionsResponse> getGuideActions(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getGuideActions, request, options: options);
  }

  /// 获取导览表情列表
  $grpc.ResponseFuture<$0.GuideExpressionsResponse> getGuideExpressions(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getGuideExpressions, request, options: options);
  }

  /// 执行导览任务命令
  $grpc.ResponseFuture<$0.Result> executeGuideTaskCmd(
    $0.GuideTaskCmd request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$executeGuideTaskCmd, request, options: options);
  }

  /// 订阅导览任务状态
  $grpc.ResponseStream<$0.GuideTaskState> subGuideTaskState(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$subGuideTaskState, $async.Stream.fromIterable([request]),
        options: options);
  }

  /// 播放自定义语音
  $grpc.ResponseFuture<$0.Result> playTts(
    $0.TtsCommand request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$playTts, request, options: options);
  }

  /// 停止播放播音
  $grpc.ResponseFuture<$0.Result> stopTts(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$stopTts, request, options: options);
  }

  /// 打开RGBD相机
  $grpc.ResponseFuture<$0.Result> openRgbdCamera(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$openRgbdCamera, request, options: options);
  }

  /// 关闭RGBD相机
  $grpc.ResponseFuture<$0.Result> closeRgbdCamera(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$closeRgbdCamera, request, options: options);
  }

  /// 打开双目相机
  $grpc.ResponseFuture<$0.Result> openBinocularCamera(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$openBinocularCamera, request, options: options);
  }

  /// 关闭双目相机
  $grpc.ResponseFuture<$0.Result> closeBinocularCamera(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$closeBinocularCamera, request, options: options);
  }

  /// 设置桥接通道打开状态
  $grpc.ResponseFuture<$0.Result> setChannelBridgeSwitch(
    $0.BridgeSwitchRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setChannelBridgeSwitch, request,
        options: options);
  }

  /// 获取桥接通道打开状态
  $grpc.ResponseFuture<$0.BridgeSwitchResponse> getChannelBridgeSwitch(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getChannelBridgeSwitch, request,
        options: options);
  }

  /// 头部运动
  $grpc.ResponseFuture<$0.Result> headMove(
    $0.HeadMoveRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$headMove, request, options: options);
  }

  /// 设置SLAM模式
  $grpc.ResponseFuture<$0.Result> setSlamMode(
    $0.SetSlamModeRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setSlamMode, request, options: options);
  }

  /// 设置导航模式
  $grpc.ResponseFuture<$0.Result> setNavMode(
    $0.SetNavModeRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setNavMode, request, options: options);
  }

  /// 设置目标点并开始导航
  $grpc.ResponseFuture<$0.Result> setTargetGoal(
    $0.SetTargetGoalRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setTargetGoal, request, options: options);
  }

  /// 控制导航任务
  $grpc.ResponseFuture<$0.Result> sendNavTaskCmd(
    $0.SendNavTaskCmdRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$sendNavTaskCmd, request, options: options);
  }

  /// 获取当前地图全量点云地图数据
  $grpc.ResponseFuture<$0.getPointCloudMapResponse> getPointCloudMap(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getPointCloudMap, request, options: options);
  }

  /// 控制感知开关状态
  $grpc.ResponseFuture<$0.Result> enablePerception(
    $0.enablePerceptionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$enablePerception, request, options: options);
  }

  /// grpc连接控制
  $grpc.ResponseFuture<$0.Result> sessionCtrl(
    $0.SessionRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$sessionCtrl, request, options: options);
  }

  /// 摇杆控制
  $grpc.ResponseFuture<$0.Result> sendRockerCtl(
    $async.Stream<$0.Rocker> request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(_$sendRockerCtl, request, options: options)
        .single;
  }

  /// 设置系统音量
  $grpc.ResponseFuture<$0.Result> setVolume(
    $0.Volume request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$setVolume, request, options: options);
  }

  /// 获取系统音量
  $grpc.ResponseFuture<$0.VolumeResponse> getVolume(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getVolume, request, options: options);
  }

  /// 设置特定的步态:目前app没有使用该接口
  $grpc.ResponseFuture<$0.Result> sendSpecificGait(
    $0.SpecificGaitRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$sendSpecificGait, request, options: options);
  }

  /// 获取当前步态
  $grpc.ResponseFuture<$0.CurrentGait> getCurrentGait(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getCurrentGait, request, options: options);
  }

  /// 设置特定的特技（指令）：目前app只使用了“站立103、开始手臂单关节控制”
  $grpc.ResponseFuture<$0.Result> sendSpecificOrder(
    $0.SpecificOrderRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$sendSpecificOrder, request, options: options);
  }

  /// 订阅机器人状态数据
  $grpc.ResponseStream<$0.RobotState> subscribeRobotState(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$subscribeRobotState, $async.Stream.fromIterable([request]),
        options: options);
  }

  /// 地图点云擦除
  $grpc.ResponseFuture<$0.OneMapInfoResponse> wipeMapNoise(
    $0.MapNoiseWipeRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$wipeMapNoise, request, options: options);
  }

  /// 初始定位
  $grpc.ResponseFuture<$0.Result> initialPose(
    $0.InitialPose request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$initialPose, request, options: options);
  }

  /// 建图相关
  $grpc.ResponseFuture<$0.Result> mappingCmd(
    $0.MappingCmd request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$mappingCmd, request, options: options);
  }

  /// 地图管理一级文件夹
  $grpc.ResponseFuture<$0.Result> mapManagerL1(
    $0.MapManagerL1 request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$mapManagerL1, request, options: options);
  }

  /// 地图管理二级文件夹
  $grpc.ResponseFuture<$0.MapManagerL2Result> mapManagerL2(
    $0.MapManagerL2 request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$mapManagerL2, request, options: options);
  }

  /// 获取所有地图信息
  $grpc.ResponseFuture<$0.AllMapInfoResponse> getAllMapInfo(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getAllMapInfo, request, options: options);
  }

  // method descriptors

  static final _$setMode =
      $grpc.ClientMethod<$0.CheckoutMode_request, $0.CheckoutMode_respond>(
          '/eame_zs_app.EameApp/setMode',
          ($0.CheckoutMode_request value) => value.writeToBuffer(),
          $0.CheckoutMode_respond.fromBuffer);
  static final _$setTrackImage =
      $grpc.ClientMethod<$0.NeedTrackImage, $0.Result>(
          '/eame_zs_app.EameApp/setTrackImage',
          ($0.NeedTrackImage value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$sendHeadCtlNew = $grpc.ClientMethod<$0.HeadCtlNew, $0.Result>(
      '/eame_zs_app.EameApp/sendHeadCtlNew',
      ($0.HeadCtlNew value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$sendArmCtrl = $grpc.ClientMethod<$0.ArmCtrl, $0.Result>(
      '/eame_zs_app.EameApp/sendArmCtrl',
      ($0.ArmCtrl value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$setGaitVelRatio =
      $grpc.ClientMethod<$0.SetGaitVelRatioArray, $0.Result>(
          '/eame_zs_app.EameApp/setGaitVelRatio',
          ($0.SetGaitVelRatioArray value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$getGaitVelRatio =
      $grpc.ClientMethod<$0.EmptyRequest, $0.GetGaitVelRatioCfgArray>(
          '/eame_zs_app.EameApp/getGaitVelRatio',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.GetGaitVelRatioCfgArray.fromBuffer);
  static final _$setHeadMoveSpeed = $grpc.ClientMethod<$0.HeadSpeed, $0.Result>(
      '/eame_zs_app.EameApp/setHeadMoveSpeed',
      ($0.HeadSpeed value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$getHeadMoveSpeed =
      $grpc.ClientMethod<$0.EmptyRequest, $0.HeadSpeedResponse>(
          '/eame_zs_app.EameApp/getHeadMoveSpeed',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.HeadSpeedResponse.fromBuffer);
  static final _$setVirtualWall =
      $grpc.ClientMethod<$0.SetVirtualWallRequest, $0.OneMapInfoResponse>(
          '/eame_zs_app.EameApp/setVirtualWall',
          ($0.SetVirtualWallRequest value) => value.writeToBuffer(),
          $0.OneMapInfoResponse.fromBuffer);
  static final _$getUserList = $grpc.ClientMethod<$0.EmptyRequest, $0.UserList>(
      '/eame_zs_app.EameApp/getUserList',
      ($0.EmptyRequest value) => value.writeToBuffer(),
      $0.UserList.fromBuffer);
  static final _$faceRegisterCmd =
      $grpc.ClientMethod<$0.FaceRegisterCmd, $0.Result>(
          '/eame_zs_app.EameApp/faceRegisterCmd',
          ($0.FaceRegisterCmd value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$getDeviceSN = $grpc.ClientMethod<$0.EmptyRequest, $0.DeviceSN>(
      '/eame_zs_app.EameApp/getDeviceSN',
      ($0.EmptyRequest value) => value.writeToBuffer(),
      $0.DeviceSN.fromBuffer);
  static final _$getSavedWifiList =
      $grpc.ClientMethod<$0.EmptyRequest, $0.SavedWifiList>(
          '/eame_zs_app.EameApp/getSavedWifiList',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.SavedWifiList.fromBuffer);
  static final _$setTimeZone = $grpc.ClientMethod<$0.SetTimeZone, $0.Result>(
      '/eame_zs_app.EameApp/setTimeZone',
      ($0.SetTimeZone value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$delOneSavedWifi =
      $grpc.ClientMethod<$0.OneSavedWifi, $0.Result>(
          '/eame_zs_app.EameApp/delOneSavedWifi',
          ($0.OneSavedWifi value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$getSwingArm =
      $grpc.ClientMethod<$0.EmptyRequest, $0.BaseMsgBool>(
          '/eame_zs_app.EameApp/getSwingArm',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.BaseMsgBool.fromBuffer);
  static final _$setSwingArm = $grpc.ClientMethod<$0.BaseMsgBool, $0.Result>(
      '/eame_zs_app.EameApp/setSwingArm',
      ($0.BaseMsgBool value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$setRcTtsSwitch = $grpc.ClientMethod<$0.BaseMsgBool, $0.Result>(
      '/eame_zs_app.EameApp/setRcTtsSwitch',
      ($0.BaseMsgBool value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$getRcTtsSwitch =
      $grpc.ClientMethod<$0.EmptyRequest, $0.BaseMsgBool>(
          '/eame_zs_app.EameApp/getRcTtsSwitch',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.BaseMsgBool.fromBuffer);
  static final _$heartbeat = $grpc.ClientMethod<$0.EmptyRequest, $0.Result>(
      '/eame_zs_app.EameApp/heartbeat',
      ($0.EmptyRequest value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$scratchRun =
      $grpc.ClientMethod<$0.ScratchRunRequest, $0.Result>(
          '/eame_zs_app.EameApp/scratchRun',
          ($0.ScratchRunRequest value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$scratchStop =
      $grpc.ClientMethod<$0.ScracthStopReuqest, $0.Result>(
          '/eame_zs_app.EameApp/scratchStop',
          ($0.ScracthStopReuqest value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$getOtaType =
      $grpc.ClientMethod<$0.EmptyRequest, $0.GetOtaTypeRes>(
          '/eame_zs_app.EameApp/getOtaType',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.GetOtaTypeRes.fromBuffer);
  static final _$setOtaType = $grpc.ClientMethod<$0.SetOtaTypeReq, $0.Result>(
      '/eame_zs_app.EameApp/setOtaType',
      ($0.SetOtaTypeReq value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$checkUpdate =
      $grpc.ClientMethod<$0.EmptyRequest, $0.CheckUpdate>(
          '/eame_zs_app.EameApp/checkUpdate',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.CheckUpdate.fromBuffer);
  static final _$getVoiceConfig2 =
      $grpc.ClientMethod<$0.BaseMsgString, $0.VoiceConfigInfo>(
          '/eame_zs_app.EameApp/getVoiceConfig2',
          ($0.BaseMsgString value) => value.writeToBuffer(),
          $0.VoiceConfigInfo.fromBuffer);
  static final _$getVoiceConfig =
      $grpc.ClientMethod<$0.EmptyRequest, $0.VoiceConfigInfo>(
          '/eame_zs_app.EameApp/getVoiceConfig',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.VoiceConfigInfo.fromBuffer);
  static final _$setVoiceConfig =
      $grpc.ClientMethod<$0.SetVoiceConfig_Request, $0.Result>(
          '/eame_zs_app.EameApp/setVoiceConfig',
          ($0.SetVoiceConfig_Request value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$deleteMediaFile =
      $grpc.ClientMethod<$0.DeleteMediaFile, $0.Result>(
          '/eame_zs_app.EameApp/deleteMediaFile',
          ($0.DeleteMediaFile value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$rgbdCalibration =
      $grpc.ClientMethod<$0.EmptyRequest, $0.CalibrationState>(
          '/eame_zs_app.EameApp/rgbdCalibration',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.CalibrationState.fromBuffer);
  static final _$doUpdate = $grpc.ClientMethod<$0.OtaRequest, $0.Result>(
      '/eame_zs_app.EameApp/doUpdate',
      ($0.OtaRequest value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$getUpdateState =
      $grpc.ClientMethod<$0.EmptyRequest, $0.UpdateState>(
          '/eame_zs_app.EameApp/getUpdateState',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.UpdateState.fromBuffer);
  static final _$subscribeDetectionBox =
      $grpc.ClientMethod<$0.EmptyRequest, $0.DetectionBoxes>(
          '/eame_zs_app.EameApp/subscribeDetectionBox',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.DetectionBoxes.fromBuffer);
  static final _$subfaceRegisterStatus =
      $grpc.ClientMethod<$0.EmptyRequest, $0.FaceRegisterStatus>(
          '/eame_zs_app.EameApp/subfaceRegisterStatus',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.FaceRegisterStatus.fromBuffer);
  static final _$subMappingData =
      $grpc.ClientMethod<$0.EmptyRequest, $0.PointCloud2>(
          '/eame_zs_app.EameApp/subMappingData',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.PointCloud2.fromBuffer);
  static final _$subscribeScratchRuningStatus =
      $grpc.ClientMethod<$0.EmptyRequest, $0.ScratchRuningStatus>(
          '/eame_zs_app.EameApp/subscribeScratchRuningStatus',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.ScratchRuningStatus.fromBuffer);
  static final _$mediaActionFeedback =
      $grpc.ClientMethod<$0.MediaInfo, $0.Result>(
          '/eame_zs_app.EameApp/mediaActionFeedback',
          ($0.MediaInfo value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$sendCustomAudio =
      $grpc.ClientMethod<$0.CustomAudio, $0.Result>(
          '/eame_zs_app.EameApp/sendCustomAudio',
          ($0.CustomAudio value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$gainCustomAudio =
      $grpc.ClientMethod<$0.EmptyRequest, $0.CustomAudio>(
          '/eame_zs_app.EameApp/gainCustomAudio',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.CustomAudio.fromBuffer);
  static final _$setMotionOrderSpeed =
      $grpc.ClientMethod<$0.MotionOrderSpeedConfig, $0.Result>(
          '/eame_zs_app.EameApp/setMotionOrderSpeed',
          ($0.MotionOrderSpeedConfig value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$getMotionOrderSpeed =
      $grpc.ClientMethod<$0.EmptyRequest, $0.MotionOrderSpeedConfig>(
          '/eame_zs_app.EameApp/getMotionOrderSpeed',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.MotionOrderSpeedConfig.fromBuffer);
  static final _$setMocapCmd = $grpc.ClientMethod<$0.MocapCmd, $0.MocapState>(
      '/eame_zs_app.EameApp/setMocapCmd',
      ($0.MocapCmd value) => value.writeToBuffer(),
      $0.MocapState.fromBuffer);
  static final _$getVersionNum =
      $grpc.ClientMethod<$0.EmptyRequest, $0.VersionNum>(
          '/eame_zs_app.EameApp/getVersionNum',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.VersionNum.fromBuffer);
  static final _$getCommonConfigs =
      $grpc.ClientMethod<$0.CommonConfigsRequest, $0.CommonConfigsResponse>(
          '/eame_zs_app.EameApp/getCommonConfigs',
          ($0.CommonConfigsRequest value) => value.writeToBuffer(),
          $0.CommonConfigsResponse.fromBuffer);
  static final _$checkCommonConfigsUpdate =
      $grpc.ClientMethod<$0.EmptyRequest, $0.CheckConfigsUpdateResponse>(
          '/eame_zs_app.EameApp/checkCommonConfigsUpdate',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.CheckConfigsUpdateResponse.fromBuffer);
  static final _$sendRobotAction =
      $grpc.ClientMethod<$0.ActionRequest, $0.Result>(
          '/eame_zs_app.EameApp/sendRobotAction',
          ($0.ActionRequest value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$setFullbodyMovement =
      $grpc.ClientMethod<$0.MovementRequest, $0.MovementResponse>(
          '/eame_zs_app.EameApp/setFullbodyMovement',
          ($0.MovementRequest value) => value.writeToBuffer(),
          $0.MovementResponse.fromBuffer);
  static final _$getFullbodyMovementMusic =
      $grpc.ClientMethod<$0.EmptyRequest, $0.MovementMusicResponse>(
          '/eame_zs_app.EameApp/getFullbodyMovementMusic',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.MovementMusicResponse.fromBuffer);
  static final _$setFullbodyMovementMusic =
      $grpc.ClientMethod<$0.MovementMusicRequest, $0.Result>(
          '/eame_zs_app.EameApp/setFullbodyMovementMusic',
          ($0.MovementMusicRequest value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$setForbiddenZone =
      $grpc.ClientMethod<$0.ForbiddenZoneRequest, $0.OneMapInfoResponse>(
          '/eame_zs_app.EameApp/setForbiddenZone',
          ($0.ForbiddenZoneRequest value) => value.writeToBuffer(),
          $0.OneMapInfoResponse.fromBuffer);
  static final _$setObstacle =
      $grpc.ClientMethod<$0.ObstacleRequest, $0.OneMapInfoResponse>(
          '/eame_zs_app.EameApp/setObstacle',
          ($0.ObstacleRequest value) => value.writeToBuffer(),
          $0.OneMapInfoResponse.fromBuffer);
  static final _$getVipLib =
      $grpc.ClientMethod<$0.EmptyRequest, $0.VipLibResponse>(
          '/eame_zs_app.EameApp/getVipLib',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.VipLibResponse.fromBuffer);
  static final _$getVipFaceImgs =
      $grpc.ClientMethod<$0.BaseMsgString, $0.VipFaceImgs>(
          '/eame_zs_app.EameApp/getVipFaceImgs',
          ($0.BaseMsgString value) => value.writeToBuffer(),
          $0.VipFaceImgs.fromBuffer);
  static final _$createNewVipClient =
      $grpc.ClientMethod<$0.VipClientCreateRequest, $0.VipLibResponse>(
          '/eame_zs_app.EameApp/createNewVipClient',
          ($0.VipClientCreateRequest value) => value.writeToBuffer(),
          $0.VipLibResponse.fromBuffer);
  static final _$editVipClientById =
      $grpc.ClientMethod<$0.VipClientEditRequest, $0.VipLibResponse>(
          '/eame_zs_app.EameApp/editVipClientById',
          ($0.VipClientEditRequest value) => value.writeToBuffer(),
          $0.VipLibResponse.fromBuffer);
  static final _$getTrajList =
      $grpc.ClientMethod<$0.EmptyRequest, $0.TrajListResponse>(
          '/eame_zs_app.EameApp/GetTrajList',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.TrajListResponse.fromBuffer);
  static final _$deleteTraj =
      $grpc.ClientMethod<$0.TrajDeleteRequest, $0.Result>(
          '/eame_zs_app.EameApp/DeleteTraj',
          ($0.TrajDeleteRequest value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$getTrajDetail =
      $grpc.ClientMethod<$0.TrajDetailRequest, $0.TrajDetailResponse>(
          '/eame_zs_app.EameApp/GetTrajDetail',
          ($0.TrajDetailRequest value) => value.writeToBuffer(),
          $0.TrajDetailResponse.fromBuffer);
  static final _$trajGen =
      $grpc.ClientMethod<$0.TrajGenRequest, $0.TrajGenResponse>(
          '/eame_zs_app.EameApp/TrajGen',
          ($0.TrajGenRequest value) => value.writeToBuffer(),
          $0.TrajGenResponse.fromBuffer);
  static final _$trajGenCmd =
      $grpc.ClientMethod<$0.TrajGenCmdRequest, $0.TrajGenCmdResponse>(
          '/eame_zs_app.EameApp/TrajGenCmd',
          ($0.TrajGenCmdRequest value) => value.writeToBuffer(),
          $0.TrajGenCmdResponse.fromBuffer);
  static final _$trajOpt = $grpc.ClientMethod<$0.TrajOptRequest, $0.Result>(
      '/eame_zs_app.EameApp/TrajOpt',
      ($0.TrajOptRequest value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$trajPlay =
      $grpc.ClientMethod<$0.TrajPlayRequest, $0.TrajPlayResponse>(
          '/eame_zs_app.EameApp/TrajPlay',
          ($0.TrajPlayRequest value) => value.writeToBuffer(),
          $0.TrajPlayResponse.fromBuffer);
  static final _$trajPlayCmd =
      $grpc.ClientMethod<$0.TrajPlayCmdRequest, $0.Result>(
          '/eame_zs_app.EameApp/TrajPlayCmd',
          ($0.TrajPlayCmdRequest value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$updateTts = $grpc.ClientMethod<$0.UpdateTts, $0.Result>(
      '/eame_zs_app.EameApp/updateTts',
      ($0.UpdateTts value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$ctrlTts = $grpc.ClientMethod<$0.TtsActionEntity, $0.Result>(
      '/eame_zs_app.EameApp/ctrlTts',
      ($0.TtsActionEntity value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$getTtsDuration =
      $grpc.ClientMethod<$0.UpdateTts, $0.TtsDurationResponse>(
          '/eame_zs_app.EameApp/getTtsDuration',
          ($0.UpdateTts value) => value.writeToBuffer(),
          $0.TtsDurationResponse.fromBuffer);
  static final _$updateGuideTask =
      $grpc.ClientMethod<$0.UpdateGuideTask, $0.UpdateGuideTaskResponse>(
          '/eame_zs_app.EameApp/updateGuideTask',
          ($0.UpdateGuideTask value) => value.writeToBuffer(),
          $0.UpdateGuideTaskResponse.fromBuffer);
  static final _$updateTtsForGuide =
      $grpc.ClientMethod<$0.UpdateTts, $0.Result>(
          '/eame_zs_app.EameApp/updateTtsForGuide',
          ($0.UpdateTts value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$ctrlTtsForGuide =
      $grpc.ClientMethod<$0.TtsActionEntity, $0.CtrlTtsResponse>(
          '/eame_zs_app.EameApp/ctrlTtsForGuide',
          ($0.TtsActionEntity value) => value.writeToBuffer(),
          $0.CtrlTtsResponse.fromBuffer);
  static final _$getTtsDurationForGuide =
      $grpc.ClientMethod<$0.UpdateTts, $0.TtsDurationResponse>(
          '/eame_zs_app.EameApp/getTtsDurationForGuide',
          ($0.UpdateTts value) => value.writeToBuffer(),
          $0.TtsDurationResponse.fromBuffer);
  static final _$getGuideActions =
      $grpc.ClientMethod<$0.EmptyRequest, $0.GuideActionsResponse>(
          '/eame_zs_app.EameApp/getGuideActions',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.GuideActionsResponse.fromBuffer);
  static final _$getGuideExpressions =
      $grpc.ClientMethod<$0.EmptyRequest, $0.GuideExpressionsResponse>(
          '/eame_zs_app.EameApp/getGuideExpressions',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.GuideExpressionsResponse.fromBuffer);
  static final _$executeGuideTaskCmd =
      $grpc.ClientMethod<$0.GuideTaskCmd, $0.Result>(
          '/eame_zs_app.EameApp/executeGuideTaskCmd',
          ($0.GuideTaskCmd value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$subGuideTaskState =
      $grpc.ClientMethod<$0.EmptyRequest, $0.GuideTaskState>(
          '/eame_zs_app.EameApp/subGuideTaskState',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.GuideTaskState.fromBuffer);
  static final _$playTts = $grpc.ClientMethod<$0.TtsCommand, $0.Result>(
      '/eame_zs_app.EameApp/playTts',
      ($0.TtsCommand value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$stopTts = $grpc.ClientMethod<$0.EmptyRequest, $0.Result>(
      '/eame_zs_app.EameApp/stopTts',
      ($0.EmptyRequest value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$openRgbdCamera =
      $grpc.ClientMethod<$0.EmptyRequest, $0.Result>(
          '/eame_zs_app.EameApp/openRgbdCamera',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$closeRgbdCamera =
      $grpc.ClientMethod<$0.EmptyRequest, $0.Result>(
          '/eame_zs_app.EameApp/closeRgbdCamera',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$openBinocularCamera =
      $grpc.ClientMethod<$0.EmptyRequest, $0.Result>(
          '/eame_zs_app.EameApp/openBinocularCamera',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$closeBinocularCamera =
      $grpc.ClientMethod<$0.EmptyRequest, $0.Result>(
          '/eame_zs_app.EameApp/closeBinocularCamera',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$setChannelBridgeSwitch =
      $grpc.ClientMethod<$0.BridgeSwitchRequest, $0.Result>(
          '/eame_zs_app.EameApp/setChannelBridgeSwitch',
          ($0.BridgeSwitchRequest value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$getChannelBridgeSwitch =
      $grpc.ClientMethod<$0.EmptyRequest, $0.BridgeSwitchResponse>(
          '/eame_zs_app.EameApp/getChannelBridgeSwitch',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.BridgeSwitchResponse.fromBuffer);
  static final _$headMove = $grpc.ClientMethod<$0.HeadMoveRequest, $0.Result>(
      '/eame_zs_app.EameApp/headMove',
      ($0.HeadMoveRequest value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$setSlamMode =
      $grpc.ClientMethod<$0.SetSlamModeRequest, $0.Result>(
          '/eame_zs_app.EameApp/setSlamMode',
          ($0.SetSlamModeRequest value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$setNavMode =
      $grpc.ClientMethod<$0.SetNavModeRequest, $0.Result>(
          '/eame_zs_app.EameApp/setNavMode',
          ($0.SetNavModeRequest value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$setTargetGoal =
      $grpc.ClientMethod<$0.SetTargetGoalRequest, $0.Result>(
          '/eame_zs_app.EameApp/setTargetGoal',
          ($0.SetTargetGoalRequest value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$sendNavTaskCmd =
      $grpc.ClientMethod<$0.SendNavTaskCmdRequest, $0.Result>(
          '/eame_zs_app.EameApp/sendNavTaskCmd',
          ($0.SendNavTaskCmdRequest value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$getPointCloudMap =
      $grpc.ClientMethod<$0.EmptyRequest, $0.getPointCloudMapResponse>(
          '/eame_zs_app.EameApp/getPointCloudMap',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.getPointCloudMapResponse.fromBuffer);
  static final _$enablePerception =
      $grpc.ClientMethod<$0.enablePerceptionRequest, $0.Result>(
          '/eame_zs_app.EameApp/enablePerception',
          ($0.enablePerceptionRequest value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$sessionCtrl = $grpc.ClientMethod<$0.SessionRequest, $0.Result>(
      '/eame_zs_app.EameApp/sessionCtrl',
      ($0.SessionRequest value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$sendRockerCtl = $grpc.ClientMethod<$0.Rocker, $0.Result>(
      '/eame_zs_app.EameApp/sendRockerCtl',
      ($0.Rocker value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$setVolume = $grpc.ClientMethod<$0.Volume, $0.Result>(
      '/eame_zs_app.EameApp/setVolume',
      ($0.Volume value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$getVolume =
      $grpc.ClientMethod<$0.EmptyRequest, $0.VolumeResponse>(
          '/eame_zs_app.EameApp/getVolume',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.VolumeResponse.fromBuffer);
  static final _$sendSpecificGait =
      $grpc.ClientMethod<$0.SpecificGaitRequest, $0.Result>(
          '/eame_zs_app.EameApp/sendSpecificGait',
          ($0.SpecificGaitRequest value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$getCurrentGait =
      $grpc.ClientMethod<$0.EmptyRequest, $0.CurrentGait>(
          '/eame_zs_app.EameApp/getCurrentGait',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.CurrentGait.fromBuffer);
  static final _$sendSpecificOrder =
      $grpc.ClientMethod<$0.SpecificOrderRequest, $0.Result>(
          '/eame_zs_app.EameApp/sendSpecificOrder',
          ($0.SpecificOrderRequest value) => value.writeToBuffer(),
          $0.Result.fromBuffer);
  static final _$subscribeRobotState =
      $grpc.ClientMethod<$0.EmptyRequest, $0.RobotState>(
          '/eame_zs_app.EameApp/subscribeRobotState',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.RobotState.fromBuffer);
  static final _$wipeMapNoise =
      $grpc.ClientMethod<$0.MapNoiseWipeRequest, $0.OneMapInfoResponse>(
          '/eame_zs_app.EameApp/wipeMapNoise',
          ($0.MapNoiseWipeRequest value) => value.writeToBuffer(),
          $0.OneMapInfoResponse.fromBuffer);
  static final _$initialPose = $grpc.ClientMethod<$0.InitialPose, $0.Result>(
      '/eame_zs_app.EameApp/initialPose',
      ($0.InitialPose value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$mappingCmd = $grpc.ClientMethod<$0.MappingCmd, $0.Result>(
      '/eame_zs_app.EameApp/mappingCmd',
      ($0.MappingCmd value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$mapManagerL1 = $grpc.ClientMethod<$0.MapManagerL1, $0.Result>(
      '/eame_zs_app.EameApp/mapManagerL1',
      ($0.MapManagerL1 value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$mapManagerL2 =
      $grpc.ClientMethod<$0.MapManagerL2, $0.MapManagerL2Result>(
          '/eame_zs_app.EameApp/mapManagerL2',
          ($0.MapManagerL2 value) => value.writeToBuffer(),
          $0.MapManagerL2Result.fromBuffer);
  static final _$getAllMapInfo =
      $grpc.ClientMethod<$0.EmptyRequest, $0.AllMapInfoResponse>(
          '/eame_zs_app.EameApp/getAllMapInfo',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.AllMapInfoResponse.fromBuffer);
}

@$pb.GrpcServiceName('eame_zs_app.EameApp')
abstract class EameAppServiceBase extends $grpc.Service {
  $core.String get $name => 'eame_zs_app.EameApp';

  EameAppServiceBase() {
    $addMethod(
        $grpc.ServiceMethod<$0.CheckoutMode_request, $0.CheckoutMode_respond>(
            'setMode',
            setMode_Pre,
            false,
            true,
            ($core.List<$core.int> value) =>
                $0.CheckoutMode_request.fromBuffer(value),
            ($0.CheckoutMode_respond value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.NeedTrackImage, $0.Result>(
        'setTrackImage',
        setTrackImage_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.NeedTrackImage.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.HeadCtlNew, $0.Result>(
        'sendHeadCtlNew',
        sendHeadCtlNew_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.HeadCtlNew.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ArmCtrl, $0.Result>(
        'sendArmCtrl',
        sendArmCtrl_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.ArmCtrl.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SetGaitVelRatioArray, $0.Result>(
        'setGaitVelRatio',
        setGaitVelRatio_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SetGaitVelRatioArray.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.GetGaitVelRatioCfgArray>(
        'getGaitVelRatio',
        getGaitVelRatio_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.GetGaitVelRatioCfgArray value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.HeadSpeed, $0.Result>(
        'setHeadMoveSpeed',
        setHeadMoveSpeed_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.HeadSpeed.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.HeadSpeedResponse>(
        'getHeadMoveSpeed',
        getHeadMoveSpeed_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.HeadSpeedResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.SetVirtualWallRequest, $0.OneMapInfoResponse>(
            'setVirtualWall',
            setVirtualWall_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.SetVirtualWallRequest.fromBuffer(value),
            ($0.OneMapInfoResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.UserList>(
        'getUserList',
        getUserList_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.UserList value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.FaceRegisterCmd, $0.Result>(
        'faceRegisterCmd',
        faceRegisterCmd_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.FaceRegisterCmd.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.DeviceSN>(
        'getDeviceSN',
        getDeviceSN_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.DeviceSN value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.SavedWifiList>(
        'getSavedWifiList',
        getSavedWifiList_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.SavedWifiList value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SetTimeZone, $0.Result>(
        'setTimeZone',
        setTimeZone_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.SetTimeZone.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.OneSavedWifi, $0.Result>(
        'delOneSavedWifi',
        delOneSavedWifi_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.OneSavedWifi.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.BaseMsgBool>(
        'getSwingArm',
        getSwingArm_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.BaseMsgBool value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.BaseMsgBool, $0.Result>(
        'setSwingArm',
        setSwingArm_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.BaseMsgBool.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.BaseMsgBool, $0.Result>(
        'setRcTtsSwitch',
        setRcTtsSwitch_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.BaseMsgBool.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.BaseMsgBool>(
        'getRcTtsSwitch',
        getRcTtsSwitch_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.BaseMsgBool value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.Result>(
        'heartbeat',
        heartbeat_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ScratchRunRequest, $0.Result>(
        'scratchRun',
        scratchRun_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.ScratchRunRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ScracthStopReuqest, $0.Result>(
        'scratchStop',
        scratchStop_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ScracthStopReuqest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.GetOtaTypeRes>(
        'getOtaType',
        getOtaType_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.GetOtaTypeRes value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SetOtaTypeReq, $0.Result>(
        'setOtaType',
        setOtaType_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.SetOtaTypeReq.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.CheckUpdate>(
        'checkUpdate',
        checkUpdate_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.CheckUpdate value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.BaseMsgString, $0.VoiceConfigInfo>(
        'getVoiceConfig2',
        getVoiceConfig2_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.BaseMsgString.fromBuffer(value),
        ($0.VoiceConfigInfo value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.VoiceConfigInfo>(
        'getVoiceConfig',
        getVoiceConfig_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.VoiceConfigInfo value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SetVoiceConfig_Request, $0.Result>(
        'setVoiceConfig',
        setVoiceConfig_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SetVoiceConfig_Request.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteMediaFile, $0.Result>(
        'deleteMediaFile',
        deleteMediaFile_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.DeleteMediaFile.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.CalibrationState>(
        'rgbdCalibration',
        rgbdCalibration_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.CalibrationState value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.OtaRequest, $0.Result>(
        'doUpdate',
        doUpdate_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.OtaRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.UpdateState>(
        'getUpdateState',
        getUpdateState_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.UpdateState value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.DetectionBoxes>(
        'subscribeDetectionBox',
        subscribeDetectionBox_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.DetectionBoxes value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.FaceRegisterStatus>(
        'subfaceRegisterStatus',
        subfaceRegisterStatus_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.FaceRegisterStatus value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.PointCloud2>(
        'subMappingData',
        subMappingData_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.PointCloud2 value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.ScratchRuningStatus>(
        'subscribeScratchRuningStatus',
        subscribeScratchRuningStatus_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.ScratchRuningStatus value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.MediaInfo, $0.Result>(
        'mediaActionFeedback',
        mediaActionFeedback_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.MediaInfo.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CustomAudio, $0.Result>(
        'sendCustomAudio',
        sendCustomAudio_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.CustomAudio.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.CustomAudio>(
        'gainCustomAudio',
        gainCustomAudio_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.CustomAudio value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.MotionOrderSpeedConfig, $0.Result>(
        'setMotionOrderSpeed',
        setMotionOrderSpeed_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.MotionOrderSpeedConfig.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.MotionOrderSpeedConfig>(
        'getMotionOrderSpeed',
        getMotionOrderSpeed_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.MotionOrderSpeedConfig value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.MocapCmd, $0.MocapState>(
        'setMocapCmd',
        setMocapCmd_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $0.MocapCmd.fromBuffer(value),
        ($0.MocapState value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.VersionNum>(
        'getVersionNum',
        getVersionNum_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.VersionNum value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.CommonConfigsRequest, $0.CommonConfigsResponse>(
            'getCommonConfigs',
            getCommonConfigs_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.CommonConfigsRequest.fromBuffer(value),
            ($0.CommonConfigsResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.EmptyRequest, $0.CheckConfigsUpdateResponse>(
            'checkCommonConfigsUpdate',
            checkCommonConfigsUpdate_Pre,
            false,
            false,
            ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
            ($0.CheckConfigsUpdateResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ActionRequest, $0.Result>(
        'sendRobotAction',
        sendRobotAction_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.ActionRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.MovementRequest, $0.MovementResponse>(
        'setFullbodyMovement',
        setFullbodyMovement_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $0.MovementRequest.fromBuffer(value),
        ($0.MovementResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.MovementMusicResponse>(
        'getFullbodyMovementMusic',
        getFullbodyMovementMusic_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.MovementMusicResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.MovementMusicRequest, $0.Result>(
        'setFullbodyMovementMusic',
        setFullbodyMovementMusic_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.MovementMusicRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.ForbiddenZoneRequest, $0.OneMapInfoResponse>(
            'setForbiddenZone',
            setForbiddenZone_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.ForbiddenZoneRequest.fromBuffer(value),
            ($0.OneMapInfoResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ObstacleRequest, $0.OneMapInfoResponse>(
        'setObstacle',
        setObstacle_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.ObstacleRequest.fromBuffer(value),
        ($0.OneMapInfoResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.VipLibResponse>(
        'getVipLib',
        getVipLib_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.VipLibResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.BaseMsgString, $0.VipFaceImgs>(
        'getVipFaceImgs',
        getVipFaceImgs_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.BaseMsgString.fromBuffer(value),
        ($0.VipFaceImgs value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.VipClientCreateRequest, $0.VipLibResponse>(
            'createNewVipClient',
            createNewVipClient_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.VipClientCreateRequest.fromBuffer(value),
            ($0.VipLibResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.VipClientEditRequest, $0.VipLibResponse>(
        'editVipClientById',
        editVipClientById_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.VipClientEditRequest.fromBuffer(value),
        ($0.VipLibResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.TrajListResponse>(
        'GetTrajList',
        getTrajList_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.TrajListResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.TrajDeleteRequest, $0.Result>(
        'DeleteTraj',
        deleteTraj_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.TrajDeleteRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.TrajDetailRequest, $0.TrajDetailResponse>(
        'GetTrajDetail',
        getTrajDetail_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.TrajDetailRequest.fromBuffer(value),
        ($0.TrajDetailResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.TrajGenRequest, $0.TrajGenResponse>(
        'TrajGen',
        trajGen,
        true,
        true,
        ($core.List<$core.int> value) => $0.TrajGenRequest.fromBuffer(value),
        ($0.TrajGenResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.TrajGenCmdRequest, $0.TrajGenCmdResponse>(
        'TrajGenCmd',
        trajGenCmd_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.TrajGenCmdRequest.fromBuffer(value),
        ($0.TrajGenCmdResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.TrajOptRequest, $0.Result>(
        'TrajOpt',
        trajOpt_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.TrajOptRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.TrajPlayRequest, $0.TrajPlayResponse>(
        'TrajPlay',
        trajPlay,
        true,
        true,
        ($core.List<$core.int> value) => $0.TrajPlayRequest.fromBuffer(value),
        ($0.TrajPlayResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.TrajPlayCmdRequest, $0.Result>(
        'TrajPlayCmd',
        trajPlayCmd_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.TrajPlayCmdRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateTts, $0.Result>(
        'updateTts',
        updateTts_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UpdateTts.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.TtsActionEntity, $0.Result>(
        'ctrlTts',
        ctrlTts_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.TtsActionEntity.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateTts, $0.TtsDurationResponse>(
        'getTtsDuration',
        getTtsDuration_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UpdateTts.fromBuffer(value),
        ($0.TtsDurationResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.UpdateGuideTask, $0.UpdateGuideTaskResponse>(
            'updateGuideTask',
            updateGuideTask_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.UpdateGuideTask.fromBuffer(value),
            ($0.UpdateGuideTaskResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateTts, $0.Result>(
        'updateTtsForGuide',
        updateTtsForGuide_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UpdateTts.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.TtsActionEntity, $0.CtrlTtsResponse>(
        'ctrlTtsForGuide',
        ctrlTtsForGuide_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $0.TtsActionEntity.fromBuffer(value),
        ($0.CtrlTtsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateTts, $0.TtsDurationResponse>(
        'getTtsDurationForGuide',
        getTtsDurationForGuide_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UpdateTts.fromBuffer(value),
        ($0.TtsDurationResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.GuideActionsResponse>(
        'getGuideActions',
        getGuideActions_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.GuideActionsResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.EmptyRequest, $0.GuideExpressionsResponse>(
            'getGuideExpressions',
            getGuideExpressions_Pre,
            false,
            false,
            ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
            ($0.GuideExpressionsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GuideTaskCmd, $0.Result>(
        'executeGuideTaskCmd',
        executeGuideTaskCmd_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.GuideTaskCmd.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.GuideTaskState>(
        'subGuideTaskState',
        subGuideTaskState_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.GuideTaskState value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.TtsCommand, $0.Result>(
        'playTts',
        playTts_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.TtsCommand.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.Result>(
        'stopTts',
        stopTts_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.Result>(
        'openRgbdCamera',
        openRgbdCamera_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.Result>(
        'closeRgbdCamera',
        closeRgbdCamera_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.Result>(
        'openBinocularCamera',
        openBinocularCamera_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.Result>(
        'closeBinocularCamera',
        closeBinocularCamera_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.BridgeSwitchRequest, $0.Result>(
        'setChannelBridgeSwitch',
        setChannelBridgeSwitch_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.BridgeSwitchRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.BridgeSwitchResponse>(
        'getChannelBridgeSwitch',
        getChannelBridgeSwitch_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.BridgeSwitchResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.HeadMoveRequest, $0.Result>(
        'headMove',
        headMove_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.HeadMoveRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SetSlamModeRequest, $0.Result>(
        'setSlamMode',
        setSlamMode_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SetSlamModeRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SetNavModeRequest, $0.Result>(
        'setNavMode',
        setNavMode_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.SetNavModeRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SetTargetGoalRequest, $0.Result>(
        'setTargetGoal',
        setTargetGoal_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SetTargetGoalRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SendNavTaskCmdRequest, $0.Result>(
        'sendNavTaskCmd',
        sendNavTaskCmd_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SendNavTaskCmdRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.EmptyRequest, $0.getPointCloudMapResponse>(
            'getPointCloudMap',
            getPointCloudMap_Pre,
            false,
            false,
            ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
            ($0.getPointCloudMapResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.enablePerceptionRequest, $0.Result>(
        'enablePerception',
        enablePerception_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.enablePerceptionRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SessionRequest, $0.Result>(
        'sessionCtrl',
        sessionCtrl_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.SessionRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.Rocker, $0.Result>(
        'sendRockerCtl',
        sendRockerCtl,
        true,
        false,
        ($core.List<$core.int> value) => $0.Rocker.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.Volume, $0.Result>(
        'setVolume',
        setVolume_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.Volume.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.VolumeResponse>(
        'getVolume',
        getVolume_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.VolumeResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SpecificGaitRequest, $0.Result>(
        'sendSpecificGait',
        sendSpecificGait_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SpecificGaitRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.CurrentGait>(
        'getCurrentGait',
        getCurrentGait_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.CurrentGait value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.SpecificOrderRequest, $0.Result>(
        'sendSpecificOrder',
        sendSpecificOrder_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.SpecificOrderRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.RobotState>(
        'subscribeRobotState',
        subscribeRobotState_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.RobotState value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.MapNoiseWipeRequest, $0.OneMapInfoResponse>(
            'wipeMapNoise',
            wipeMapNoise_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.MapNoiseWipeRequest.fromBuffer(value),
            ($0.OneMapInfoResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.InitialPose, $0.Result>(
        'initialPose',
        initialPose_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.InitialPose.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.MappingCmd, $0.Result>(
        'mappingCmd',
        mappingCmd_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.MappingCmd.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.MapManagerL1, $0.Result>(
        'mapManagerL1',
        mapManagerL1_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.MapManagerL1.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.MapManagerL2, $0.MapManagerL2Result>(
        'mapManagerL2',
        mapManagerL2_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.MapManagerL2.fromBuffer(value),
        ($0.MapManagerL2Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.AllMapInfoResponse>(
        'getAllMapInfo',
        getAllMapInfo_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.AllMapInfoResponse value) => value.writeToBuffer()));
  }

  $async.Stream<$0.CheckoutMode_respond> setMode_Pre($grpc.ServiceCall $call,
      $async.Future<$0.CheckoutMode_request> $request) async* {
    yield* setMode($call, await $request);
  }

  $async.Stream<$0.CheckoutMode_respond> setMode(
      $grpc.ServiceCall call, $0.CheckoutMode_request request);

  $async.Future<$0.Result> setTrackImage_Pre($grpc.ServiceCall $call,
      $async.Future<$0.NeedTrackImage> $request) async {
    return setTrackImage($call, await $request);
  }

  $async.Future<$0.Result> setTrackImage(
      $grpc.ServiceCall call, $0.NeedTrackImage request);

  $async.Future<$0.Result> sendHeadCtlNew_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.HeadCtlNew> $request) async {
    return sendHeadCtlNew($call, await $request);
  }

  $async.Future<$0.Result> sendHeadCtlNew(
      $grpc.ServiceCall call, $0.HeadCtlNew request);

  $async.Future<$0.Result> sendArmCtrl_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.ArmCtrl> $request) async {
    return sendArmCtrl($call, await $request);
  }

  $async.Future<$0.Result> sendArmCtrl(
      $grpc.ServiceCall call, $0.ArmCtrl request);

  $async.Future<$0.Result> setGaitVelRatio_Pre($grpc.ServiceCall $call,
      $async.Future<$0.SetGaitVelRatioArray> $request) async {
    return setGaitVelRatio($call, await $request);
  }

  $async.Future<$0.Result> setGaitVelRatio(
      $grpc.ServiceCall call, $0.SetGaitVelRatioArray request);

  $async.Future<$0.GetGaitVelRatioCfgArray> getGaitVelRatio_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getGaitVelRatio($call, await $request);
  }

  $async.Future<$0.GetGaitVelRatioCfgArray> getGaitVelRatio(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> setHeadMoveSpeed_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.HeadSpeed> $request) async {
    return setHeadMoveSpeed($call, await $request);
  }

  $async.Future<$0.Result> setHeadMoveSpeed(
      $grpc.ServiceCall call, $0.HeadSpeed request);

  $async.Future<$0.HeadSpeedResponse> getHeadMoveSpeed_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getHeadMoveSpeed($call, await $request);
  }

  $async.Future<$0.HeadSpeedResponse> getHeadMoveSpeed(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.OneMapInfoResponse> setVirtualWall_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.SetVirtualWallRequest> $request) async {
    return setVirtualWall($call, await $request);
  }

  $async.Future<$0.OneMapInfoResponse> setVirtualWall(
      $grpc.ServiceCall call, $0.SetVirtualWallRequest request);

  $async.Future<$0.UserList> getUserList_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getUserList($call, await $request);
  }

  $async.Future<$0.UserList> getUserList(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> faceRegisterCmd_Pre($grpc.ServiceCall $call,
      $async.Future<$0.FaceRegisterCmd> $request) async {
    return faceRegisterCmd($call, await $request);
  }

  $async.Future<$0.Result> faceRegisterCmd(
      $grpc.ServiceCall call, $0.FaceRegisterCmd request);

  $async.Future<$0.DeviceSN> getDeviceSN_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getDeviceSN($call, await $request);
  }

  $async.Future<$0.DeviceSN> getDeviceSN(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.SavedWifiList> getSavedWifiList_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getSavedWifiList($call, await $request);
  }

  $async.Future<$0.SavedWifiList> getSavedWifiList(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> setTimeZone_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.SetTimeZone> $request) async {
    return setTimeZone($call, await $request);
  }

  $async.Future<$0.Result> setTimeZone(
      $grpc.ServiceCall call, $0.SetTimeZone request);

  $async.Future<$0.Result> delOneSavedWifi_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.OneSavedWifi> $request) async {
    return delOneSavedWifi($call, await $request);
  }

  $async.Future<$0.Result> delOneSavedWifi(
      $grpc.ServiceCall call, $0.OneSavedWifi request);

  $async.Future<$0.BaseMsgBool> getSwingArm_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getSwingArm($call, await $request);
  }

  $async.Future<$0.BaseMsgBool> getSwingArm(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> setSwingArm_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.BaseMsgBool> $request) async {
    return setSwingArm($call, await $request);
  }

  $async.Future<$0.Result> setSwingArm(
      $grpc.ServiceCall call, $0.BaseMsgBool request);

  $async.Future<$0.Result> setRcTtsSwitch_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.BaseMsgBool> $request) async {
    return setRcTtsSwitch($call, await $request);
  }

  $async.Future<$0.Result> setRcTtsSwitch(
      $grpc.ServiceCall call, $0.BaseMsgBool request);

  $async.Future<$0.BaseMsgBool> getRcTtsSwitch_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getRcTtsSwitch($call, await $request);
  }

  $async.Future<$0.BaseMsgBool> getRcTtsSwitch(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> heartbeat_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return heartbeat($call, await $request);
  }

  $async.Future<$0.Result> heartbeat(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> scratchRun_Pre($grpc.ServiceCall $call,
      $async.Future<$0.ScratchRunRequest> $request) async {
    return scratchRun($call, await $request);
  }

  $async.Future<$0.Result> scratchRun(
      $grpc.ServiceCall call, $0.ScratchRunRequest request);

  $async.Future<$0.Result> scratchStop_Pre($grpc.ServiceCall $call,
      $async.Future<$0.ScracthStopReuqest> $request) async {
    return scratchStop($call, await $request);
  }

  $async.Future<$0.Result> scratchStop(
      $grpc.ServiceCall call, $0.ScracthStopReuqest request);

  $async.Future<$0.GetOtaTypeRes> getOtaType_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getOtaType($call, await $request);
  }

  $async.Future<$0.GetOtaTypeRes> getOtaType(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> setOtaType_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.SetOtaTypeReq> $request) async {
    return setOtaType($call, await $request);
  }

  $async.Future<$0.Result> setOtaType(
      $grpc.ServiceCall call, $0.SetOtaTypeReq request);

  $async.Future<$0.CheckUpdate> checkUpdate_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return checkUpdate($call, await $request);
  }

  $async.Future<$0.CheckUpdate> checkUpdate(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.VoiceConfigInfo> getVoiceConfig2_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.BaseMsgString> $request) async {
    return getVoiceConfig2($call, await $request);
  }

  $async.Future<$0.VoiceConfigInfo> getVoiceConfig2(
      $grpc.ServiceCall call, $0.BaseMsgString request);

  $async.Future<$0.VoiceConfigInfo> getVoiceConfig_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getVoiceConfig($call, await $request);
  }

  $async.Future<$0.VoiceConfigInfo> getVoiceConfig(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> setVoiceConfig_Pre($grpc.ServiceCall $call,
      $async.Future<$0.SetVoiceConfig_Request> $request) async {
    return setVoiceConfig($call, await $request);
  }

  $async.Future<$0.Result> setVoiceConfig(
      $grpc.ServiceCall call, $0.SetVoiceConfig_Request request);

  $async.Future<$0.Result> deleteMediaFile_Pre($grpc.ServiceCall $call,
      $async.Future<$0.DeleteMediaFile> $request) async {
    return deleteMediaFile($call, await $request);
  }

  $async.Future<$0.Result> deleteMediaFile(
      $grpc.ServiceCall call, $0.DeleteMediaFile request);

  $async.Stream<$0.CalibrationState> rgbdCalibration_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async* {
    yield* rgbdCalibration($call, await $request);
  }

  $async.Stream<$0.CalibrationState> rgbdCalibration(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> doUpdate_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.OtaRequest> $request) async {
    return doUpdate($call, await $request);
  }

  $async.Future<$0.Result> doUpdate(
      $grpc.ServiceCall call, $0.OtaRequest request);

  $async.Stream<$0.UpdateState> getUpdateState_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async* {
    yield* getUpdateState($call, await $request);
  }

  $async.Stream<$0.UpdateState> getUpdateState(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Stream<$0.DetectionBoxes> subscribeDetectionBox_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async* {
    yield* subscribeDetectionBox($call, await $request);
  }

  $async.Stream<$0.DetectionBoxes> subscribeDetectionBox(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Stream<$0.FaceRegisterStatus> subfaceRegisterStatus_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async* {
    yield* subfaceRegisterStatus($call, await $request);
  }

  $async.Stream<$0.FaceRegisterStatus> subfaceRegisterStatus(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Stream<$0.PointCloud2> subMappingData_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async* {
    yield* subMappingData($call, await $request);
  }

  $async.Stream<$0.PointCloud2> subMappingData(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Stream<$0.ScratchRuningStatus> subscribeScratchRuningStatus_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async* {
    yield* subscribeScratchRuningStatus($call, await $request);
  }

  $async.Stream<$0.ScratchRuningStatus> subscribeScratchRuningStatus(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> mediaActionFeedback_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.MediaInfo> $request) async {
    return mediaActionFeedback($call, await $request);
  }

  $async.Future<$0.Result> mediaActionFeedback(
      $grpc.ServiceCall call, $0.MediaInfo request);

  $async.Future<$0.Result> sendCustomAudio_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.CustomAudio> $request) async {
    return sendCustomAudio($call, await $request);
  }

  $async.Future<$0.Result> sendCustomAudio(
      $grpc.ServiceCall call, $0.CustomAudio request);

  $async.Future<$0.CustomAudio> gainCustomAudio_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return gainCustomAudio($call, await $request);
  }

  $async.Future<$0.CustomAudio> gainCustomAudio(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> setMotionOrderSpeed_Pre($grpc.ServiceCall $call,
      $async.Future<$0.MotionOrderSpeedConfig> $request) async {
    return setMotionOrderSpeed($call, await $request);
  }

  $async.Future<$0.Result> setMotionOrderSpeed(
      $grpc.ServiceCall call, $0.MotionOrderSpeedConfig request);

  $async.Future<$0.MotionOrderSpeedConfig> getMotionOrderSpeed_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getMotionOrderSpeed($call, await $request);
  }

  $async.Future<$0.MotionOrderSpeedConfig> getMotionOrderSpeed(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Stream<$0.MocapState> setMocapCmd_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.MocapCmd> $request) async* {
    yield* setMocapCmd($call, await $request);
  }

  $async.Stream<$0.MocapState> setMocapCmd(
      $grpc.ServiceCall call, $0.MocapCmd request);

  $async.Future<$0.VersionNum> getVersionNum_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getVersionNum($call, await $request);
  }

  $async.Future<$0.VersionNum> getVersionNum(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.CommonConfigsResponse> getCommonConfigs_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CommonConfigsRequest> $request) async {
    return getCommonConfigs($call, await $request);
  }

  $async.Future<$0.CommonConfigsResponse> getCommonConfigs(
      $grpc.ServiceCall call, $0.CommonConfigsRequest request);

  $async.Future<$0.CheckConfigsUpdateResponse> checkCommonConfigsUpdate_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return checkCommonConfigsUpdate($call, await $request);
  }

  $async.Future<$0.CheckConfigsUpdateResponse> checkCommonConfigsUpdate(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> sendRobotAction_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.ActionRequest> $request) async {
    return sendRobotAction($call, await $request);
  }

  $async.Future<$0.Result> sendRobotAction(
      $grpc.ServiceCall call, $0.ActionRequest request);

  $async.Stream<$0.MovementResponse> setFullbodyMovement_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.MovementRequest> $request) async* {
    yield* setFullbodyMovement($call, await $request);
  }

  $async.Stream<$0.MovementResponse> setFullbodyMovement(
      $grpc.ServiceCall call, $0.MovementRequest request);

  $async.Future<$0.MovementMusicResponse> getFullbodyMovementMusic_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getFullbodyMovementMusic($call, await $request);
  }

  $async.Future<$0.MovementMusicResponse> getFullbodyMovementMusic(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> setFullbodyMovementMusic_Pre($grpc.ServiceCall $call,
      $async.Future<$0.MovementMusicRequest> $request) async {
    return setFullbodyMovementMusic($call, await $request);
  }

  $async.Future<$0.Result> setFullbodyMovementMusic(
      $grpc.ServiceCall call, $0.MovementMusicRequest request);

  $async.Future<$0.OneMapInfoResponse> setForbiddenZone_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ForbiddenZoneRequest> $request) async {
    return setForbiddenZone($call, await $request);
  }

  $async.Future<$0.OneMapInfoResponse> setForbiddenZone(
      $grpc.ServiceCall call, $0.ForbiddenZoneRequest request);

  $async.Future<$0.OneMapInfoResponse> setObstacle_Pre($grpc.ServiceCall $call,
      $async.Future<$0.ObstacleRequest> $request) async {
    return setObstacle($call, await $request);
  }

  $async.Future<$0.OneMapInfoResponse> setObstacle(
      $grpc.ServiceCall call, $0.ObstacleRequest request);

  $async.Future<$0.VipLibResponse> getVipLib_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getVipLib($call, await $request);
  }

  $async.Future<$0.VipLibResponse> getVipLib(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.VipFaceImgs> getVipFaceImgs_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.BaseMsgString> $request) async {
    return getVipFaceImgs($call, await $request);
  }

  $async.Future<$0.VipFaceImgs> getVipFaceImgs(
      $grpc.ServiceCall call, $0.BaseMsgString request);

  $async.Future<$0.VipLibResponse> createNewVipClient_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.VipClientCreateRequest> $request) async {
    return createNewVipClient($call, await $request);
  }

  $async.Future<$0.VipLibResponse> createNewVipClient(
      $grpc.ServiceCall call, $0.VipClientCreateRequest request);

  $async.Future<$0.VipLibResponse> editVipClientById_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.VipClientEditRequest> $request) async {
    return editVipClientById($call, await $request);
  }

  $async.Future<$0.VipLibResponse> editVipClientById(
      $grpc.ServiceCall call, $0.VipClientEditRequest request);

  $async.Future<$0.TrajListResponse> getTrajList_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getTrajList($call, await $request);
  }

  $async.Future<$0.TrajListResponse> getTrajList(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> deleteTraj_Pre($grpc.ServiceCall $call,
      $async.Future<$0.TrajDeleteRequest> $request) async {
    return deleteTraj($call, await $request);
  }

  $async.Future<$0.Result> deleteTraj(
      $grpc.ServiceCall call, $0.TrajDeleteRequest request);

  $async.Future<$0.TrajDetailResponse> getTrajDetail_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.TrajDetailRequest> $request) async {
    return getTrajDetail($call, await $request);
  }

  $async.Future<$0.TrajDetailResponse> getTrajDetail(
      $grpc.ServiceCall call, $0.TrajDetailRequest request);

  $async.Stream<$0.TrajGenResponse> trajGen(
      $grpc.ServiceCall call, $async.Stream<$0.TrajGenRequest> request);

  $async.Future<$0.TrajGenCmdResponse> trajGenCmd_Pre($grpc.ServiceCall $call,
      $async.Future<$0.TrajGenCmdRequest> $request) async {
    return trajGenCmd($call, await $request);
  }

  $async.Future<$0.TrajGenCmdResponse> trajGenCmd(
      $grpc.ServiceCall call, $0.TrajGenCmdRequest request);

  $async.Future<$0.Result> trajOpt_Pre($grpc.ServiceCall $call,
      $async.Future<$0.TrajOptRequest> $request) async {
    return trajOpt($call, await $request);
  }

  $async.Future<$0.Result> trajOpt(
      $grpc.ServiceCall call, $0.TrajOptRequest request);

  $async.Stream<$0.TrajPlayResponse> trajPlay(
      $grpc.ServiceCall call, $async.Stream<$0.TrajPlayRequest> request);

  $async.Future<$0.Result> trajPlayCmd_Pre($grpc.ServiceCall $call,
      $async.Future<$0.TrajPlayCmdRequest> $request) async {
    return trajPlayCmd($call, await $request);
  }

  $async.Future<$0.Result> trajPlayCmd(
      $grpc.ServiceCall call, $0.TrajPlayCmdRequest request);

  $async.Future<$0.Result> updateTts_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.UpdateTts> $request) async {
    return updateTts($call, await $request);
  }

  $async.Future<$0.Result> updateTts(
      $grpc.ServiceCall call, $0.UpdateTts request);

  $async.Future<$0.Result> ctrlTts_Pre($grpc.ServiceCall $call,
      $async.Future<$0.TtsActionEntity> $request) async {
    return ctrlTts($call, await $request);
  }

  $async.Future<$0.Result> ctrlTts(
      $grpc.ServiceCall call, $0.TtsActionEntity request);

  $async.Future<$0.TtsDurationResponse> getTtsDuration_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.UpdateTts> $request) async {
    return getTtsDuration($call, await $request);
  }

  $async.Future<$0.TtsDurationResponse> getTtsDuration(
      $grpc.ServiceCall call, $0.UpdateTts request);

  $async.Future<$0.UpdateGuideTaskResponse> updateGuideTask_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.UpdateGuideTask> $request) async {
    return updateGuideTask($call, await $request);
  }

  $async.Future<$0.UpdateGuideTaskResponse> updateGuideTask(
      $grpc.ServiceCall call, $0.UpdateGuideTask request);

  $async.Future<$0.Result> updateTtsForGuide_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.UpdateTts> $request) async {
    return updateTtsForGuide($call, await $request);
  }

  $async.Future<$0.Result> updateTtsForGuide(
      $grpc.ServiceCall call, $0.UpdateTts request);

  $async.Stream<$0.CtrlTtsResponse> ctrlTtsForGuide_Pre($grpc.ServiceCall $call,
      $async.Future<$0.TtsActionEntity> $request) async* {
    yield* ctrlTtsForGuide($call, await $request);
  }

  $async.Stream<$0.CtrlTtsResponse> ctrlTtsForGuide(
      $grpc.ServiceCall call, $0.TtsActionEntity request);

  $async.Future<$0.TtsDurationResponse> getTtsDurationForGuide_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.UpdateTts> $request) async {
    return getTtsDurationForGuide($call, await $request);
  }

  $async.Future<$0.TtsDurationResponse> getTtsDurationForGuide(
      $grpc.ServiceCall call, $0.UpdateTts request);

  $async.Future<$0.GuideActionsResponse> getGuideActions_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getGuideActions($call, await $request);
  }

  $async.Future<$0.GuideActionsResponse> getGuideActions(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.GuideExpressionsResponse> getGuideExpressions_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getGuideExpressions($call, await $request);
  }

  $async.Future<$0.GuideExpressionsResponse> getGuideExpressions(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> executeGuideTaskCmd_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.GuideTaskCmd> $request) async {
    return executeGuideTaskCmd($call, await $request);
  }

  $async.Future<$0.Result> executeGuideTaskCmd(
      $grpc.ServiceCall call, $0.GuideTaskCmd request);

  $async.Stream<$0.GuideTaskState> subGuideTaskState_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async* {
    yield* subGuideTaskState($call, await $request);
  }

  $async.Stream<$0.GuideTaskState> subGuideTaskState(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> playTts_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.TtsCommand> $request) async {
    return playTts($call, await $request);
  }

  $async.Future<$0.Result> playTts(
      $grpc.ServiceCall call, $0.TtsCommand request);

  $async.Future<$0.Result> stopTts_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return stopTts($call, await $request);
  }

  $async.Future<$0.Result> stopTts(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> openRgbdCamera_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return openRgbdCamera($call, await $request);
  }

  $async.Future<$0.Result> openRgbdCamera(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> closeRgbdCamera_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return closeRgbdCamera($call, await $request);
  }

  $async.Future<$0.Result> closeRgbdCamera(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> openBinocularCamera_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return openBinocularCamera($call, await $request);
  }

  $async.Future<$0.Result> openBinocularCamera(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> closeBinocularCamera_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return closeBinocularCamera($call, await $request);
  }

  $async.Future<$0.Result> closeBinocularCamera(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> setChannelBridgeSwitch_Pre($grpc.ServiceCall $call,
      $async.Future<$0.BridgeSwitchRequest> $request) async {
    return setChannelBridgeSwitch($call, await $request);
  }

  $async.Future<$0.Result> setChannelBridgeSwitch(
      $grpc.ServiceCall call, $0.BridgeSwitchRequest request);

  $async.Future<$0.BridgeSwitchResponse> getChannelBridgeSwitch_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getChannelBridgeSwitch($call, await $request);
  }

  $async.Future<$0.BridgeSwitchResponse> getChannelBridgeSwitch(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> headMove_Pre($grpc.ServiceCall $call,
      $async.Future<$0.HeadMoveRequest> $request) async {
    return headMove($call, await $request);
  }

  $async.Future<$0.Result> headMove(
      $grpc.ServiceCall call, $0.HeadMoveRequest request);

  $async.Future<$0.Result> setSlamMode_Pre($grpc.ServiceCall $call,
      $async.Future<$0.SetSlamModeRequest> $request) async {
    return setSlamMode($call, await $request);
  }

  $async.Future<$0.Result> setSlamMode(
      $grpc.ServiceCall call, $0.SetSlamModeRequest request);

  $async.Future<$0.Result> setNavMode_Pre($grpc.ServiceCall $call,
      $async.Future<$0.SetNavModeRequest> $request) async {
    return setNavMode($call, await $request);
  }

  $async.Future<$0.Result> setNavMode(
      $grpc.ServiceCall call, $0.SetNavModeRequest request);

  $async.Future<$0.Result> setTargetGoal_Pre($grpc.ServiceCall $call,
      $async.Future<$0.SetTargetGoalRequest> $request) async {
    return setTargetGoal($call, await $request);
  }

  $async.Future<$0.Result> setTargetGoal(
      $grpc.ServiceCall call, $0.SetTargetGoalRequest request);

  $async.Future<$0.Result> sendNavTaskCmd_Pre($grpc.ServiceCall $call,
      $async.Future<$0.SendNavTaskCmdRequest> $request) async {
    return sendNavTaskCmd($call, await $request);
  }

  $async.Future<$0.Result> sendNavTaskCmd(
      $grpc.ServiceCall call, $0.SendNavTaskCmdRequest request);

  $async.Future<$0.getPointCloudMapResponse> getPointCloudMap_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getPointCloudMap($call, await $request);
  }

  $async.Future<$0.getPointCloudMapResponse> getPointCloudMap(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> enablePerception_Pre($grpc.ServiceCall $call,
      $async.Future<$0.enablePerceptionRequest> $request) async {
    return enablePerception($call, await $request);
  }

  $async.Future<$0.Result> enablePerception(
      $grpc.ServiceCall call, $0.enablePerceptionRequest request);

  $async.Future<$0.Result> sessionCtrl_Pre($grpc.ServiceCall $call,
      $async.Future<$0.SessionRequest> $request) async {
    return sessionCtrl($call, await $request);
  }

  $async.Future<$0.Result> sessionCtrl(
      $grpc.ServiceCall call, $0.SessionRequest request);

  $async.Future<$0.Result> sendRockerCtl(
      $grpc.ServiceCall call, $async.Stream<$0.Rocker> request);

  $async.Future<$0.Result> setVolume_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.Volume> $request) async {
    return setVolume($call, await $request);
  }

  $async.Future<$0.Result> setVolume($grpc.ServiceCall call, $0.Volume request);

  $async.Future<$0.VolumeResponse> getVolume_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getVolume($call, await $request);
  }

  $async.Future<$0.VolumeResponse> getVolume(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> sendSpecificGait_Pre($grpc.ServiceCall $call,
      $async.Future<$0.SpecificGaitRequest> $request) async {
    return sendSpecificGait($call, await $request);
  }

  $async.Future<$0.Result> sendSpecificGait(
      $grpc.ServiceCall call, $0.SpecificGaitRequest request);

  $async.Future<$0.CurrentGait> getCurrentGait_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getCurrentGait($call, await $request);
  }

  $async.Future<$0.CurrentGait> getCurrentGait(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.Result> sendSpecificOrder_Pre($grpc.ServiceCall $call,
      $async.Future<$0.SpecificOrderRequest> $request) async {
    return sendSpecificOrder($call, await $request);
  }

  $async.Future<$0.Result> sendSpecificOrder(
      $grpc.ServiceCall call, $0.SpecificOrderRequest request);

  $async.Stream<$0.RobotState> subscribeRobotState_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async* {
    yield* subscribeRobotState($call, await $request);
  }

  $async.Stream<$0.RobotState> subscribeRobotState(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.OneMapInfoResponse> wipeMapNoise_Pre($grpc.ServiceCall $call,
      $async.Future<$0.MapNoiseWipeRequest> $request) async {
    return wipeMapNoise($call, await $request);
  }

  $async.Future<$0.OneMapInfoResponse> wipeMapNoise(
      $grpc.ServiceCall call, $0.MapNoiseWipeRequest request);

  $async.Future<$0.Result> initialPose_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.InitialPose> $request) async {
    return initialPose($call, await $request);
  }

  $async.Future<$0.Result> initialPose(
      $grpc.ServiceCall call, $0.InitialPose request);

  $async.Future<$0.Result> mappingCmd_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.MappingCmd> $request) async {
    return mappingCmd($call, await $request);
  }

  $async.Future<$0.Result> mappingCmd(
      $grpc.ServiceCall call, $0.MappingCmd request);

  $async.Future<$0.Result> mapManagerL1_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.MapManagerL1> $request) async {
    return mapManagerL1($call, await $request);
  }

  $async.Future<$0.Result> mapManagerL1(
      $grpc.ServiceCall call, $0.MapManagerL1 request);

  $async.Future<$0.MapManagerL2Result> mapManagerL2_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.MapManagerL2> $request) async {
    return mapManagerL2($call, await $request);
  }

  $async.Future<$0.MapManagerL2Result> mapManagerL2(
      $grpc.ServiceCall call, $0.MapManagerL2 request);

  $async.Future<$0.AllMapInfoResponse> getAllMapInfo_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getAllMapInfo($call, await $request);
  }

  $async.Future<$0.AllMapInfoResponse> getAllMapInfo(
      $grpc.ServiceCall call, $0.EmptyRequest request);
}

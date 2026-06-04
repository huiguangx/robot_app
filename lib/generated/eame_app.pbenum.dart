// This is a generated file - do not edit.
//
// Generated from eame_app.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class VersionInfo extends $pb.ProtobufEnum {
  static const VersionInfo NONE =
      VersionInfo._(0, _omitEnumNames ? '' : 'NONE');
  static const VersionInfo NUMBER =
      VersionInfo._(10, _omitEnumNames ? '' : 'NUMBER');

  static const $core.List<VersionInfo> values = <VersionInfo>[
    NONE,
    NUMBER,
  ];

  static final $core.Map<$core.int, VersionInfo> _byValue =
      $pb.ProtobufEnum.initByValue(values);
  static VersionInfo? valueOf($core.int value) => _byValue[value];

  const VersionInfo._(super.value, super.name);
}

class HEAD_SPEED_GEAR extends $pb.ProtobufEnum {
  static const HEAD_SPEED_GEAR LOW =
      HEAD_SPEED_GEAR._(0, _omitEnumNames ? '' : 'LOW');
  static const HEAD_SPEED_GEAR MEDIUM =
      HEAD_SPEED_GEAR._(1, _omitEnumNames ? '' : 'MEDIUM');
  static const HEAD_SPEED_GEAR HIGHT =
      HEAD_SPEED_GEAR._(2, _omitEnumNames ? '' : 'HIGHT');

  static const $core.List<HEAD_SPEED_GEAR> values = <HEAD_SPEED_GEAR>[
    LOW,
    MEDIUM,
    HIGHT,
  ];

  static final $core.List<HEAD_SPEED_GEAR?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static HEAD_SPEED_GEAR? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HEAD_SPEED_GEAR._(super.value, super.name);
}

/// 国际化类型
class Localization extends $pb.ProtobufEnum {
  static const Localization UNKNOWN =
      Localization._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const Localization ZH_CN =
      Localization._(1, _omitEnumNames ? '' : 'ZH_CN');
  static const Localization EN_US =
      Localization._(2, _omitEnumNames ? '' : 'EN_US');

  static const $core.List<Localization> values = <Localization>[
    UNKNOWN,
    ZH_CN,
    EN_US,
  ];

  static final $core.List<Localization?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static Localization? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Localization._(super.value, super.name);
}

class ActionType extends $pb.ProtobufEnum {
  static const ActionType GAIT = ActionType._(0, _omitEnumNames ? '' : 'GAIT');
  static const ActionType ORDER =
      ActionType._(1, _omitEnumNames ? '' : 'ORDER');
  static const ActionType MODE = ActionType._(2, _omitEnumNames ? '' : 'MODE');
  static const ActionType GAIT_UNWALKABLE =
      ActionType._(3, _omitEnumNames ? '' : 'GAIT_UNWALKABLE');

  static const $core.List<ActionType> values = <ActionType>[
    GAIT,
    ORDER,
    MODE,
    GAIT_UNWALKABLE,
  ];

  static final $core.List<ActionType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static ActionType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ActionType._(super.value, super.name);
}

/// 需要暴露的特定步态，对应的值为RobotState里边的gait_id
class SpecificGaitType extends $pb.ProtobufEnum {
  static const SpecificGaitType GAIT_NONE =
      SpecificGaitType._(0, _omitEnumNames ? '' : 'GAIT_NONE');
  static const SpecificGaitType GAIT_RECOVERY_STAND =
      SpecificGaitType._(1, _omitEnumNames ? '' : 'GAIT_RECOVERY_STAND');
  static const SpecificGaitType GAIT_BALANCE_STAND =
      SpecificGaitType._(46, _omitEnumNames ? '' : 'GAIT_BALANCE_STAND');
  static const SpecificGaitType GAIT_DRAG_TEACH =
      SpecificGaitType._(47, _omitEnumNames ? '' : 'GAIT_DRAG_TEACH');
  static const SpecificGaitType GAIT_HUMAN_LIKE_WALK =
      SpecificGaitType._(78, _omitEnumNames ? '' : 'GAIT_HUMAN_LIKE_WALK');
  static const SpecificGaitType GAIT_HUMAN_LIKE_RUN =
      SpecificGaitType._(79, _omitEnumNames ? '' : 'GAIT_HUMAN_LIKE_RUN');
  static const SpecificGaitType GAIT_LOWLEVEL_CONTROL =
      SpecificGaitType._(200, _omitEnumNames ? '' : 'GAIT_LOWLEVEL_CONTROL');

  static const $core.List<SpecificGaitType> values = <SpecificGaitType>[
    GAIT_NONE,
    GAIT_RECOVERY_STAND,
    GAIT_BALANCE_STAND,
    GAIT_DRAG_TEACH,
    GAIT_HUMAN_LIKE_WALK,
    GAIT_HUMAN_LIKE_RUN,
    GAIT_LOWLEVEL_CONTROL,
  ];

  static final $core.Map<$core.int, SpecificGaitType> _byValue =
      $pb.ProtobufEnum.initByValue(values);
  static SpecificGaitType? valueOf($core.int value) => _byValue[value];

  const SpecificGaitType._(super.value, super.name);
}

/// 需要暴露的特定指令，对应的值为RobotState里边的order_id
class SpecificOrderType extends $pb.ProtobufEnum {
  static const SpecificOrderType ORDER_NONE =
      SpecificOrderType._(0, _omitEnumNames ? '' : 'ORDER_NONE');
  static const SpecificOrderType START_ARM_SINGLE_JOINT_CTRL =
      SpecificOrderType._(
          2, _omitEnumNames ? '' : 'START_ARM_SINGLE_JOINT_CTRL');
  static const SpecificOrderType RECOVERY_STAND =
      SpecificOrderType._(103, _omitEnumNames ? '' : 'RECOVERY_STAND');
  static const SpecificOrderType HUMANOID_STORE_HAIRDRIER_HOLD =
      SpecificOrderType._(
          320, _omitEnumNames ? '' : 'HUMANOID_STORE_HAIRDRIER_HOLD');
  static const SpecificOrderType HUMANOID_STORE_HAIRDRIER_DEMONSTRATE =
      SpecificOrderType._(
          321, _omitEnumNames ? '' : 'HUMANOID_STORE_HAIRDRIER_DEMONSTRATE');
  static const SpecificOrderType HUMANOID_STORE_HAIRDRIER_INTERRUPT =
      SpecificOrderType._(
          322, _omitEnumNames ? '' : 'HUMANOID_STORE_HAIRDRIER_INTERRUPT');
  static const SpecificOrderType ORDER_CELEBRATE =
      SpecificOrderType._(201, _omitEnumNames ? '' : 'ORDER_CELEBRATE');
  static const SpecificOrderType ORDER_SHAKE_HAND_REACHOUT =
      SpecificOrderType._(
          217, _omitEnumNames ? '' : 'ORDER_SHAKE_HAND_REACHOUT');
  static const SpecificOrderType ORDER_SHAKE_WITH_DRAW =
      SpecificOrderType._(218, _omitEnumNames ? '' : 'ORDER_SHAKE_WITH_DRAW');
  static const SpecificOrderType ORDER_NOD =
      SpecificOrderType._(219, _omitEnumNames ? '' : 'ORDER_NOD');
  static const SpecificOrderType ORDER_SHAKE =
      SpecificOrderType._(220, _omitEnumNames ? '' : 'ORDER_SHAKE');
  static const SpecificOrderType ORDER_CIRCLE_HEAD =
      SpecificOrderType._(221, _omitEnumNames ? '' : 'ORDER_CIRCLE_HEAD');
  static const SpecificOrderType ORDER_GTEETING =
      SpecificOrderType._(301, _omitEnumNames ? '' : 'ORDER_GTEETING');
  static const SpecificOrderType ORDER_POINT_GROUND =
      SpecificOrderType._(302, _omitEnumNames ? '' : 'ORDER_POINT_GROUND');
  static const SpecificOrderType ORDER_POINT_GROUND_WITH_DRAW =
      SpecificOrderType._(
          303, _omitEnumNames ? '' : 'ORDER_POINT_GROUND_WITH_DRAW');
  static const SpecificOrderType ORDER_SPREAD_HAND =
      SpecificOrderType._(304, _omitEnumNames ? '' : 'ORDER_SPREAD_HAND');
  static const SpecificOrderType ORDER_SPREAD_HAND_WITH_DRAW =
      SpecificOrderType._(
          305, _omitEnumNames ? '' : 'ORDER_SPREAD_HAND_WITH_DRAW');
  static const SpecificOrderType ORDER_TURN_AWAY =
      SpecificOrderType._(306, _omitEnumNames ? '' : 'ORDER_TURN_AWAY');
  static const SpecificOrderType ORDER_TURN_BACK =
      SpecificOrderType._(307, _omitEnumNames ? '' : 'ORDER_TURN_BACK');

  static const $core.List<SpecificOrderType> values = <SpecificOrderType>[
    ORDER_NONE,
    START_ARM_SINGLE_JOINT_CTRL,
    RECOVERY_STAND,
    HUMANOID_STORE_HAIRDRIER_HOLD,
    HUMANOID_STORE_HAIRDRIER_DEMONSTRATE,
    HUMANOID_STORE_HAIRDRIER_INTERRUPT,
    ORDER_CELEBRATE,
    ORDER_SHAKE_HAND_REACHOUT,
    ORDER_SHAKE_WITH_DRAW,
    ORDER_NOD,
    ORDER_SHAKE,
    ORDER_CIRCLE_HEAD,
    ORDER_GTEETING,
    ORDER_POINT_GROUND,
    ORDER_POINT_GROUND_WITH_DRAW,
    ORDER_SPREAD_HAND,
    ORDER_SPREAD_HAND_WITH_DRAW,
    ORDER_TURN_AWAY,
    ORDER_TURN_BACK,
  ];

  static final $core.Map<$core.int, SpecificOrderType> _byValue =
      $pb.ProtobufEnum.initByValue(values);
  static SpecificOrderType? valueOf($core.int value) => _byValue[value];

  const SpecificOrderType._(super.value, super.name);
}

class BridgeSwitchType extends $pb.ProtobufEnum {
  static const BridgeSwitchType BridgeSwitchType_UNKNOWN =
      BridgeSwitchType._(0, _omitEnumNames ? '' : 'BridgeSwitchType_UNKNOWN');
  static const BridgeSwitchType BridgeSwitchType_LIDAR =
      BridgeSwitchType._(1, _omitEnumNames ? '' : 'BridgeSwitchType_LIDAR');
  static const BridgeSwitchType BridgeSwitchType_Binocular =
      BridgeSwitchType._(2, _omitEnumNames ? '' : 'BridgeSwitchType_Binocular');
  static const BridgeSwitchType BridgeSwitchType_HEAD_RGBD =
      BridgeSwitchType._(3, _omitEnumNames ? '' : 'BridgeSwitchType_HEAD_RGBD');
  static const BridgeSwitchType BridgeSwitchType_AUDIO_STREAM =
      BridgeSwitchType._(
          4, _omitEnumNames ? '' : 'BridgeSwitchType_AUDIO_STREAM');
  static const BridgeSwitchType BridgeSwitchType_SPEECH_STATE =
      BridgeSwitchType._(
          5, _omitEnumNames ? '' : 'BridgeSwitchType_SPEECH_STATE');
  static const BridgeSwitchType BridgeSwitchType_MAPPING_POINT_CLOUD_MAP =
      BridgeSwitchType._(
          6, _omitEnumNames ? '' : 'BridgeSwitchType_MAPPING_POINT_CLOUD_MAP');
  static const BridgeSwitchType BridgeSwitchType_ODOM =
      BridgeSwitchType._(7, _omitEnumNames ? '' : 'BridgeSwitchType_ODOM');

  static const $core.List<BridgeSwitchType> values = <BridgeSwitchType>[
    BridgeSwitchType_UNKNOWN,
    BridgeSwitchType_LIDAR,
    BridgeSwitchType_Binocular,
    BridgeSwitchType_HEAD_RGBD,
    BridgeSwitchType_AUDIO_STREAM,
    BridgeSwitchType_SPEECH_STATE,
    BridgeSwitchType_MAPPING_POINT_CLOUD_MAP,
    BridgeSwitchType_ODOM,
  ];

  static final $core.List<BridgeSwitchType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 7);
  static BridgeSwitchType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BridgeSwitchType._(super.value, super.name);
}

/// SLAM模式
class SlamMode extends $pb.ProtobufEnum {
  static const SlamMode SLAM_IDLE =
      SlamMode._(0, _omitEnumNames ? '' : 'SLAM_IDLE');
  static const SlamMode SLAM_MAPPING =
      SlamMode._(1, _omitEnumNames ? '' : 'SLAM_MAPPING');
  static const SlamMode SLAM_LASER_ODOMETRY =
      SlamMode._(2, _omitEnumNames ? '' : 'SLAM_LASER_ODOMETRY');
  static const SlamMode SLAM_LOCALIZATION =
      SlamMode._(3, _omitEnumNames ? '' : 'SLAM_LOCALIZATION');
  static const SlamMode SLAM_MAP_EXPANDING =
      SlamMode._(4, _omitEnumNames ? '' : 'SLAM_MAP_EXPANDING');

  static const $core.List<SlamMode> values = <SlamMode>[
    SLAM_IDLE,
    SLAM_MAPPING,
    SLAM_LASER_ODOMETRY,
    SLAM_LOCALIZATION,
    SLAM_MAP_EXPANDING,
  ];

  static final $core.List<SlamMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static SlamMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SlamMode._(super.value, super.name);
}

/// 导航模式
class NavMode extends $pb.ProtobufEnum {
  static const NavMode NAV_IDLE =
      NavMode._(0, _omitEnumNames ? '' : 'NAV_IDLE');
  static const NavMode NAV_GRID_MAP =
      NavMode._(1, _omitEnumNames ? '' : 'NAV_GRID_MAP');

  static const $core.List<NavMode> values = <NavMode>[
    NAV_IDLE,
    NAV_GRID_MAP,
  ];

  static final $core.List<NavMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static NavMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const NavMode._(super.value, super.name);
}

/// 导航指令
class TaskCmd extends $pb.ProtobufEnum {
  static const TaskCmd DEFAULT = TaskCmd._(0, _omitEnumNames ? '' : 'DEFAULT');
  static const TaskCmd PAUSE = TaskCmd._(1, _omitEnumNames ? '' : 'PAUSE');
  static const TaskCmd RESUME = TaskCmd._(2, _omitEnumNames ? '' : 'RESUME');
  static const TaskCmd CANCEL = TaskCmd._(3, _omitEnumNames ? '' : 'CANCEL');

  static const $core.List<TaskCmd> values = <TaskCmd>[
    DEFAULT,
    PAUSE,
    RESUME,
    CANCEL,
  ];

  static final $core.List<TaskCmd?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static TaskCmd? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TaskCmd._(super.value, super.name);
}

class TRAJ_DISPLAY_MODE extends $pb.ProtobufEnum {
  static const TRAJ_DISPLAY_MODE DISPLAY_MODE_UNKNOWN =
      TRAJ_DISPLAY_MODE._(0, _omitEnumNames ? '' : 'DISPLAY_MODE_UNKNOWN');
  static const TRAJ_DISPLAY_MODE REMOTE =
      TRAJ_DISPLAY_MODE._(1, _omitEnumNames ? '' : 'REMOTE');
  static const TRAJ_DISPLAY_MODE GUIDE =
      TRAJ_DISPLAY_MODE._(8, _omitEnumNames ? '' : 'GUIDE');

  static const $core.List<TRAJ_DISPLAY_MODE> values = <TRAJ_DISPLAY_MODE>[
    DISPLAY_MODE_UNKNOWN,
    REMOTE,
    GUIDE,
  ];

  static final $core.Map<$core.int, TRAJ_DISPLAY_MODE> _byValue =
      $pb.ProtobufEnum.initByValue(values);
  static TRAJ_DISPLAY_MODE? valueOf($core.int value) => _byValue[value];

  const TRAJ_DISPLAY_MODE._(super.value, super.name);
}

class TtsCommand_TtsPriority extends $pb.ProtobufEnum {
  static const TtsCommand_TtsPriority HIGH =
      TtsCommand_TtsPriority._(0, _omitEnumNames ? '' : 'HIGH');
  static const TtsCommand_TtsPriority MID =
      TtsCommand_TtsPriority._(1, _omitEnumNames ? '' : 'MID');
  static const TtsCommand_TtsPriority LOW =
      TtsCommand_TtsPriority._(2, _omitEnumNames ? '' : 'LOW');

  static const $core.List<TtsCommand_TtsPriority> values =
      <TtsCommand_TtsPriority>[
    HIGH,
    MID,
    LOW,
  ];

  static final $core.List<TtsCommand_TtsPriority?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static TtsCommand_TtsPriority? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TtsCommand_TtsPriority._(super.value, super.name);
}

class TtsCommand_TtsMode extends $pb.ProtobufEnum {
  static const TtsCommand_TtsMode CLEARTOP =
      TtsCommand_TtsMode._(0, _omitEnumNames ? '' : 'CLEARTOP');
  static const TtsCommand_TtsMode ADD =
      TtsCommand_TtsMode._(1, _omitEnumNames ? '' : 'ADD');
  static const TtsCommand_TtsMode CLEARBUFFER =
      TtsCommand_TtsMode._(2, _omitEnumNames ? '' : 'CLEARBUFFER');

  static const $core.List<TtsCommand_TtsMode> values = <TtsCommand_TtsMode>[
    CLEARTOP,
    ADD,
    CLEARBUFFER,
  ];

  static final $core.List<TtsCommand_TtsMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static TtsCommand_TtsMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TtsCommand_TtsMode._(super.value, super.name);
}

class MediaInfo_MediaAction extends $pb.ProtobufEnum {
  static const MediaInfo_MediaAction TakePhoto =
      MediaInfo_MediaAction._(0, _omitEnumNames ? '' : 'TakePhoto');
  static const MediaInfo_MediaAction TakeVideo =
      MediaInfo_MediaAction._(1, _omitEnumNames ? '' : 'TakeVideo');

  static const $core.List<MediaInfo_MediaAction> values =
      <MediaInfo_MediaAction>[
    TakePhoto,
    TakeVideo,
  ];

  static final $core.List<MediaInfo_MediaAction?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static MediaInfo_MediaAction? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MediaInfo_MediaAction._(super.value, super.name);
}

class MediaInfo_MediaState extends $pb.ProtobufEnum {
  static const MediaInfo_MediaState NONE =
      MediaInfo_MediaState._(0, _omitEnumNames ? '' : 'NONE');
  static const MediaInfo_MediaState START =
      MediaInfo_MediaState._(1, _omitEnumNames ? '' : 'START');
  static const MediaInfo_MediaState ONGOING =
      MediaInfo_MediaState._(2, _omitEnumNames ? '' : 'ONGOING');
  static const MediaInfo_MediaState SUCCESS =
      MediaInfo_MediaState._(3, _omitEnumNames ? '' : 'SUCCESS');
  static const MediaInfo_MediaState FAIL =
      MediaInfo_MediaState._(4, _omitEnumNames ? '' : 'FAIL');

  static const $core.List<MediaInfo_MediaState> values = <MediaInfo_MediaState>[
    NONE,
    START,
    ONGOING,
    SUCCESS,
    FAIL,
  ];

  static final $core.List<MediaInfo_MediaState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static MediaInfo_MediaState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MediaInfo_MediaState._(super.value, super.name);
}

class CheckoutMode_request_Mode extends $pb.ProtobufEnum {
  static const CheckoutMode_request_Mode DEFAULT =
      CheckoutMode_request_Mode._(0, _omitEnumNames ? '' : 'DEFAULT');
  static const CheckoutMode_request_Mode REMOTE =
      CheckoutMode_request_Mode._(1, _omitEnumNames ? '' : 'REMOTE');
  static const CheckoutMode_request_Mode TRACK =
      CheckoutMode_request_Mode._(2, _omitEnumNames ? '' : 'TRACK');
  static const CheckoutMode_request_Mode CRUISE =
      CheckoutMode_request_Mode._(3, _omitEnumNames ? '' : 'CRUISE');
  static const CheckoutMode_request_Mode SMART_WITHOUT_MAP =
      CheckoutMode_request_Mode._(4, _omitEnumNames ? '' : 'SMART_WITHOUT_MAP');
  static const CheckoutMode_request_Mode SMART_WITH_MAP =
      CheckoutMode_request_Mode._(5, _omitEnumNames ? '' : 'SMART_WITH_MAP');
  static const CheckoutMode_request_Mode SCRATCH =
      CheckoutMode_request_Mode._(6, _omitEnumNames ? '' : 'SCRATCH');
  static const CheckoutMode_request_Mode BUSINESS_STORE =
      CheckoutMode_request_Mode._(7, _omitEnumNames ? '' : 'BUSINESS_STORE');
  static const CheckoutMode_request_Mode GUIDE =
      CheckoutMode_request_Mode._(8, _omitEnumNames ? '' : 'GUIDE');

  static const $core.List<CheckoutMode_request_Mode> values =
      <CheckoutMode_request_Mode>[
    DEFAULT,
    REMOTE,
    TRACK,
    CRUISE,
    SMART_WITHOUT_MAP,
    SMART_WITH_MAP,
    SCRATCH,
    BUSINESS_STORE,
    GUIDE,
  ];

  static final $core.List<CheckoutMode_request_Mode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 8);
  static CheckoutMode_request_Mode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CheckoutMode_request_Mode._(super.value, super.name);
}

class HeadCtlNew_BUTTON_TYPE extends $pb.ProtobufEnum {
  static const HeadCtlNew_BUTTON_TYPE LEFT =
      HeadCtlNew_BUTTON_TYPE._(0, _omitEnumNames ? '' : 'LEFT');
  static const HeadCtlNew_BUTTON_TYPE RIGHT =
      HeadCtlNew_BUTTON_TYPE._(1, _omitEnumNames ? '' : 'RIGHT');
  static const HeadCtlNew_BUTTON_TYPE RESET =
      HeadCtlNew_BUTTON_TYPE._(2, _omitEnumNames ? '' : 'RESET');
  static const HeadCtlNew_BUTTON_TYPE UP =
      HeadCtlNew_BUTTON_TYPE._(3, _omitEnumNames ? '' : 'UP');
  static const HeadCtlNew_BUTTON_TYPE DOWN =
      HeadCtlNew_BUTTON_TYPE._(4, _omitEnumNames ? '' : 'DOWN');

  static const $core.List<HeadCtlNew_BUTTON_TYPE> values =
      <HeadCtlNew_BUTTON_TYPE>[
    LEFT,
    RIGHT,
    RESET,
    UP,
    DOWN,
  ];

  static final $core.List<HeadCtlNew_BUTTON_TYPE?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static HeadCtlNew_BUTTON_TYPE? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeadCtlNew_BUTTON_TYPE._(super.value, super.name);
}

class ArmCtrl_BUTTON_TYPE extends $pb.ProtobufEnum {
  static const ArmCtrl_BUTTON_TYPE INCREASE =
      ArmCtrl_BUTTON_TYPE._(0, _omitEnumNames ? '' : 'INCREASE');
  static const ArmCtrl_BUTTON_TYPE DECREASE =
      ArmCtrl_BUTTON_TYPE._(1, _omitEnumNames ? '' : 'DECREASE');
  static const ArmCtrl_BUTTON_TYPE RESET =
      ArmCtrl_BUTTON_TYPE._(2, _omitEnumNames ? '' : 'RESET');

  static const $core.List<ArmCtrl_BUTTON_TYPE> values = <ArmCtrl_BUTTON_TYPE>[
    INCREASE,
    DECREASE,
    RESET,
  ];

  static final $core.List<ArmCtrl_BUTTON_TYPE?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ArmCtrl_BUTTON_TYPE? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ArmCtrl_BUTTON_TYPE._(super.value, super.name);
}

class ArmCtrl_ARM_TYPE extends $pb.ProtobufEnum {
  static const ArmCtrl_ARM_TYPE ARM_L =
      ArmCtrl_ARM_TYPE._(0, _omitEnumNames ? '' : 'ARM_L');
  static const ArmCtrl_ARM_TYPE ARM_R =
      ArmCtrl_ARM_TYPE._(1, _omitEnumNames ? '' : 'ARM_R');

  static const $core.List<ArmCtrl_ARM_TYPE> values = <ArmCtrl_ARM_TYPE>[
    ARM_L,
    ARM_R,
  ];

  static final $core.List<ArmCtrl_ARM_TYPE?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static ArmCtrl_ARM_TYPE? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ArmCtrl_ARM_TYPE._(super.value, super.name);
}

class ArmCtrl_JOINT_INDEX extends $pb.ProtobufEnum {
  static const ArmCtrl_JOINT_INDEX JOINT_1 =
      ArmCtrl_JOINT_INDEX._(0, _omitEnumNames ? '' : 'JOINT_1');
  static const ArmCtrl_JOINT_INDEX JOINT_2 =
      ArmCtrl_JOINT_INDEX._(1, _omitEnumNames ? '' : 'JOINT_2');
  static const ArmCtrl_JOINT_INDEX JOINT_3 =
      ArmCtrl_JOINT_INDEX._(2, _omitEnumNames ? '' : 'JOINT_3');
  static const ArmCtrl_JOINT_INDEX JOINT_4 =
      ArmCtrl_JOINT_INDEX._(3, _omitEnumNames ? '' : 'JOINT_4');
  static const ArmCtrl_JOINT_INDEX JOINT_5 =
      ArmCtrl_JOINT_INDEX._(4, _omitEnumNames ? '' : 'JOINT_5');
  static const ArmCtrl_JOINT_INDEX JOINT_6 =
      ArmCtrl_JOINT_INDEX._(5, _omitEnumNames ? '' : 'JOINT_6');
  static const ArmCtrl_JOINT_INDEX JOINT_7 =
      ArmCtrl_JOINT_INDEX._(6, _omitEnumNames ? '' : 'JOINT_7');
  static const ArmCtrl_JOINT_INDEX JOINT_8 =
      ArmCtrl_JOINT_INDEX._(7, _omitEnumNames ? '' : 'JOINT_8');
  static const ArmCtrl_JOINT_INDEX JOINT_9 =
      ArmCtrl_JOINT_INDEX._(8, _omitEnumNames ? '' : 'JOINT_9');
  static const ArmCtrl_JOINT_INDEX JOINT_10 =
      ArmCtrl_JOINT_INDEX._(9, _omitEnumNames ? '' : 'JOINT_10');

  static const $core.List<ArmCtrl_JOINT_INDEX> values = <ArmCtrl_JOINT_INDEX>[
    JOINT_1,
    JOINT_2,
    JOINT_3,
    JOINT_4,
    JOINT_5,
    JOINT_6,
    JOINT_7,
    JOINT_8,
    JOINT_9,
    JOINT_10,
  ];

  static final $core.List<ArmCtrl_JOINT_INDEX?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 9);
  static ArmCtrl_JOINT_INDEX? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ArmCtrl_JOINT_INDEX._(super.value, super.name);
}

class ArmCtrl_SPEED_LEVEL extends $pb.ProtobufEnum {
  static const ArmCtrl_SPEED_LEVEL SLOW =
      ArmCtrl_SPEED_LEVEL._(0, _omitEnumNames ? '' : 'SLOW');
  static const ArmCtrl_SPEED_LEVEL MEDIUM =
      ArmCtrl_SPEED_LEVEL._(1, _omitEnumNames ? '' : 'MEDIUM');
  static const ArmCtrl_SPEED_LEVEL FAST =
      ArmCtrl_SPEED_LEVEL._(2, _omitEnumNames ? '' : 'FAST');

  static const $core.List<ArmCtrl_SPEED_LEVEL> values = <ArmCtrl_SPEED_LEVEL>[
    SLOW,
    MEDIUM,
    FAST,
  ];

  static final $core.List<ArmCtrl_SPEED_LEVEL?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ArmCtrl_SPEED_LEVEL? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ArmCtrl_SPEED_LEVEL._(super.value, super.name);
}

class BatteryState_State extends $pb.ProtobufEnum {
  static const BatteryState_State UNKNOWN =
      BatteryState_State._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const BatteryState_State GOOD =
      BatteryState_State._(1, _omitEnumNames ? '' : 'GOOD');
  static const BatteryState_State OVERHEAT =
      BatteryState_State._(2, _omitEnumNames ? '' : 'OVERHEAT');
  static const BatteryState_State DEAD =
      BatteryState_State._(3, _omitEnumNames ? '' : 'DEAD');
  static const BatteryState_State OVERVOLTAGE =
      BatteryState_State._(4, _omitEnumNames ? '' : 'OVERVOLTAGE');
  static const BatteryState_State UNSPEC_FAILURE =
      BatteryState_State._(5, _omitEnumNames ? '' : 'UNSPEC_FAILURE');
  static const BatteryState_State COLD =
      BatteryState_State._(6, _omitEnumNames ? '' : 'COLD');
  static const BatteryState_State WATCHDOG_TIMER_EXPIRE =
      BatteryState_State._(7, _omitEnumNames ? '' : 'WATCHDOG_TIMER_EXPIRE');
  static const BatteryState_State SAFETY_TIMER_EXPIRE =
      BatteryState_State._(8, _omitEnumNames ? '' : 'SAFETY_TIMER_EXPIRE');

  static const $core.List<BatteryState_State> values = <BatteryState_State>[
    UNKNOWN,
    GOOD,
    OVERHEAT,
    DEAD,
    OVERVOLTAGE,
    UNSPEC_FAILURE,
    COLD,
    WATCHDOG_TIMER_EXPIRE,
    SAFETY_TIMER_EXPIRE,
  ];

  static final $core.List<BatteryState_State?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 8);
  static BatteryState_State? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BatteryState_State._(super.value, super.name);
}

class DetectionBox_Type extends $pb.ProtobufEnum {
  static const DetectionBox_Type OWNER =
      DetectionBox_Type._(0, _omitEnumNames ? '' : 'OWNER');
  static const DetectionBox_Type REGISTERED =
      DetectionBox_Type._(1, _omitEnumNames ? '' : 'REGISTERED');
  static const DetectionBox_Type STRANGER =
      DetectionBox_Type._(2, _omitEnumNames ? '' : 'STRANGER');

  static const $core.List<DetectionBox_Type> values = <DetectionBox_Type>[
    OWNER,
    REGISTERED,
    STRANGER,
  ];

  static final $core.List<DetectionBox_Type?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static DetectionBox_Type? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DetectionBox_Type._(super.value, super.name);
}

class SessionRequest_ConnectionType extends $pb.ProtobufEnum {
  static const SessionRequest_ConnectionType UNKNOWN =
      SessionRequest_ConnectionType._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const SessionRequest_ConnectionType AP =
      SessionRequest_ConnectionType._(1, _omitEnumNames ? '' : 'AP');
  static const SessionRequest_ConnectionType WIFI =
      SessionRequest_ConnectionType._(2, _omitEnumNames ? '' : 'WIFI');
  static const SessionRequest_ConnectionType WIRED =
      SessionRequest_ConnectionType._(3, _omitEnumNames ? '' : 'WIRED');

  static const $core.List<SessionRequest_ConnectionType> values =
      <SessionRequest_ConnectionType>[
    UNKNOWN,
    AP,
    WIFI,
    WIRED,
  ];

  static final $core.List<SessionRequest_ConnectionType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static SessionRequest_ConnectionType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SessionRequest_ConnectionType._(super.value, super.name);
}

class CommonConfigItem_ActionLevel extends $pb.ProtobufEnum {
  static const CommonConfigItem_ActionLevel Default =
      CommonConfigItem_ActionLevel._(0, _omitEnumNames ? '' : 'Default');
  static const CommonConfigItem_ActionLevel Debug =
      CommonConfigItem_ActionLevel._(1, _omitEnumNames ? '' : 'Debug');

  static const $core.List<CommonConfigItem_ActionLevel> values =
      <CommonConfigItem_ActionLevel>[
    Default,
    Debug,
  ];

  static final $core.List<CommonConfigItem_ActionLevel?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static CommonConfigItem_ActionLevel? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CommonConfigItem_ActionLevel._(super.value, super.name);
}

class GuideTaskCmd_CMD extends $pb.ProtobufEnum {
  static const GuideTaskCmd_CMD NONE =
      GuideTaskCmd_CMD._(0, _omitEnumNames ? '' : 'NONE');
  static const GuideTaskCmd_CMD START =
      GuideTaskCmd_CMD._(1, _omitEnumNames ? '' : 'START');
  static const GuideTaskCmd_CMD END =
      GuideTaskCmd_CMD._(2, _omitEnumNames ? '' : 'END');
  static const GuideTaskCmd_CMD PAUSE =
      GuideTaskCmd_CMD._(3, _omitEnumNames ? '' : 'PAUSE');
  static const GuideTaskCmd_CMD RESUME =
      GuideTaskCmd_CMD._(4, _omitEnumNames ? '' : 'RESUME');

  static const $core.List<GuideTaskCmd_CMD> values = <GuideTaskCmd_CMD>[
    NONE,
    START,
    END,
    PAUSE,
    RESUME,
  ];

  static final $core.List<GuideTaskCmd_CMD?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static GuideTaskCmd_CMD? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const GuideTaskCmd_CMD._(super.value, super.name);
}

class GuideTaskState_GUIDE_TASK_STATE extends $pb.ProtobufEnum {
  static const GuideTaskState_GUIDE_TASK_STATE IDLE =
      GuideTaskState_GUIDE_TASK_STATE._(0, _omitEnumNames ? '' : 'IDLE');
  static const GuideTaskState_GUIDE_TASK_STATE RUNNING =
      GuideTaskState_GUIDE_TASK_STATE._(1, _omitEnumNames ? '' : 'RUNNING');
  static const GuideTaskState_GUIDE_TASK_STATE SUCCEED =
      GuideTaskState_GUIDE_TASK_STATE._(2, _omitEnumNames ? '' : 'SUCCEED');
  static const GuideTaskState_GUIDE_TASK_STATE FAILED =
      GuideTaskState_GUIDE_TASK_STATE._(3, _omitEnumNames ? '' : 'FAILED');
  static const GuideTaskState_GUIDE_TASK_STATE PAUSE_SUCCEED =
      GuideTaskState_GUIDE_TASK_STATE._(
          4, _omitEnumNames ? '' : 'PAUSE_SUCCEED');
  static const GuideTaskState_GUIDE_TASK_STATE PAUSE_FAILED =
      GuideTaskState_GUIDE_TASK_STATE._(
          5, _omitEnumNames ? '' : 'PAUSE_FAILED');
  static const GuideTaskState_GUIDE_TASK_STATE RESUME_SUCCEED =
      GuideTaskState_GUIDE_TASK_STATE._(
          6, _omitEnumNames ? '' : 'RESUME_SUCCEED');
  static const GuideTaskState_GUIDE_TASK_STATE RESUME_FAILED =
      GuideTaskState_GUIDE_TASK_STATE._(
          7, _omitEnumNames ? '' : 'RESUME_FAILED');
  static const GuideTaskState_GUIDE_TASK_STATE END_SUCCEED =
      GuideTaskState_GUIDE_TASK_STATE._(8, _omitEnumNames ? '' : 'END_SUCCEED');
  static const GuideTaskState_GUIDE_TASK_STATE END_FAILED =
      GuideTaskState_GUIDE_TASK_STATE._(9, _omitEnumNames ? '' : 'END_FAILED');
  static const GuideTaskState_GUIDE_TASK_STATE FAILED_FOR_OBSTACLE =
      GuideTaskState_GUIDE_TASK_STATE._(
          10, _omitEnumNames ? '' : 'FAILED_FOR_OBSTACLE');

  static const $core.List<GuideTaskState_GUIDE_TASK_STATE> values =
      <GuideTaskState_GUIDE_TASK_STATE>[
    IDLE,
    RUNNING,
    SUCCEED,
    FAILED,
    PAUSE_SUCCEED,
    PAUSE_FAILED,
    RESUME_SUCCEED,
    RESUME_FAILED,
    END_SUCCEED,
    END_FAILED,
    FAILED_FOR_OBSTACLE,
  ];

  static final $core.List<GuideTaskState_GUIDE_TASK_STATE?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 10);
  static GuideTaskState_GUIDE_TASK_STATE? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const GuideTaskState_GUIDE_TASK_STATE._(super.value, super.name);
}

class MappingCmd_CMD extends $pb.ProtobufEnum {
  static const MappingCmd_CMD NONE =
      MappingCmd_CMD._(0, _omitEnumNames ? '' : 'NONE');
  static const MappingCmd_CMD MAPPING_MANUAL =
      MappingCmd_CMD._(1, _omitEnumNames ? '' : 'MAPPING_MANUAL');
  static const MappingCmd_CMD MAPPING_EXPAND =
      MappingCmd_CMD._(2, _omitEnumNames ? '' : 'MAPPING_EXPAND');
  static const MappingCmd_CMD MAPPING_DISCARD =
      MappingCmd_CMD._(3, _omitEnumNames ? '' : 'MAPPING_DISCARD');
  static const MappingCmd_CMD SAVE_MAPPING_MANUAL =
      MappingCmd_CMD._(4, _omitEnumNames ? '' : 'SAVE_MAPPING_MANUAL');
  static const MappingCmd_CMD SAVE_MAPPING_EXPAND =
      MappingCmd_CMD._(5, _omitEnumNames ? '' : 'SAVE_MAPPING_EXPAND');
  static const MappingCmd_CMD MAPPING_MANUAL_CRADLE =
      MappingCmd_CMD._(6, _omitEnumNames ? '' : 'MAPPING_MANUAL_CRADLE');

  static const $core.List<MappingCmd_CMD> values = <MappingCmd_CMD>[
    NONE,
    MAPPING_MANUAL,
    MAPPING_EXPAND,
    MAPPING_DISCARD,
    SAVE_MAPPING_MANUAL,
    SAVE_MAPPING_EXPAND,
    MAPPING_MANUAL_CRADLE,
  ];

  static final $core.List<MappingCmd_CMD?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static MappingCmd_CMD? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MappingCmd_CMD._(super.value, super.name);
}

class MapManagerL1_CMD extends $pb.ProtobufEnum {
  static const MapManagerL1_CMD PLACE_HOLD =
      MapManagerL1_CMD._(0, _omitEnumNames ? '' : 'PLACE_HOLD');
  static const MapManagerL1_CMD DELETE =
      MapManagerL1_CMD._(1, _omitEnumNames ? '' : 'DELETE');
  static const MapManagerL1_CMD RENAME =
      MapManagerL1_CMD._(2, _omitEnumNames ? '' : 'RENAME');
  static const MapManagerL1_CMD SET_DEFAULT =
      MapManagerL1_CMD._(3, _omitEnumNames ? '' : 'SET_DEFAULT');

  static const $core.List<MapManagerL1_CMD> values = <MapManagerL1_CMD>[
    PLACE_HOLD,
    DELETE,
    RENAME,
    SET_DEFAULT,
  ];

  static final $core.List<MapManagerL1_CMD?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static MapManagerL1_CMD? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MapManagerL1_CMD._(super.value, super.name);
}

class MapManagerL2_CMD extends $pb.ProtobufEnum {
  static const MapManagerL2_CMD PLACE_HOLD =
      MapManagerL2_CMD._(0, _omitEnumNames ? '' : 'PLACE_HOLD');
  static const MapManagerL2_CMD GET_MAP_LIST =
      MapManagerL2_CMD._(1, _omitEnumNames ? '' : 'GET_MAP_LIST');
  static const MapManagerL2_CMD DELETE =
      MapManagerL2_CMD._(2, _omitEnumNames ? '' : 'DELETE');
  static const MapManagerL2_CMD ENABLE =
      MapManagerL2_CMD._(3, _omitEnumNames ? '' : 'ENABLE');

  static const $core.List<MapManagerL2_CMD> values = <MapManagerL2_CMD>[
    PLACE_HOLD,
    GET_MAP_LIST,
    DELETE,
    ENABLE,
  ];

  static final $core.List<MapManagerL2_CMD?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static MapManagerL2_CMD? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MapManagerL2_CMD._(super.value, super.name);
}

class FaceRegisterCmd_CMD extends $pb.ProtobufEnum {
  static const FaceRegisterCmd_CMD START_REGISTER =
      FaceRegisterCmd_CMD._(0, _omitEnumNames ? '' : 'START_REGISTER');
  static const FaceRegisterCmd_CMD EXIT_REGISTER =
      FaceRegisterCmd_CMD._(1, _omitEnumNames ? '' : 'EXIT_REGISTER');
  static const FaceRegisterCmd_CMD CONFIRM_REGISTER =
      FaceRegisterCmd_CMD._(2, _omitEnumNames ? '' : 'CONFIRM_REGISTER');
  static const FaceRegisterCmd_CMD CANCEL_REGISTER =
      FaceRegisterCmd_CMD._(3, _omitEnumNames ? '' : 'CANCEL_REGISTER');
  static const FaceRegisterCmd_CMD RE_REGISTER_IMAGE =
      FaceRegisterCmd_CMD._(4, _omitEnumNames ? '' : 'RE_REGISTER_IMAGE');
  static const FaceRegisterCmd_CMD RE_REGISTER_USER =
      FaceRegisterCmd_CMD._(5, _omitEnumNames ? '' : 'RE_REGISTER_USER');
  static const FaceRegisterCmd_CMD DELETE_USER =
      FaceRegisterCmd_CMD._(6, _omitEnumNames ? '' : 'DELETE_USER');
  static const FaceRegisterCmd_CMD DELETE_STRANGER =
      FaceRegisterCmd_CMD._(7, _omitEnumNames ? '' : 'DELETE_STRANGER');
  static const FaceRegisterCmd_CMD MOVE_TO_WHITELIST =
      FaceRegisterCmd_CMD._(8, _omitEnumNames ? '' : 'MOVE_TO_WHITELIST');
  static const FaceRegisterCmd_CMD MOVE_TO_BLACKLIST =
      FaceRegisterCmd_CMD._(9, _omitEnumNames ? '' : 'MOVE_TO_BLACKLIST');
  static const FaceRegisterCmd_CMD RENAME_USER_NAME =
      FaceRegisterCmd_CMD._(10, _omitEnumNames ? '' : 'RENAME_USER_NAME');

  static const $core.List<FaceRegisterCmd_CMD> values = <FaceRegisterCmd_CMD>[
    START_REGISTER,
    EXIT_REGISTER,
    CONFIRM_REGISTER,
    CANCEL_REGISTER,
    RE_REGISTER_IMAGE,
    RE_REGISTER_USER,
    DELETE_USER,
    DELETE_STRANGER,
    MOVE_TO_WHITELIST,
    MOVE_TO_BLACKLIST,
    RENAME_USER_NAME,
  ];

  static final $core.List<FaceRegisterCmd_CMD?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 10);
  static FaceRegisterCmd_CMD? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const FaceRegisterCmd_CMD._(super.value, super.name);
}

class TTSState_Status extends $pb.ProtobufEnum {
  static const TTSState_Status IDLE =
      TTSState_Status._(0, _omitEnumNames ? '' : 'IDLE');
  static const TTSState_Status RUNNING =
      TTSState_Status._(1, _omitEnumNames ? '' : 'RUNNING');

  static const $core.List<TTSState_Status> values = <TTSState_Status>[
    IDLE,
    RUNNING,
  ];

  static final $core.List<TTSState_Status?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static TTSState_Status? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TTSState_Status._(super.value, super.name);
}

class OtaType_OTA_TYPE extends $pb.ProtobufEnum {
  static const OtaType_OTA_TYPE OTA_MANUAL =
      OtaType_OTA_TYPE._(0, _omitEnumNames ? '' : 'OTA_MANUAL');
  static const OtaType_OTA_TYPE OTA_AUTO =
      OtaType_OTA_TYPE._(1, _omitEnumNames ? '' : 'OTA_AUTO');

  static const $core.List<OtaType_OTA_TYPE> values = <OtaType_OTA_TYPE>[
    OTA_MANUAL,
    OTA_AUTO,
  ];

  static final $core.List<OtaType_OTA_TYPE?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static OtaType_OTA_TYPE? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const OtaType_OTA_TYPE._(super.value, super.name);
}

class CustomAudio_OPType extends $pb.ProtobufEnum {
  static const CustomAudio_OPType NONE =
      CustomAudio_OPType._(0, _omitEnumNames ? '' : 'NONE');
  static const CustomAudio_OPType ADD =
      CustomAudio_OPType._(1, _omitEnumNames ? '' : 'ADD');
  static const CustomAudio_OPType DEL =
      CustomAudio_OPType._(2, _omitEnumNames ? '' : 'DEL');
  static const CustomAudio_OPType MOD =
      CustomAudio_OPType._(3, _omitEnumNames ? '' : 'MOD');

  static const $core.List<CustomAudio_OPType> values = <CustomAudio_OPType>[
    NONE,
    ADD,
    DEL,
    MOD,
  ];

  static final $core.List<CustomAudio_OPType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static CustomAudio_OPType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CustomAudio_OPType._(super.value, super.name);
}

class UpdateState_OTA_STATE extends $pb.ProtobufEnum {
  static const UpdateState_OTA_STATE OTA_IDLE =
      UpdateState_OTA_STATE._(0, _omitEnumNames ? '' : 'OTA_IDLE');
  static const UpdateState_OTA_STATE OTA_PREPARE =
      UpdateState_OTA_STATE._(1, _omitEnumNames ? '' : 'OTA_PREPARE');
  static const UpdateState_OTA_STATE OTA_DOWNLOAD_START =
      UpdateState_OTA_STATE._(2, _omitEnumNames ? '' : 'OTA_DOWNLOAD_START');
  static const UpdateState_OTA_STATE OTA_DOWNLOAD_SUCCESS =
      UpdateState_OTA_STATE._(3, _omitEnumNames ? '' : 'OTA_DOWNLOAD_SUCCESS');
  static const UpdateState_OTA_STATE OTA_UPDATING =
      UpdateState_OTA_STATE._(4, _omitEnumNames ? '' : 'OTA_UPDATING');
  static const UpdateState_OTA_STATE OTA_SUCCESS =
      UpdateState_OTA_STATE._(5, _omitEnumNames ? '' : 'OTA_SUCCESS');
  static const UpdateState_OTA_STATE OTA_FAIL =
      UpdateState_OTA_STATE._(6, _omitEnumNames ? '' : 'OTA_FAIL');

  static const $core.List<UpdateState_OTA_STATE> values =
      <UpdateState_OTA_STATE>[
    OTA_IDLE,
    OTA_PREPARE,
    OTA_DOWNLOAD_START,
    OTA_DOWNLOAD_SUCCESS,
    OTA_UPDATING,
    OTA_SUCCESS,
    OTA_FAIL,
  ];

  static final $core.List<UpdateState_OTA_STATE?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static UpdateState_OTA_STATE? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const UpdateState_OTA_STATE._(super.value, super.name);
}

class ScratchRunRequest_ScratchRunScheudleType extends $pb.ProtobufEnum {
  static const ScratchRunRequest_ScratchRunScheudleType ONCE =
      ScratchRunRequest_ScratchRunScheudleType._(
          0, _omitEnumNames ? '' : 'ONCE');
  static const ScratchRunRequest_ScratchRunScheudleType REPEAT_EVERY_DAY =
      ScratchRunRequest_ScratchRunScheudleType._(
          1, _omitEnumNames ? '' : 'REPEAT_EVERY_DAY');
  static const ScratchRunRequest_ScratchRunScheudleType NOW =
      ScratchRunRequest_ScratchRunScheudleType._(
          2, _omitEnumNames ? '' : 'NOW');

  static const $core.List<ScratchRunRequest_ScratchRunScheudleType> values =
      <ScratchRunRequest_ScratchRunScheudleType>[
    ONCE,
    REPEAT_EVERY_DAY,
    NOW,
  ];

  static final $core.List<ScratchRunRequest_ScratchRunScheudleType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ScratchRunRequest_ScratchRunScheudleType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ScratchRunRequest_ScratchRunScheudleType._(super.value, super.name);
}

class ScratchRuningStatus_ScratchRunStatus extends $pb.ProtobufEnum {
  static const ScratchRuningStatus_ScratchRunStatus IDLE =
      ScratchRuningStatus_ScratchRunStatus._(0, _omitEnumNames ? '' : 'IDLE');
  static const ScratchRuningStatus_ScratchRunStatus RUNNING =
      ScratchRuningStatus_ScratchRunStatus._(
          1, _omitEnumNames ? '' : 'RUNNING');
  static const ScratchRuningStatus_ScratchRunStatus ERROR =
      ScratchRuningStatus_ScratchRunStatus._(3, _omitEnumNames ? '' : 'ERROR');

  static const $core.List<ScratchRuningStatus_ScratchRunStatus> values =
      <ScratchRuningStatus_ScratchRunStatus>[
    IDLE,
    RUNNING,
    ERROR,
  ];

  static final $core.List<ScratchRuningStatus_ScratchRunStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static ScratchRuningStatus_ScratchRunStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ScratchRuningStatus_ScratchRunStatus._(super.value, super.name);
}

class CalibrationState_State extends $pb.ProtobufEnum {
  static const CalibrationState_State CALIBRATING =
      CalibrationState_State._(0, _omitEnumNames ? '' : 'CALIBRATING');
  static const CalibrationState_State SUCCESS =
      CalibrationState_State._(1, _omitEnumNames ? '' : 'SUCCESS');
  static const CalibrationState_State FAILED =
      CalibrationState_State._(2, _omitEnumNames ? '' : 'FAILED');

  static const $core.List<CalibrationState_State> values =
      <CalibrationState_State>[
    CALIBRATING,
    SUCCESS,
    FAILED,
  ];

  static final $core.List<CalibrationState_State?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static CalibrationState_State? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CalibrationState_State._(super.value, super.name);
}

class MocapCmd_MOCAP_CMD extends $pb.ProtobufEnum {
  static const MocapCmd_MOCAP_CMD NONE =
      MocapCmd_MOCAP_CMD._(0, _omitEnumNames ? '' : 'NONE');
  static const MocapCmd_MOCAP_CMD START =
      MocapCmd_MOCAP_CMD._(1, _omitEnumNames ? '' : 'START');
  static const MocapCmd_MOCAP_CMD STOP =
      MocapCmd_MOCAP_CMD._(2, _omitEnumNames ? '' : 'STOP');

  static const $core.List<MocapCmd_MOCAP_CMD> values = <MocapCmd_MOCAP_CMD>[
    NONE,
    START,
    STOP,
  ];

  static final $core.List<MocapCmd_MOCAP_CMD?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static MocapCmd_MOCAP_CMD? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MocapCmd_MOCAP_CMD._(super.value, super.name);
}

class MocapState_MOCAP_STATE extends $pb.ProtobufEnum {
  static const MocapState_MOCAP_STATE IDLE =
      MocapState_MOCAP_STATE._(0, _omitEnumNames ? '' : 'IDLE');
  static const MocapState_MOCAP_STATE RUNNING =
      MocapState_MOCAP_STATE._(1, _omitEnumNames ? '' : 'RUNNING');
  static const MocapState_MOCAP_STATE SUCCEED =
      MocapState_MOCAP_STATE._(2, _omitEnumNames ? '' : 'SUCCEED');
  static const MocapState_MOCAP_STATE FAILED =
      MocapState_MOCAP_STATE._(3, _omitEnumNames ? '' : 'FAILED');

  static const $core.List<MocapState_MOCAP_STATE> values =
      <MocapState_MOCAP_STATE>[
    IDLE,
    RUNNING,
    SUCCEED,
    FAILED,
  ];

  static final $core.List<MocapState_MOCAP_STATE?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static MocapState_MOCAP_STATE? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MocapState_MOCAP_STATE._(super.value, super.name);
}

class PlayLocationEntity_Type extends $pb.ProtobufEnum {
  static const PlayLocationEntity_Type BeforeTTS =
      PlayLocationEntity_Type._(0, _omitEnumNames ? '' : 'BeforeTTS');
  static const PlayLocationEntity_Type AfterTTS =
      PlayLocationEntity_Type._(1, _omitEnumNames ? '' : 'AfterTTS');

  static const $core.List<PlayLocationEntity_Type> values =
      <PlayLocationEntity_Type>[
    BeforeTTS,
    AfterTTS,
  ];

  static final $core.List<PlayLocationEntity_Type?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static PlayLocationEntity_Type? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PlayLocationEntity_Type._(super.value, super.name);
}

class VipClientEditRequest_EditType extends $pb.ProtobufEnum {
  static const VipClientEditRequest_EditType NONE =
      VipClientEditRequest_EditType._(0, _omitEnumNames ? '' : 'NONE');
  static const VipClientEditRequest_EditType MODIFY_NAME =
      VipClientEditRequest_EditType._(1, _omitEnumNames ? '' : 'MODIFY_NAME');
  static const VipClientEditRequest_EditType MODIFY_RECEPTION_TEXT =
      VipClientEditRequest_EditType._(
          2, _omitEnumNames ? '' : 'MODIFY_RECEPTION_TEXT');
  static const VipClientEditRequest_EditType MODIFY_RECEPTION_TIMES =
      VipClientEditRequest_EditType._(
          3, _omitEnumNames ? '' : 'MODIFY_RECEPTION_TIMES');
  static const VipClientEditRequest_EditType ADD_PICTURE =
      VipClientEditRequest_EditType._(4, _omitEnumNames ? '' : 'ADD_PICTURE');
  static const VipClientEditRequest_EditType DELETE_PICTURE =
      VipClientEditRequest_EditType._(
          5, _omitEnumNames ? '' : 'DELETE_PICTURE');
  static const VipClientEditRequest_EditType DELETE_CLIENT =
      VipClientEditRequest_EditType._(6, _omitEnumNames ? '' : 'DELETE_CLIENT');

  static const $core.List<VipClientEditRequest_EditType> values =
      <VipClientEditRequest_EditType>[
    NONE,
    MODIFY_NAME,
    MODIFY_RECEPTION_TEXT,
    MODIFY_RECEPTION_TIMES,
    ADD_PICTURE,
    DELETE_PICTURE,
    DELETE_CLIENT,
  ];

  static final $core.List<VipClientEditRequest_EditType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static VipClientEditRequest_EditType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const VipClientEditRequest_EditType._(super.value, super.name);
}

class TtsActionEntity_Action extends $pb.ProtobufEnum {
  static const TtsActionEntity_Action PLAY =
      TtsActionEntity_Action._(0, _omitEnumNames ? '' : 'PLAY');
  static const TtsActionEntity_Action STOP =
      TtsActionEntity_Action._(1, _omitEnumNames ? '' : 'STOP');

  static const $core.List<TtsActionEntity_Action> values =
      <TtsActionEntity_Action>[
    PLAY,
    STOP,
  ];

  static final $core.List<TtsActionEntity_Action?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static TtsActionEntity_Action? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TtsActionEntity_Action._(super.value, super.name);
}

class CtrlTtsResponse_State extends $pb.ProtobufEnum {
  static const CtrlTtsResponse_State NONE =
      CtrlTtsResponse_State._(0, _omitEnumNames ? '' : 'NONE');
  static const CtrlTtsResponse_State RUNNING =
      CtrlTtsResponse_State._(1, _omitEnumNames ? '' : 'RUNNING');
  static const CtrlTtsResponse_State COMPLETE =
      CtrlTtsResponse_State._(2, _omitEnumNames ? '' : 'COMPLETE');

  static const $core.List<CtrlTtsResponse_State> values =
      <CtrlTtsResponse_State>[
    NONE,
    RUNNING,
    COMPLETE,
  ];

  static final $core.List<CtrlTtsResponse_State?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static CtrlTtsResponse_State? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CtrlTtsResponse_State._(super.value, super.name);
}

class TrajGenRequest_CMD extends $pb.ProtobufEnum {
  static const TrajGenRequest_CMD DEFAULT =
      TrajGenRequest_CMD._(0, _omitEnumNames ? '' : 'DEFAULT');
  static const TrajGenRequest_CMD START =
      TrajGenRequest_CMD._(1, _omitEnumNames ? '' : 'START');

  static const $core.List<TrajGenRequest_CMD> values = <TrajGenRequest_CMD>[
    DEFAULT,
    START,
  ];

  static final $core.List<TrajGenRequest_CMD?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static TrajGenRequest_CMD? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TrajGenRequest_CMD._(super.value, super.name);
}

class TrajGenCmdRequest_CMD extends $pb.ProtobufEnum {
  static const TrajGenCmdRequest_CMD DEFAULT =
      TrajGenCmdRequest_CMD._(0, _omitEnumNames ? '' : 'DEFAULT');
  static const TrajGenCmdRequest_CMD INIT_POSE_CHECK =
      TrajGenCmdRequest_CMD._(1, _omitEnumNames ? '' : 'INIT_POSE_CHECK');
  static const TrajGenCmdRequest_CMD STOP =
      TrajGenCmdRequest_CMD._(2, _omitEnumNames ? '' : 'STOP');
  static const TrajGenCmdRequest_CMD SAVE =
      TrajGenCmdRequest_CMD._(3, _omitEnumNames ? '' : 'SAVE');

  static const $core.List<TrajGenCmdRequest_CMD> values =
      <TrajGenCmdRequest_CMD>[
    DEFAULT,
    INIT_POSE_CHECK,
    STOP,
    SAVE,
  ];

  static final $core.List<TrajGenCmdRequest_CMD?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static TrajGenCmdRequest_CMD? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TrajGenCmdRequest_CMD._(super.value, super.name);
}

class TrajOptRequest_SAVE_MODE extends $pb.ProtobufEnum {
  static const TrajOptRequest_SAVE_MODE SAVE_REPLACE =
      TrajOptRequest_SAVE_MODE._(0, _omitEnumNames ? '' : 'SAVE_REPLACE');
  static const TrajOptRequest_SAVE_MODE SAVE_AS =
      TrajOptRequest_SAVE_MODE._(1, _omitEnumNames ? '' : 'SAVE_AS');

  static const $core.List<TrajOptRequest_SAVE_MODE> values =
      <TrajOptRequest_SAVE_MODE>[
    SAVE_REPLACE,
    SAVE_AS,
  ];

  static final $core.List<TrajOptRequest_SAVE_MODE?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static TrajOptRequest_SAVE_MODE? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TrajOptRequest_SAVE_MODE._(super.value, super.name);
}

class TrajPlayRequest_CMD extends $pb.ProtobufEnum {
  static const TrajPlayRequest_CMD DEFAULT =
      TrajPlayRequest_CMD._(0, _omitEnumNames ? '' : 'DEFAULT');
  static const TrajPlayRequest_CMD PLAY =
      TrajPlayRequest_CMD._(1, _omitEnumNames ? '' : 'PLAY');

  static const $core.List<TrajPlayRequest_CMD> values = <TrajPlayRequest_CMD>[
    DEFAULT,
    PLAY,
  ];

  static final $core.List<TrajPlayRequest_CMD?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static TrajPlayRequest_CMD? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TrajPlayRequest_CMD._(super.value, super.name);
}

class TrajPlayCmdRequest_CMD extends $pb.ProtobufEnum {
  static const TrajPlayCmdRequest_CMD DEFAULT =
      TrajPlayCmdRequest_CMD._(0, _omitEnumNames ? '' : 'DEFAULT');
  static const TrajPlayCmdRequest_CMD PAUSE =
      TrajPlayCmdRequest_CMD._(1, _omitEnumNames ? '' : 'PAUSE');
  static const TrajPlayCmdRequest_CMD RESUME =
      TrajPlayCmdRequest_CMD._(2, _omitEnumNames ? '' : 'RESUME');
  static const TrajPlayCmdRequest_CMD RESET =
      TrajPlayCmdRequest_CMD._(3, _omitEnumNames ? '' : 'RESET');

  static const $core.List<TrajPlayCmdRequest_CMD> values =
      <TrajPlayCmdRequest_CMD>[
    DEFAULT,
    PAUSE,
    RESUME,
    RESET,
  ];

  static final $core.List<TrajPlayCmdRequest_CMD?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static TrajPlayCmdRequest_CMD? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TrajPlayCmdRequest_CMD._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');

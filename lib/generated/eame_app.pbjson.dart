// This is a generated file - do not edit.
//
// Generated from eame_app.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use versionInfoDescriptor instead')
const VersionInfo$json = {
  '1': 'VersionInfo',
  '2': [
    {'1': 'NONE', '2': 0},
    {'1': 'NUMBER', '2': 10},
  ],
};

/// Descriptor for `VersionInfo`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List versionInfoDescriptor =
    $convert.base64Decode('CgtWZXJzaW9uSW5mbxIICgROT05FEAASCgoGTlVNQkVSEAo=');

@$core.Deprecated('Use hEAD_SPEED_GEARDescriptor instead')
const HEAD_SPEED_GEAR$json = {
  '1': 'HEAD_SPEED_GEAR',
  '2': [
    {'1': 'LOW', '2': 0},
    {'1': 'MEDIUM', '2': 1},
    {'1': 'HIGHT', '2': 2},
  ],
};

/// Descriptor for `HEAD_SPEED_GEAR`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List hEAD_SPEED_GEARDescriptor = $convert.base64Decode(
    'Cg9IRUFEX1NQRUVEX0dFQVISBwoDTE9XEAASCgoGTUVESVVNEAESCQoFSElHSFQQAg==');

@$core.Deprecated('Use localizationDescriptor instead')
const Localization$json = {
  '1': 'Localization',
  '2': [
    {'1': 'UNKNOWN', '2': 0},
    {'1': 'ZH_CN', '2': 1},
    {'1': 'EN_US', '2': 2},
  ],
};

/// Descriptor for `Localization`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List localizationDescriptor = $convert.base64Decode(
    'CgxMb2NhbGl6YXRpb24SCwoHVU5LTk9XThAAEgkKBVpIX0NOEAESCQoFRU5fVVMQAg==');

@$core.Deprecated('Use actionTypeDescriptor instead')
const ActionType$json = {
  '1': 'ActionType',
  '2': [
    {'1': 'GAIT', '2': 0},
    {'1': 'ORDER', '2': 1},
    {'1': 'MODE', '2': 2},
    {'1': 'GAIT_UNWALKABLE', '2': 3},
  ],
};

/// Descriptor for `ActionType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List actionTypeDescriptor = $convert.base64Decode(
    'CgpBY3Rpb25UeXBlEggKBEdBSVQQABIJCgVPUkRFUhABEggKBE1PREUQAhITCg9HQUlUX1VOV0'
    'FMS0FCTEUQAw==');

@$core.Deprecated('Use specificGaitTypeDescriptor instead')
const SpecificGaitType$json = {
  '1': 'SpecificGaitType',
  '2': [
    {'1': 'GAIT_NONE', '2': 0},
    {'1': 'GAIT_RECOVERY_STAND', '2': 1},
    {'1': 'GAIT_BALANCE_STAND', '2': 46},
    {'1': 'GAIT_DRAG_TEACH', '2': 47},
    {'1': 'GAIT_HUMAN_LIKE_WALK', '2': 78},
    {'1': 'GAIT_HUMAN_LIKE_RUN', '2': 79},
    {'1': 'GAIT_LOWLEVEL_CONTROL', '2': 200},
  ],
};

/// Descriptor for `SpecificGaitType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List specificGaitTypeDescriptor = $convert.base64Decode(
    'ChBTcGVjaWZpY0dhaXRUeXBlEg0KCUdBSVRfTk9ORRAAEhcKE0dBSVRfUkVDT1ZFUllfU1RBTk'
    'QQARIWChJHQUlUX0JBTEFOQ0VfU1RBTkQQLhITCg9HQUlUX0RSQUdfVEVBQ0gQLxIYChRHQUlU'
    'X0hVTUFOX0xJS0VfV0FMSxBOEhcKE0dBSVRfSFVNQU5fTElLRV9SVU4QTxIaChVHQUlUX0xPV0'
    'xFVkVMX0NPTlRST0wQyAE=');

@$core.Deprecated('Use specificOrderTypeDescriptor instead')
const SpecificOrderType$json = {
  '1': 'SpecificOrderType',
  '2': [
    {'1': 'ORDER_NONE', '2': 0},
    {'1': 'START_ARM_SINGLE_JOINT_CTRL', '2': 2},
    {'1': 'RECOVERY_STAND', '2': 103},
    {'1': 'HUMANOID_STORE_HAIRDRIER_HOLD', '2': 320},
    {'1': 'HUMANOID_STORE_HAIRDRIER_DEMONSTRATE', '2': 321},
    {'1': 'HUMANOID_STORE_HAIRDRIER_INTERRUPT', '2': 322},
    {'1': 'ORDER_CELEBRATE', '2': 201},
    {'1': 'ORDER_SHAKE_HAND_REACHOUT', '2': 217},
    {'1': 'ORDER_SHAKE_WITH_DRAW', '2': 218},
    {'1': 'ORDER_NOD', '2': 219},
    {'1': 'ORDER_SHAKE', '2': 220},
    {'1': 'ORDER_CIRCLE_HEAD', '2': 221},
    {'1': 'ORDER_GTEETING', '2': 301},
    {'1': 'ORDER_POINT_GROUND', '2': 302},
    {'1': 'ORDER_POINT_GROUND_WITH_DRAW', '2': 303},
    {'1': 'ORDER_SPREAD_HAND', '2': 304},
    {'1': 'ORDER_SPREAD_HAND_WITH_DRAW', '2': 305},
    {'1': 'ORDER_TURN_AWAY', '2': 306},
    {'1': 'ORDER_TURN_BACK', '2': 307},
  ],
};

/// Descriptor for `SpecificOrderType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List specificOrderTypeDescriptor = $convert.base64Decode(
    'ChFTcGVjaWZpY09yZGVyVHlwZRIOCgpPUkRFUl9OT05FEAASHwobU1RBUlRfQVJNX1NJTkdMRV'
    '9KT0lOVF9DVFJMEAISEgoOUkVDT1ZFUllfU1RBTkQQZxIiCh1IVU1BTk9JRF9TVE9SRV9IQUlS'
    'RFJJRVJfSE9MRBDAAhIpCiRIVU1BTk9JRF9TVE9SRV9IQUlSRFJJRVJfREVNT05TVFJBVEUQwQ'
    'ISJwoiSFVNQU5PSURfU1RPUkVfSEFJUkRSSUVSX0lOVEVSUlVQVBDCAhIUCg9PUkRFUl9DRUxF'
    'QlJBVEUQyQESHgoZT1JERVJfU0hBS0VfSEFORF9SRUFDSE9VVBDZARIaChVPUkRFUl9TSEFLRV'
    '9XSVRIX0RSQVcQ2gESDgoJT1JERVJfTk9EENsBEhAKC09SREVSX1NIQUtFENwBEhYKEU9SREVS'
    'X0NJUkNMRV9IRUFEEN0BEhMKDk9SREVSX0dURUVUSU5HEK0CEhcKEk9SREVSX1BPSU5UX0dST1'
    'VORBCuAhIhChxPUkRFUl9QT0lOVF9HUk9VTkRfV0lUSF9EUkFXEK8CEhYKEU9SREVSX1NQUkVB'
    'RF9IQU5EELACEiAKG09SREVSX1NQUkVBRF9IQU5EX1dJVEhfRFJBVxCxAhIUCg9PUkRFUl9UVV'
    'JOX0FXQVkQsgISFAoPT1JERVJfVFVSTl9CQUNLELMC');

@$core.Deprecated('Use bridgeSwitchTypeDescriptor instead')
const BridgeSwitchType$json = {
  '1': 'BridgeSwitchType',
  '2': [
    {'1': 'BridgeSwitchType_UNKNOWN', '2': 0},
    {'1': 'BridgeSwitchType_LIDAR', '2': 1},
    {'1': 'BridgeSwitchType_Binocular', '2': 2},
    {'1': 'BridgeSwitchType_HEAD_RGBD', '2': 3},
    {'1': 'BridgeSwitchType_AUDIO_STREAM', '2': 4},
    {'1': 'BridgeSwitchType_SPEECH_STATE', '2': 5},
    {'1': 'BridgeSwitchType_MAPPING_POINT_CLOUD_MAP', '2': 6},
    {'1': 'BridgeSwitchType_ODOM', '2': 7},
  ],
};

/// Descriptor for `BridgeSwitchType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List bridgeSwitchTypeDescriptor = $convert.base64Decode(
    'ChBCcmlkZ2VTd2l0Y2hUeXBlEhwKGEJyaWRnZVN3aXRjaFR5cGVfVU5LTk9XThAAEhoKFkJyaW'
    'RnZVN3aXRjaFR5cGVfTElEQVIQARIeChpCcmlkZ2VTd2l0Y2hUeXBlX0Jpbm9jdWxhchACEh4K'
    'GkJyaWRnZVN3aXRjaFR5cGVfSEVBRF9SR0JEEAMSIQodQnJpZGdlU3dpdGNoVHlwZV9BVURJT1'
    '9TVFJFQU0QBBIhCh1CcmlkZ2VTd2l0Y2hUeXBlX1NQRUVDSF9TVEFURRAFEiwKKEJyaWRnZVN3'
    'aXRjaFR5cGVfTUFQUElOR19QT0lOVF9DTE9VRF9NQVAQBhIZChVCcmlkZ2VTd2l0Y2hUeXBlX0'
    '9ET00QBw==');

@$core.Deprecated('Use slamModeDescriptor instead')
const SlamMode$json = {
  '1': 'SlamMode',
  '2': [
    {'1': 'SLAM_IDLE', '2': 0},
    {'1': 'SLAM_MAPPING', '2': 1},
    {'1': 'SLAM_LASER_ODOMETRY', '2': 2},
    {'1': 'SLAM_LOCALIZATION', '2': 3},
    {'1': 'SLAM_MAP_EXPANDING', '2': 4},
  ],
};

/// Descriptor for `SlamMode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List slamModeDescriptor = $convert.base64Decode(
    'CghTbGFtTW9kZRINCglTTEFNX0lETEUQABIQCgxTTEFNX01BUFBJTkcQARIXChNTTEFNX0xBU0'
    'VSX09ET01FVFJZEAISFQoRU0xBTV9MT0NBTElaQVRJT04QAxIWChJTTEFNX01BUF9FWFBBTkRJ'
    'TkcQBA==');

@$core.Deprecated('Use navModeDescriptor instead')
const NavMode$json = {
  '1': 'NavMode',
  '2': [
    {'1': 'NAV_IDLE', '2': 0},
    {'1': 'NAV_GRID_MAP', '2': 1},
  ],
};

/// Descriptor for `NavMode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List navModeDescriptor = $convert
    .base64Decode('CgdOYXZNb2RlEgwKCE5BVl9JRExFEAASEAoMTkFWX0dSSURfTUFQEAE=');

@$core.Deprecated('Use taskCmdDescriptor instead')
const TaskCmd$json = {
  '1': 'TaskCmd',
  '2': [
    {'1': 'DEFAULT', '2': 0},
    {'1': 'PAUSE', '2': 1},
    {'1': 'RESUME', '2': 2},
    {'1': 'CANCEL', '2': 3},
  ],
};

/// Descriptor for `TaskCmd`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List taskCmdDescriptor = $convert.base64Decode(
    'CgdUYXNrQ21kEgsKB0RFRkFVTFQQABIJCgVQQVVTRRABEgoKBlJFU1VNRRACEgoKBkNBTkNFTB'
    'AD');

@$core.Deprecated('Use tRAJ_DISPLAY_MODEDescriptor instead')
const TRAJ_DISPLAY_MODE$json = {
  '1': 'TRAJ_DISPLAY_MODE',
  '2': [
    {'1': 'DISPLAY_MODE_UNKNOWN', '2': 0},
    {'1': 'REMOTE', '2': 1},
    {'1': 'GUIDE', '2': 8},
  ],
};

/// Descriptor for `TRAJ_DISPLAY_MODE`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List tRAJ_DISPLAY_MODEDescriptor = $convert.base64Decode(
    'ChFUUkFKX0RJU1BMQVlfTU9ERRIYChRESVNQTEFZX01PREVfVU5LTk9XThAAEgoKBlJFTU9URR'
    'ABEgkKBUdVSURFEAg=');

@$core.Deprecated('Use ttsCommandDescriptor instead')
const TtsCommand$json = {
  '1': 'TtsCommand',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'id', '3': 2, '4': 1, '5': 9, '10': 'id'},
    {'1': 'content', '3': 3, '4': 1, '5': 9, '10': 'content'},
    {
      '1': 'priority',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.TtsCommand.TtsPriority',
      '10': 'priority'
    },
    {
      '1': 'mode',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.TtsCommand.TtsMode',
      '10': 'mode'
    },
  ],
  '4': [TtsCommand_TtsPriority$json, TtsCommand_TtsMode$json],
};

@$core.Deprecated('Use ttsCommandDescriptor instead')
const TtsCommand_TtsPriority$json = {
  '1': 'TtsPriority',
  '2': [
    {'1': 'HIGH', '2': 0},
    {'1': 'MID', '2': 1},
    {'1': 'LOW', '2': 2},
  ],
};

@$core.Deprecated('Use ttsCommandDescriptor instead')
const TtsCommand_TtsMode$json = {
  '1': 'TtsMode',
  '2': [
    {'1': 'CLEARTOP', '2': 0},
    {'1': 'ADD', '2': 1},
    {'1': 'CLEARBUFFER', '2': 2},
  ],
};

/// Descriptor for `TtsCommand`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List ttsCommandDescriptor = $convert.base64Decode(
    'CgpUdHNDb21tYW5kEhsKCXNlbmRlcl9pcBgBIAEoCVIIc2VuZGVySXASDgoCaWQYAiABKAlSAm'
    'lkEhgKB2NvbnRlbnQYAyABKAlSB2NvbnRlbnQSPwoIcHJpb3JpdHkYBCABKA4yIy5lYW1lX3pz'
    'X2FwcC5UdHNDb21tYW5kLlR0c1ByaW9yaXR5Ughwcmlvcml0eRIzCgRtb2RlGAUgASgOMh8uZW'
    'FtZV96c19hcHAuVHRzQ29tbWFuZC5UdHNNb2RlUgRtb2RlIikKC1R0c1ByaW9yaXR5EggKBEhJ'
    'R0gQABIHCgNNSUQQARIHCgNMT1cQAiIxCgdUdHNNb2RlEgwKCENMRUFSVE9QEAASBwoDQUREEA'
    'ESDwoLQ0xFQVJCVUZGRVIQAg==');

@$core.Deprecated('Use mediaInfoDescriptor instead')
const MediaInfo$json = {
  '1': 'MediaInfo',
  '2': [
    {
      '1': 'action',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.MediaInfo.MediaAction',
      '10': 'action'
    },
    {
      '1': 'state',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.MediaInfo.MediaState',
      '10': 'state'
    },
  ],
  '4': [MediaInfo_MediaAction$json, MediaInfo_MediaState$json],
};

@$core.Deprecated('Use mediaInfoDescriptor instead')
const MediaInfo_MediaAction$json = {
  '1': 'MediaAction',
  '2': [
    {'1': 'TakePhoto', '2': 0},
    {'1': 'TakeVideo', '2': 1},
  ],
};

@$core.Deprecated('Use mediaInfoDescriptor instead')
const MediaInfo_MediaState$json = {
  '1': 'MediaState',
  '2': [
    {'1': 'NONE', '2': 0},
    {'1': 'START', '2': 1},
    {'1': 'ONGOING', '2': 2},
    {'1': 'SUCCESS', '2': 3},
    {'1': 'FAIL', '2': 4},
  ],
};

/// Descriptor for `MediaInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mediaInfoDescriptor = $convert.base64Decode(
    'CglNZWRpYUluZm8SOgoGYWN0aW9uGAEgASgOMiIuZWFtZV96c19hcHAuTWVkaWFJbmZvLk1lZG'
    'lhQWN0aW9uUgZhY3Rpb24SNwoFc3RhdGUYAiABKA4yIS5lYW1lX3pzX2FwcC5NZWRpYUluZm8u'
    'TWVkaWFTdGF0ZVIFc3RhdGUiKwoLTWVkaWFBY3Rpb24SDQoJVGFrZVBob3RvEAASDQoJVGFrZV'
    'ZpZGVvEAEiRQoKTWVkaWFTdGF0ZRIICgROT05FEAASCQoFU1RBUlQQARILCgdPTkdPSU5HEAIS'
    'CwoHU1VDQ0VTUxADEggKBEZBSUwQBA==');

@$core.Deprecated('Use voiceConfigInfoDescriptor instead')
const VoiceConfigInfo$json = {
  '1': 'VoiceConfigInfo',
  '2': [
    {'1': 'data', '3': 1, '4': 1, '5': 9, '10': 'data'},
    {'1': 'model_data', '3': 2, '4': 1, '5': 9, '10': 'modelData'},
    {
      '1': 'result',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
  ],
};

/// Descriptor for `VoiceConfigInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List voiceConfigInfoDescriptor = $convert.base64Decode(
    'Cg9Wb2ljZUNvbmZpZ0luZm8SEgoEZGF0YRgBIAEoCVIEZGF0YRIdCgptb2RlbF9kYXRhGAIgAS'
    'gJUgltb2RlbERhdGESKwoGcmVzdWx0GAMgASgLMhMuZWFtZV96c19hcHAuUmVzdWx0UgZyZXN1'
    'bHQ=');

@$core.Deprecated('Use setVoiceConfig_RequestDescriptor instead')
const SetVoiceConfig_Request$json = {
  '1': 'SetVoiceConfig_Request',
  '2': [
    {'1': 'data', '3': 1, '4': 1, '5': 9, '10': 'data'},
    {'1': 'model_data', '3': 2, '4': 1, '5': 9, '10': 'modelData'},
  ],
};

/// Descriptor for `SetVoiceConfig_Request`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setVoiceConfig_RequestDescriptor =
    $convert.base64Decode(
        'ChZTZXRWb2ljZUNvbmZpZ19SZXF1ZXN0EhIKBGRhdGEYASABKAlSBGRhdGESHQoKbW9kZWxfZG'
        'F0YRgCIAEoCVIJbW9kZWxEYXRh');

@$core.Deprecated('Use checkoutMode_requestDescriptor instead')
const CheckoutMode_request$json = {
  '1': 'CheckoutMode_request',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'mode', '3': 2, '4': 1, '5': 5, '10': 'mode'},
  ],
  '4': [CheckoutMode_request_Mode$json],
};

@$core.Deprecated('Use checkoutMode_requestDescriptor instead')
const CheckoutMode_request_Mode$json = {
  '1': 'Mode',
  '2': [
    {'1': 'DEFAULT', '2': 0},
    {'1': 'REMOTE', '2': 1},
    {'1': 'TRACK', '2': 2},
    {'1': 'CRUISE', '2': 3},
    {'1': 'SMART_WITHOUT_MAP', '2': 4},
    {'1': 'SMART_WITH_MAP', '2': 5},
    {'1': 'SCRATCH', '2': 6},
    {'1': 'BUSINESS_STORE', '2': 7},
    {'1': 'GUIDE', '2': 8},
  ],
};

/// Descriptor for `CheckoutMode_request`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List checkoutMode_requestDescriptor = $convert.base64Decode(
    'ChRDaGVja291dE1vZGVfcmVxdWVzdBIbCglzZW5kZXJfaXAYASABKAlSCHNlbmRlcklwEhIKBG'
    '1vZGUYAiABKAVSBG1vZGUijQEKBE1vZGUSCwoHREVGQVVMVBAAEgoKBlJFTU9URRABEgkKBVRS'
    'QUNLEAISCgoGQ1JVSVNFEAMSFQoRU01BUlRfV0lUSE9VVF9NQVAQBBISCg5TTUFSVF9XSVRIX0'
    '1BUBAFEgsKB1NDUkFUQ0gQBhISCg5CVVNJTkVTU19TVE9SRRAHEgkKBUdVSURFEAg=');

@$core.Deprecated('Use actionDescriptor instead')
const Action$json = {
  '1': 'Action',
  '2': [
    {'1': 'duration', '3': 1, '4': 1, '5': 5, '10': 'duration'},
    {'1': 'robot_fsm', '3': 2, '4': 1, '5': 5, '10': 'robotFsm'},
    {'1': 'vel_des', '3': 3, '4': 3, '5': 2, '10': 'velDes'},
    {'1': 'rpy_des', '3': 4, '4': 3, '5': 2, '10': 'rpyDes'},
    {'1': 'body_height', '3': 5, '4': 1, '5': 2, '10': 'bodyHeight'},
    {'1': 'step_height', '3': 6, '4': 1, '5': 2, '10': 'stepHeight'},
  ],
};

/// Descriptor for `Action`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List actionDescriptor = $convert.base64Decode(
    'CgZBY3Rpb24SGgoIZHVyYXRpb24YASABKAVSCGR1cmF0aW9uEhsKCXJvYm90X2ZzbRgCIAEoBV'
    'IIcm9ib3RGc20SFwoHdmVsX2RlcxgDIAMoAlIGdmVsRGVzEhcKB3JweV9kZXMYBCADKAJSBnJw'
    'eURlcxIfCgtib2R5X2hlaWdodBgFIAEoAlIKYm9keUhlaWdodBIfCgtzdGVwX2hlaWdodBgGIA'
    'EoAlIKc3RlcEhlaWdodA==');

@$core.Deprecated('Use motionOrderSpeedRatioDescriptor instead')
const MotionOrderSpeedRatio$json = {
  '1': 'MotionOrderSpeedRatio',
  '2': [
    {'1': 'order_id', '3': 1, '4': 1, '5': 7, '10': 'orderId'},
    {'1': 'speed_ratio', '3': 2, '4': 1, '5': 2, '10': 'speedRatio'},
  ],
};

/// Descriptor for `MotionOrderSpeedRatio`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List motionOrderSpeedRatioDescriptor = $convert.base64Decode(
    'ChVNb3Rpb25PcmRlclNwZWVkUmF0aW8SGQoIb3JkZXJfaWQYASABKAdSB29yZGVySWQSHwoLc3'
    'BlZWRfcmF0aW8YAiABKAJSCnNwZWVkUmF0aW8=');

@$core.Deprecated('Use motionOrderSpeedConfigDescriptor instead')
const MotionOrderSpeedConfig$json = {
  '1': 'MotionOrderSpeedConfig',
  '2': [
    {
      '1': 'configs',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.MotionOrderSpeedRatio',
      '10': 'configs'
    },
  ],
};

/// Descriptor for `MotionOrderSpeedConfig`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List motionOrderSpeedConfigDescriptor =
    $convert.base64Decode(
        'ChZNb3Rpb25PcmRlclNwZWVkQ29uZmlnEjwKB2NvbmZpZ3MYASADKAsyIi5lYW1lX3pzX2FwcC'
        '5Nb3Rpb25PcmRlclNwZWVkUmF0aW9SB2NvbmZpZ3M=');

@$core.Deprecated('Use resultDescriptor instead')
const Result$json = {
  '1': 'Result',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 7, '10': 'code'},
    {'1': 'message', '3': 2, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `Result`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resultDescriptor = $convert.base64Decode(
    'CgZSZXN1bHQSEgoEY29kZRgBIAEoB1IEY29kZRIYCgdtZXNzYWdlGAIgASgJUgdtZXNzYWdl');

@$core.Deprecated('Use rockerDescriptor instead')
const Rocker$json = {
  '1': 'Rocker',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'left_h', '3': 2, '4': 1, '5': 1, '10': 'leftH'},
    {'1': 'left_v', '3': 3, '4': 1, '5': 1, '10': 'leftV'},
    {'1': 'right_h', '3': 4, '4': 1, '5': 1, '10': 'rightH'},
    {'1': 'right_v', '3': 5, '4': 1, '5': 1, '10': 'rightV'},
  ],
};

/// Descriptor for `Rocker`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rockerDescriptor = $convert.base64Decode(
    'CgZSb2NrZXISGwoJc2VuZGVyX2lwGAEgASgJUghzZW5kZXJJcBIVCgZsZWZ0X2gYAiABKAFSBW'
    'xlZnRIEhUKBmxlZnRfdhgDIAEoAVIFbGVmdFYSFwoHcmlnaHRfaBgEIAEoAVIGcmlnaHRIEhcK'
    'B3JpZ2h0X3YYBSABKAFSBnJpZ2h0Vg==');

@$core.Deprecated('Use headCtlNewDescriptor instead')
const HeadCtlNew$json = {
  '1': 'HeadCtlNew',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'button_type', '3': 2, '4': 1, '5': 5, '10': 'buttonType'},
    {'1': 'button_state', '3': 3, '4': 1, '5': 8, '10': 'buttonState'},
  ],
  '4': [HeadCtlNew_BUTTON_TYPE$json],
};

@$core.Deprecated('Use headCtlNewDescriptor instead')
const HeadCtlNew_BUTTON_TYPE$json = {
  '1': 'BUTTON_TYPE',
  '2': [
    {'1': 'LEFT', '2': 0},
    {'1': 'RIGHT', '2': 1},
    {'1': 'RESET', '2': 2},
    {'1': 'UP', '2': 3},
    {'1': 'DOWN', '2': 4},
  ],
};

/// Descriptor for `HeadCtlNew`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List headCtlNewDescriptor = $convert.base64Decode(
    'CgpIZWFkQ3RsTmV3EhsKCXNlbmRlcl9pcBgBIAEoCVIIc2VuZGVySXASHwoLYnV0dG9uX3R5cG'
    'UYAiABKAVSCmJ1dHRvblR5cGUSIQoMYnV0dG9uX3N0YXRlGAMgASgIUgtidXR0b25TdGF0ZSI/'
    'CgtCVVRUT05fVFlQRRIICgRMRUZUEAASCQoFUklHSFQQARIJCgVSRVNFVBACEgYKAlVQEAMSCA'
    'oERE9XThAE');

@$core.Deprecated('Use armCtrlDescriptor instead')
const ArmCtrl$json = {
  '1': 'ArmCtrl',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'arm_type', '3': 2, '4': 1, '5': 5, '10': 'armType'},
    {'1': 'jnt_index', '3': 3, '4': 1, '5': 5, '10': 'jntIndex'},
    {'1': 'button_type', '3': 4, '4': 1, '5': 5, '10': 'buttonType'},
    {'1': 'button_state', '3': 5, '4': 1, '5': 8, '10': 'buttonState'},
    {'1': 'speed_level', '3': 6, '4': 1, '5': 5, '10': 'speedLevel'},
  ],
  '4': [
    ArmCtrl_BUTTON_TYPE$json,
    ArmCtrl_ARM_TYPE$json,
    ArmCtrl_JOINT_INDEX$json,
    ArmCtrl_SPEED_LEVEL$json
  ],
};

@$core.Deprecated('Use armCtrlDescriptor instead')
const ArmCtrl_BUTTON_TYPE$json = {
  '1': 'BUTTON_TYPE',
  '2': [
    {'1': 'INCREASE', '2': 0},
    {'1': 'DECREASE', '2': 1},
    {'1': 'RESET', '2': 2},
  ],
};

@$core.Deprecated('Use armCtrlDescriptor instead')
const ArmCtrl_ARM_TYPE$json = {
  '1': 'ARM_TYPE',
  '2': [
    {'1': 'ARM_L', '2': 0},
    {'1': 'ARM_R', '2': 1},
  ],
};

@$core.Deprecated('Use armCtrlDescriptor instead')
const ArmCtrl_JOINT_INDEX$json = {
  '1': 'JOINT_INDEX',
  '2': [
    {'1': 'JOINT_1', '2': 0},
    {'1': 'JOINT_2', '2': 1},
    {'1': 'JOINT_3', '2': 2},
    {'1': 'JOINT_4', '2': 3},
    {'1': 'JOINT_5', '2': 4},
    {'1': 'JOINT_6', '2': 5},
    {'1': 'JOINT_7', '2': 6},
    {'1': 'JOINT_8', '2': 7},
    {'1': 'JOINT_9', '2': 8},
    {'1': 'JOINT_10', '2': 9},
  ],
};

@$core.Deprecated('Use armCtrlDescriptor instead')
const ArmCtrl_SPEED_LEVEL$json = {
  '1': 'SPEED_LEVEL',
  '2': [
    {'1': 'SLOW', '2': 0},
    {'1': 'MEDIUM', '2': 1},
    {'1': 'FAST', '2': 2},
  ],
};

/// Descriptor for `ArmCtrl`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List armCtrlDescriptor = $convert.base64Decode(
    'CgdBcm1DdHJsEhsKCXNlbmRlcl9pcBgBIAEoCVIIc2VuZGVySXASGQoIYXJtX3R5cGUYAiABKA'
    'VSB2FybVR5cGUSGwoJam50X2luZGV4GAMgASgFUghqbnRJbmRleBIfCgtidXR0b25fdHlwZRgE'
    'IAEoBVIKYnV0dG9uVHlwZRIhCgxidXR0b25fc3RhdGUYBSABKAhSC2J1dHRvblN0YXRlEh8KC3'
    'NwZWVkX2xldmVsGAYgASgFUgpzcGVlZExldmVsIjQKC0JVVFRPTl9UWVBFEgwKCElOQ1JFQVNF'
    'EAASDAoIREVDUkVBU0UQARIJCgVSRVNFVBACIiAKCEFSTV9UWVBFEgkKBUFSTV9MEAASCQoFQV'
    'JNX1IQASKQAQoLSk9JTlRfSU5ERVgSCwoHSk9JTlRfMRAAEgsKB0pPSU5UXzIQARILCgdKT0lO'
    'VF8zEAISCwoHSk9JTlRfNBADEgsKB0pPSU5UXzUQBBILCgdKT0lOVF82EAUSCwoHSk9JTlRfNx'
    'AGEgsKB0pPSU5UXzgQBxILCgdKT0lOVF85EAgSDAoISk9JTlRfMTAQCSItCgtTUEVFRF9MRVZF'
    'TBIICgRTTE9XEAASCgoGTUVESVVNEAESCAoERkFTVBAC');

@$core.Deprecated('Use emptyRequestDescriptor instead')
const EmptyRequest$json = {
  '1': 'EmptyRequest',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
  ],
};

/// Descriptor for `EmptyRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List emptyRequestDescriptor = $convert.base64Decode(
    'CgxFbXB0eVJlcXVlc3QSGwoJc2VuZGVyX2lwGAEgASgJUghzZW5kZXJJcA==');

@$core.Deprecated('Use velRatioDescriptor instead')
const VelRatio$json = {
  '1': 'VelRatio',
  '2': [
    {'1': 'x_forward', '3': 1, '4': 1, '5': 2, '10': 'xForward'},
    {'1': 'x_backward', '3': 2, '4': 1, '5': 2, '10': 'xBackward'},
    {'1': 'y', '3': 3, '4': 1, '5': 2, '10': 'y'},
    {'1': 'yaw', '3': 4, '4': 1, '5': 2, '10': 'yaw'},
  ],
};

/// Descriptor for `VelRatio`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List velRatioDescriptor = $convert.base64Decode(
    'CghWZWxSYXRpbxIbCgl4X2ZvcndhcmQYASABKAJSCHhGb3J3YXJkEh0KCnhfYmFja3dhcmQYAi'
    'ABKAJSCXhCYWNrd2FyZBIMCgF5GAMgASgCUgF5EhAKA3lhdxgEIAEoAlIDeWF3');

@$core.Deprecated('Use gaitVelRatioDescriptor instead')
const GaitVelRatio$json = {
  '1': 'GaitVelRatio',
  '2': [
    {'1': 'gait_id', '3': 1, '4': 1, '5': 7, '10': 'gaitId'},
    {
      '1': 'vel_ration',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.VelRatio',
      '10': 'velRation'
    },
  ],
};

/// Descriptor for `GaitVelRatio`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List gaitVelRatioDescriptor = $convert.base64Decode(
    'CgxHYWl0VmVsUmF0aW8SFwoHZ2FpdF9pZBgBIAEoB1IGZ2FpdElkEjQKCnZlbF9yYXRpb24YAi'
    'ABKAsyFS5lYW1lX3pzX2FwcC5WZWxSYXRpb1IJdmVsUmF0aW9u');

@$core.Deprecated('Use setGaitVelRatioArrayDescriptor instead')
const SetGaitVelRatioArray$json = {
  '1': 'SetGaitVelRatioArray',
  '2': [
    {
      '1': 'ratio_array',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.GaitVelRatio',
      '10': 'ratioArray'
    },
  ],
};

/// Descriptor for `SetGaitVelRatioArray`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setGaitVelRatioArrayDescriptor = $convert.base64Decode(
    'ChRTZXRHYWl0VmVsUmF0aW9BcnJheRI6CgtyYXRpb19hcnJheRgBIAMoCzIZLmVhbWVfenNfYX'
    'BwLkdhaXRWZWxSYXRpb1IKcmF0aW9BcnJheQ==');

@$core.Deprecated('Use velRatioCfgDescriptor instead')
const VelRatioCfg$json = {
  '1': 'VelRatioCfg',
  '2': [
    {
      '1': 'current',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.VelRatio',
      '10': 'current'
    },
    {
      '1': 'min',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.VelRatio',
      '10': 'min'
    },
    {
      '1': 'max',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.VelRatio',
      '10': 'max'
    },
  ],
};

/// Descriptor for `VelRatioCfg`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List velRatioCfgDescriptor = $convert.base64Decode(
    'CgtWZWxSYXRpb0NmZxIvCgdjdXJyZW50GAEgASgLMhUuZWFtZV96c19hcHAuVmVsUmF0aW9SB2'
    'N1cnJlbnQSJwoDbWluGAIgASgLMhUuZWFtZV96c19hcHAuVmVsUmF0aW9SA21pbhInCgNtYXgY'
    'AyABKAsyFS5lYW1lX3pzX2FwcC5WZWxSYXRpb1IDbWF4');

@$core.Deprecated('Use gaitVelRatioCfgDescriptor instead')
const GaitVelRatioCfg$json = {
  '1': 'GaitVelRatioCfg',
  '2': [
    {'1': 'gait_id', '3': 1, '4': 1, '5': 7, '10': 'gaitId'},
    {
      '1': 'vel_ratio_cfg',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.VelRatioCfg',
      '10': 'velRatioCfg'
    },
  ],
};

/// Descriptor for `GaitVelRatioCfg`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List gaitVelRatioCfgDescriptor = $convert.base64Decode(
    'Cg9HYWl0VmVsUmF0aW9DZmcSFwoHZ2FpdF9pZBgBIAEoB1IGZ2FpdElkEjwKDXZlbF9yYXRpb1'
    '9jZmcYAiABKAsyGC5lYW1lX3pzX2FwcC5WZWxSYXRpb0NmZ1ILdmVsUmF0aW9DZmc=');

@$core.Deprecated('Use getGaitVelRatioCfgArrayDescriptor instead')
const GetGaitVelRatioCfgArray$json = {
  '1': 'GetGaitVelRatioCfgArray',
  '2': [
    {
      '1': 'ratio_cfg_array',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.GaitVelRatioCfg',
      '10': 'ratioCfgArray'
    },
    {
      '1': 'result',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
  ],
};

/// Descriptor for `GetGaitVelRatioCfgArray`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getGaitVelRatioCfgArrayDescriptor = $convert.base64Decode(
    'ChdHZXRHYWl0VmVsUmF0aW9DZmdBcnJheRJECg9yYXRpb19jZmdfYXJyYXkYASADKAsyHC5lYW'
    '1lX3pzX2FwcC5HYWl0VmVsUmF0aW9DZmdSDXJhdGlvQ2ZnQXJyYXkSKwoGcmVzdWx0GAIgASgL'
    'MhMuZWFtZV96c19hcHAuUmVzdWx0UgZyZXN1bHQ=');

@$core.Deprecated('Use volumeDescriptor instead')
const Volume$json = {
  '1': 'Volume',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'volume', '3': 2, '4': 1, '5': 5, '10': 'volume'},
  ],
};

/// Descriptor for `Volume`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List volumeDescriptor = $convert.base64Decode(
    'CgZWb2x1bWUSGwoJc2VuZGVyX2lwGAEgASgJUghzZW5kZXJJcBIWCgZ2b2x1bWUYAiABKAVSBn'
    'ZvbHVtZQ==');

@$core.Deprecated('Use volumeResponseDescriptor instead')
const VolumeResponse$json = {
  '1': 'VolumeResponse',
  '2': [
    {'1': 'volume', '3': 1, '4': 1, '5': 5, '10': 'volume'},
    {
      '1': 'result',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
  ],
};

/// Descriptor for `VolumeResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List volumeResponseDescriptor = $convert.base64Decode(
    'Cg5Wb2x1bWVSZXNwb25zZRIWCgZ2b2x1bWUYASABKAVSBnZvbHVtZRIrCgZyZXN1bHQYAiABKA'
    'syEy5lYW1lX3pzX2FwcC5SZXN1bHRSBnJlc3VsdA==');

@$core.Deprecated('Use headSpeedDescriptor instead')
const HeadSpeed$json = {
  '1': 'HeadSpeed',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {
      '1': 'head_speed_gear',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.HEAD_SPEED_GEAR',
      '10': 'headSpeedGear'
    },
  ],
};

/// Descriptor for `HeadSpeed`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List headSpeedDescriptor = $convert.base64Decode(
    'CglIZWFkU3BlZWQSGwoJc2VuZGVyX2lwGAEgASgJUghzZW5kZXJJcBJECg9oZWFkX3NwZWVkX2'
    'dlYXIYAiABKA4yHC5lYW1lX3pzX2FwcC5IRUFEX1NQRUVEX0dFQVJSDWhlYWRTcGVlZEdlYXI=');

@$core.Deprecated('Use headSpeedResponseDescriptor instead')
const HeadSpeedResponse$json = {
  '1': 'HeadSpeedResponse',
  '2': [
    {
      '1': 'head_speed_gear',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.HEAD_SPEED_GEAR',
      '10': 'headSpeedGear'
    },
    {
      '1': 'result',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
  ],
};

/// Descriptor for `HeadSpeedResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List headSpeedResponseDescriptor = $convert.base64Decode(
    'ChFIZWFkU3BlZWRSZXNwb25zZRJECg9oZWFkX3NwZWVkX2dlYXIYASABKA4yHC5lYW1lX3pzX2'
    'FwcC5IRUFEX1NQRUVEX0dFQVJSDWhlYWRTcGVlZEdlYXISKwoGcmVzdWx0GAIgASgLMhMuZWFt'
    'ZV96c19hcHAuUmVzdWx0UgZyZXN1bHQ=');

@$core.Deprecated('Use batteryStateDescriptor instead')
const BatteryState$json = {
  '1': 'BatteryState',
  '2': [
    {'1': 'percentage', '3': 1, '4': 1, '5': 7, '10': 'percentage'},
    {'1': 'health', '3': 2, '4': 1, '5': 7, '10': 'health'},
    {'1': 'state', '3': 3, '4': 1, '5': 7, '10': 'state'},
    {'1': 'charging', '3': 4, '4': 1, '5': 8, '10': 'charging'},
  ],
  '4': [BatteryState_State$json],
};

@$core.Deprecated('Use batteryStateDescriptor instead')
const BatteryState_State$json = {
  '1': 'State',
  '2': [
    {'1': 'UNKNOWN', '2': 0},
    {'1': 'GOOD', '2': 1},
    {'1': 'OVERHEAT', '2': 2},
    {'1': 'DEAD', '2': 3},
    {'1': 'OVERVOLTAGE', '2': 4},
    {'1': 'UNSPEC_FAILURE', '2': 5},
    {'1': 'COLD', '2': 6},
    {'1': 'WATCHDOG_TIMER_EXPIRE', '2': 7},
    {'1': 'SAFETY_TIMER_EXPIRE', '2': 8},
  ],
};

/// Descriptor for `BatteryState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List batteryStateDescriptor = $convert.base64Decode(
    'CgxCYXR0ZXJ5U3RhdGUSHgoKcGVyY2VudGFnZRgBIAEoB1IKcGVyY2VudGFnZRIWCgZoZWFsdG'
    'gYAiABKAdSBmhlYWx0aBIUCgVzdGF0ZRgDIAEoB1IFc3RhdGUSGgoIY2hhcmdpbmcYBCABKAhS'
    'CGNoYXJnaW5nIpkBCgVTdGF0ZRILCgdVTktOT1dOEAASCAoER09PRBABEgwKCE9WRVJIRUFUEA'
    'ISCAoEREVBRBADEg8KC09WRVJWT0xUQUdFEAQSEgoOVU5TUEVDX0ZBSUxVUkUQBRIICgRDT0xE'
    'EAYSGQoVV0FUQ0hET0dfVElNRVJfRVhQSVJFEAcSFwoTU0FGRVRZX1RJTUVSX0VYUElSRRAI');

@$core.Deprecated('Use detectionBoxDescriptor instead')
const DetectionBox$json = {
  '1': 'DetectionBox',
  '2': [
    {'1': 'x', '3': 1, '4': 1, '5': 5, '10': 'x'},
    {'1': 'y', '3': 2, '4': 1, '5': 5, '10': 'y'},
    {'1': 'width', '3': 3, '4': 1, '5': 5, '10': 'width'},
    {'1': 'height', '3': 4, '4': 1, '5': 5, '10': 'height'},
    {'1': 'tracking', '3': 5, '4': 1, '5': 8, '10': 'tracking'},
    {'1': 'type', '3': 6, '4': 1, '5': 7, '10': 'type'},
  ],
  '4': [DetectionBox_Type$json],
};

@$core.Deprecated('Use detectionBoxDescriptor instead')
const DetectionBox_Type$json = {
  '1': 'Type',
  '2': [
    {'1': 'OWNER', '2': 0},
    {'1': 'REGISTERED', '2': 1},
    {'1': 'STRANGER', '2': 2},
  ],
};

/// Descriptor for `DetectionBox`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List detectionBoxDescriptor = $convert.base64Decode(
    'CgxEZXRlY3Rpb25Cb3gSDAoBeBgBIAEoBVIBeBIMCgF5GAIgASgFUgF5EhQKBXdpZHRoGAMgAS'
    'gFUgV3aWR0aBIWCgZoZWlnaHQYBCABKAVSBmhlaWdodBIaCgh0cmFja2luZxgFIAEoCFIIdHJh'
    'Y2tpbmcSEgoEdHlwZRgGIAEoB1IEdHlwZSIvCgRUeXBlEgkKBU9XTkVSEAASDgoKUkVHSVNURV'
    'JFRBABEgwKCFNUUkFOR0VSEAI=');

@$core.Deprecated('Use detectionBoxesDescriptor instead')
const DetectionBoxes$json = {
  '1': 'DetectionBoxes',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {
      '1': 'stamp',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Timestamp',
      '10': 'stamp'
    },
    {
      '1': 'body_boxes',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.DetectionBox',
      '10': 'bodyBoxes'
    },
    {
      '1': 'face_boxes',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.DetectionBox',
      '10': 'faceBoxes'
    },
  ],
};

/// Descriptor for `DetectionBoxes`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List detectionBoxesDescriptor = $convert.base64Decode(
    'Cg5EZXRlY3Rpb25Cb3hlcxIbCglzZW5kZXJfaXAYASABKAlSCHNlbmRlcklwEiwKBXN0YW1wGA'
    'IgASgLMhYuZWFtZV96c19hcHAuVGltZXN0YW1wUgVzdGFtcBI4Cgpib2R5X2JveGVzGAMgAygL'
    'MhkuZWFtZV96c19hcHAuRGV0ZWN0aW9uQm94Uglib2R5Qm94ZXMSOAoKZmFjZV9ib3hlcxgEIA'
    'MoCzIZLmVhbWVfenNfYXBwLkRldGVjdGlvbkJveFIJZmFjZUJveGVz');

@$core.Deprecated('Use needTrackImageDescriptor instead')
const NeedTrackImage$json = {
  '1': 'NeedTrackImage',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {
      '1': 'header',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Header',
      '10': 'header'
    },
    {'1': 'format', '3': 4, '4': 1, '5': 9, '10': 'format'},
    {'1': 'bytes', '3': 5, '4': 1, '5': 12, '10': 'bytes'},
    {'1': 'width', '3': 6, '4': 1, '5': 5, '10': 'width'},
    {'1': 'height', '3': 7, '4': 1, '5': 5, '10': 'height'},
  ],
};

/// Descriptor for `NeedTrackImage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List needTrackImageDescriptor = $convert.base64Decode(
    'Cg5OZWVkVHJhY2tJbWFnZRIbCglzZW5kZXJfaXAYASABKAlSCHNlbmRlcklwEisKBmhlYWRlch'
    'gCIAEoCzITLmVhbWVfenNfYXBwLkhlYWRlclIGaGVhZGVyEhYKBmZvcm1hdBgEIAEoCVIGZm9y'
    'bWF0EhQKBWJ5dGVzGAUgASgMUgVieXRlcxIUCgV3aWR0aBgGIAEoBVIFd2lkdGgSFgoGaGVpZ2'
    'h0GAcgASgFUgZoZWlnaHQ=');

@$core.Deprecated('Use statusStampedDescriptor instead')
const StatusStamped$json = {
  '1': 'StatusStamped',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {
      '1': 'header',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Header',
      '10': 'header'
    },
    {'1': 'mode', '3': 3, '4': 1, '5': 5, '10': 'mode'},
  ],
};

/// Descriptor for `StatusStamped`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List statusStampedDescriptor = $convert.base64Decode(
    'Cg1TdGF0dXNTdGFtcGVkEhsKCXNlbmRlcl9pcBgBIAEoCVIIc2VuZGVySXASKwoGaGVhZGVyGA'
    'IgASgLMhMuZWFtZV96c19hcHAuSGVhZGVyUgZoZWFkZXISEgoEbW9kZRgDIAEoBVIEbW9kZQ==');

@$core.Deprecated('Use headerDescriptor instead')
const Header$json = {
  '1': 'Header',
  '2': [
    {
      '1': 'stamp',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Timestamp',
      '10': 'stamp'
    },
    {'1': 'frame_id', '3': 2, '4': 1, '5': 9, '10': 'frameId'},
  ],
};

/// Descriptor for `Header`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List headerDescriptor = $convert.base64Decode(
    'CgZIZWFkZXISLAoFc3RhbXAYASABKAsyFi5lYW1lX3pzX2FwcC5UaW1lc3RhbXBSBXN0YW1wEh'
    'kKCGZyYW1lX2lkGAIgASgJUgdmcmFtZUlk');

@$core.Deprecated('Use timestampDescriptor instead')
const Timestamp$json = {
  '1': 'Timestamp',
  '2': [
    {'1': 'sec', '3': 1, '4': 1, '5': 15, '10': 'sec'},
    {'1': 'nanosec', '3': 2, '4': 1, '5': 15, '10': 'nanosec'},
  ],
};

/// Descriptor for `Timestamp`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List timestampDescriptor = $convert.base64Decode(
    'CglUaW1lc3RhbXASEAoDc2VjGAEgASgPUgNzZWMSGAoHbmFub3NlYxgCIAEoD1IHbmFub3NlYw'
    '==');

@$core.Deprecated('Use sessionRequestDescriptor instead')
const SessionRequest$json = {
  '1': 'SessionRequest',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'receiver_ip', '3': 2, '4': 1, '5': 9, '10': 'receiverIp'},
    {'1': 'session_ctrl', '3': 3, '4': 1, '5': 8, '10': 'sessionCtrl'},
    {
      '1': 'connection_type',
      '3': 4,
      '4': 1,
      '5': 5,
      '9': 0,
      '10': 'connectionType',
      '17': true
    },
  ],
  '4': [SessionRequest_ConnectionType$json],
  '8': [
    {'1': '_connection_type'},
  ],
};

@$core.Deprecated('Use sessionRequestDescriptor instead')
const SessionRequest_ConnectionType$json = {
  '1': 'ConnectionType',
  '2': [
    {'1': 'UNKNOWN', '2': 0},
    {'1': 'AP', '2': 1},
    {'1': 'WIFI', '2': 2},
    {'1': 'WIRED', '2': 3},
  ],
};

/// Descriptor for `SessionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionRequestDescriptor = $convert.base64Decode(
    'Cg5TZXNzaW9uUmVxdWVzdBIbCglzZW5kZXJfaXAYASABKAlSCHNlbmRlcklwEh8KC3JlY2Vpdm'
    'VyX2lwGAIgASgJUgpyZWNlaXZlcklwEiEKDHNlc3Npb25fY3RybBgDIAEoCFILc2Vzc2lvbkN0'
    'cmwSLAoPY29ubmVjdGlvbl90eXBlGAQgASgFSABSDmNvbm5lY3Rpb25UeXBliAEBIjoKDkNvbm'
    '5lY3Rpb25UeXBlEgsKB1VOS05PV04QABIGCgJBUBABEggKBFdJRkkQAhIJCgVXSVJFRBADQhIK'
    'EF9jb25uZWN0aW9uX3R5cGU=');

@$core.Deprecated('Use checkConfigsUpdateResponseDescriptor instead')
const CheckConfigsUpdateResponse$json = {
  '1': 'CheckConfigsUpdateResponse',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {'1': 'version', '3': 2, '4': 1, '5': 9, '10': 'version'},
  ],
};

/// Descriptor for `CheckConfigsUpdateResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List checkConfigsUpdateResponseDescriptor =
    $convert.base64Decode(
        'ChpDaGVja0NvbmZpZ3NVcGRhdGVSZXNwb25zZRIrCgZyZXN1bHQYASABKAsyEy5lYW1lX3pzX2'
        'FwcC5SZXN1bHRSBnJlc3VsdBIYCgd2ZXJzaW9uGAIgASgJUgd2ZXJzaW9u');

@$core.Deprecated('Use commonConfigsRequestDescriptor instead')
const CommonConfigsRequest$json = {
  '1': 'CommonConfigsRequest',
  '2': [
    {
      '1': 'localization',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.Localization',
      '10': 'localization'
    },
  ],
};

/// Descriptor for `CommonConfigsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commonConfigsRequestDescriptor = $convert.base64Decode(
    'ChRDb21tb25Db25maWdzUmVxdWVzdBI9Cgxsb2NhbGl6YXRpb24YASABKA4yGS5lYW1lX3pzX2'
    'FwcC5Mb2NhbGl6YXRpb25SDGxvY2FsaXphdGlvbg==');

@$core.Deprecated('Use commonConfigsResponseDescriptor instead')
const CommonConfigsResponse$json = {
  '1': 'CommonConfigsResponse',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {'1': 'version', '3': 2, '4': 1, '5': 9, '10': 'version'},
    {
      '1': 'localization',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.Localization',
      '10': 'localization'
    },
    {
      '1': 'gaits',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.CommonConfigItem',
      '10': 'gaits'
    },
    {
      '1': 'orders',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.CommonConfigItem',
      '10': 'orders'
    },
    {'1': 'hide_modes', '3': 6, '4': 3, '5': 5, '10': 'hideModes'},
    {
      '1': 'gaits_unwalkable',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.CommonConfigItem',
      '10': 'gaitsUnwalkable'
    },
  ],
};

/// Descriptor for `CommonConfigsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commonConfigsResponseDescriptor = $convert.base64Decode(
    'ChVDb21tb25Db25maWdzUmVzcG9uc2USKwoGcmVzdWx0GAEgASgLMhMuZWFtZV96c19hcHAuUm'
    'VzdWx0UgZyZXN1bHQSGAoHdmVyc2lvbhgCIAEoCVIHdmVyc2lvbhI9Cgxsb2NhbGl6YXRpb24Y'
    'AyABKA4yGS5lYW1lX3pzX2FwcC5Mb2NhbGl6YXRpb25SDGxvY2FsaXphdGlvbhIzCgVnYWl0cx'
    'gEIAMoCzIdLmVhbWVfenNfYXBwLkNvbW1vbkNvbmZpZ0l0ZW1SBWdhaXRzEjUKBm9yZGVycxgF'
    'IAMoCzIdLmVhbWVfenNfYXBwLkNvbW1vbkNvbmZpZ0l0ZW1SBm9yZGVycxIdCgpoaWRlX21vZG'
    'VzGAYgAygFUgloaWRlTW9kZXMSSAoQZ2FpdHNfdW53YWxrYWJsZRgHIAMoCzIdLmVhbWVfenNf'
    'YXBwLkNvbW1vbkNvbmZpZ0l0ZW1SD2dhaXRzVW53YWxrYWJsZQ==');

@$core.Deprecated('Use commonConfigItemDescriptor instead')
const CommonConfigItem$json = {
  '1': 'CommonConfigItem',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 7, '10': 'id'},
    {
      '1': 'action_type',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.ActionType',
      '10': 'actionType'
    },
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {
      '1': 'description',
      '3': 4,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'description',
      '17': true
    },
    {'1': 'icon', '3': 5, '4': 1, '5': 9, '9': 1, '10': 'icon', '17': true},
    {
      '1': 'action_level',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.CommonConfigItem.ActionLevel',
      '10': 'actionLevel'
    },
    {
      '1': 'extra_json',
      '3': 7,
      '4': 1,
      '5': 9,
      '9': 2,
      '10': 'extraJson',
      '17': true
    },
    {'1': 'group', '3': 8, '4': 1, '5': 7, '9': 3, '10': 'group', '17': true},
  ],
  '4': [CommonConfigItem_ActionLevel$json],
  '8': [
    {'1': '_description'},
    {'1': '_icon'},
    {'1': '_extra_json'},
    {'1': '_group'},
  ],
};

@$core.Deprecated('Use commonConfigItemDescriptor instead')
const CommonConfigItem_ActionLevel$json = {
  '1': 'ActionLevel',
  '2': [
    {'1': 'Default', '2': 0},
    {'1': 'Debug', '2': 1},
  ],
};

/// Descriptor for `CommonConfigItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commonConfigItemDescriptor = $convert.base64Decode(
    'ChBDb21tb25Db25maWdJdGVtEg4KAmlkGAEgASgHUgJpZBI4CgthY3Rpb25fdHlwZRgCIAEoDj'
    'IXLmVhbWVfenNfYXBwLkFjdGlvblR5cGVSCmFjdGlvblR5cGUSEgoEbmFtZRgDIAEoCVIEbmFt'
    'ZRIlCgtkZXNjcmlwdGlvbhgEIAEoCUgAUgtkZXNjcmlwdGlvbogBARIXCgRpY29uGAUgASgJSA'
    'FSBGljb26IAQESTAoMYWN0aW9uX2xldmVsGAYgASgOMikuZWFtZV96c19hcHAuQ29tbW9uQ29u'
    'ZmlnSXRlbS5BY3Rpb25MZXZlbFILYWN0aW9uTGV2ZWwSIgoKZXh0cmFfanNvbhgHIAEoCUgCUg'
    'lleHRyYUpzb26IAQESGQoFZ3JvdXAYCCABKAdIA1IFZ3JvdXCIAQEiJQoLQWN0aW9uTGV2ZWwS'
    'CwoHRGVmYXVsdBAAEgkKBURlYnVnEAFCDgoMX2Rlc2NyaXB0aW9uQgcKBV9pY29uQg0KC19leH'
    'RyYV9qc29uQggKBl9ncm91cA==');

@$core.Deprecated('Use actionRequestDescriptor instead')
const ActionRequest$json = {
  '1': 'ActionRequest',
  '2': [
    {'1': 'action_id', '3': 1, '4': 1, '5': 7, '10': 'actionId'},
    {
      '1': 'action_type',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.ActionType',
      '10': 'actionType'
    },
    {
      '1': 'send_timestamp_ms',
      '3': 3,
      '4': 1,
      '5': 3,
      '9': 0,
      '10': 'sendTimestampMs',
      '17': true
    },
  ],
  '8': [
    {'1': '_send_timestamp_ms'},
  ],
};

/// Descriptor for `ActionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List actionRequestDescriptor = $convert.base64Decode(
    'Cg1BY3Rpb25SZXF1ZXN0EhsKCWFjdGlvbl9pZBgBIAEoB1IIYWN0aW9uSWQSOAoLYWN0aW9uX3'
    'R5cGUYAiABKA4yFy5lYW1lX3pzX2FwcC5BY3Rpb25UeXBlUgphY3Rpb25UeXBlEi8KEXNlbmRf'
    'dGltZXN0YW1wX21zGAMgASgDSABSD3NlbmRUaW1lc3RhbXBNc4gBAUIUChJfc2VuZF90aW1lc3'
    'RhbXBfbXM=');

@$core.Deprecated('Use specificGaitRequestDescriptor instead')
const SpecificGaitRequest$json = {
  '1': 'SpecificGaitRequest',
  '2': [
    {
      '1': 'gait',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.SpecificGaitType',
      '10': 'gait'
    },
    {
      '1': 'send_timestamp_ms',
      '3': 2,
      '4': 1,
      '5': 3,
      '9': 0,
      '10': 'sendTimestampMs',
      '17': true
    },
  ],
  '8': [
    {'1': '_send_timestamp_ms'},
  ],
};

/// Descriptor for `SpecificGaitRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List specificGaitRequestDescriptor = $convert.base64Decode(
    'ChNTcGVjaWZpY0dhaXRSZXF1ZXN0EjEKBGdhaXQYASABKA4yHS5lYW1lX3pzX2FwcC5TcGVjaW'
    'ZpY0dhaXRUeXBlUgRnYWl0Ei8KEXNlbmRfdGltZXN0YW1wX21zGAIgASgDSABSD3NlbmRUaW1l'
    'c3RhbXBNc4gBAUIUChJfc2VuZF90aW1lc3RhbXBfbXM=');

@$core.Deprecated('Use currentGaitDescriptor instead')
const CurrentGait$json = {
  '1': 'CurrentGait',
  '2': [
    {'1': 'gait_id', '3': 1, '4': 1, '5': 5, '10': 'gaitId'},
  ],
};

/// Descriptor for `CurrentGait`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List currentGaitDescriptor = $convert
    .base64Decode('CgtDdXJyZW50R2FpdBIXCgdnYWl0X2lkGAEgASgFUgZnYWl0SWQ=');

@$core.Deprecated('Use specificOrderRequestDescriptor instead')
const SpecificOrderRequest$json = {
  '1': 'SpecificOrderRequest',
  '2': [
    {
      '1': 'order',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.SpecificOrderType',
      '10': 'order'
    },
    {
      '1': 'send_timestamp_ms',
      '3': 2,
      '4': 1,
      '5': 3,
      '9': 0,
      '10': 'sendTimestampMs',
      '17': true
    },
  ],
  '8': [
    {'1': '_send_timestamp_ms'},
  ],
};

/// Descriptor for `SpecificOrderRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List specificOrderRequestDescriptor = $convert.base64Decode(
    'ChRTcGVjaWZpY09yZGVyUmVxdWVzdBI0CgVvcmRlchgBIAEoDjIeLmVhbWVfenNfYXBwLlNwZW'
    'NpZmljT3JkZXJUeXBlUgVvcmRlchIvChFzZW5kX3RpbWVzdGFtcF9tcxgCIAEoA0gAUg9zZW5k'
    'VGltZXN0YW1wTXOIAQFCFAoSX3NlbmRfdGltZXN0YW1wX21z');

@$core.Deprecated('Use checkoutMode_respondDescriptor instead')
const CheckoutMode_respond$json = {
  '1': 'CheckoutMode_respond',
  '2': [
    {'1': 'is_feedback', '3': 1, '4': 1, '5': 8, '10': 'isFeedback'},
    {'1': 'current_state', '3': 3, '4': 1, '5': 7, '10': 'currentState'},
    {'1': 'err_code', '3': 4, '4': 1, '5': 7, '10': 'errCode'},
    {'1': 'err_state', '3': 5, '4': 1, '5': 7, '10': 'errState'},
    {'1': 'succeed', '3': 6, '4': 1, '5': 8, '10': 'succeed'},
    {'1': 'cmd_mode', '3': 7, '4': 1, '5': 5, '10': 'cmdMode'},
    {'1': 'request_id', '3': 8, '4': 1, '5': 7, '10': 'requestId'},
  ],
};

/// Descriptor for `CheckoutMode_respond`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List checkoutMode_respondDescriptor = $convert.base64Decode(
    'ChRDaGVja291dE1vZGVfcmVzcG9uZBIfCgtpc19mZWVkYmFjaxgBIAEoCFIKaXNGZWVkYmFjax'
    'IjCg1jdXJyZW50X3N0YXRlGAMgASgHUgxjdXJyZW50U3RhdGUSGQoIZXJyX2NvZGUYBCABKAdS'
    'B2VyckNvZGUSGwoJZXJyX3N0YXRlGAUgASgHUghlcnJTdGF0ZRIYCgdzdWNjZWVkGAYgASgIUg'
    'dzdWNjZWVkEhkKCGNtZF9tb2RlGAcgASgFUgdjbWRNb2RlEh0KCnJlcXVlc3RfaWQYCCABKAdS'
    'CXJlcXVlc3RJZA==');

@$core.Deprecated('Use mapMetaDataDescriptor instead')
const MapMetaData$json = {
  '1': 'MapMetaData',
  '2': [
    {'1': 'resolution', '3': 1, '4': 1, '5': 2, '10': 'resolution'},
    {'1': 'width', '3': 2, '4': 1, '5': 7, '10': 'width'},
    {'1': 'height', '3': 3, '4': 1, '5': 7, '10': 'height'},
    {
      '1': 'origin',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Pose2D',
      '10': 'origin'
    },
  ],
};

/// Descriptor for `MapMetaData`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mapMetaDataDescriptor = $convert.base64Decode(
    'CgtNYXBNZXRhRGF0YRIeCgpyZXNvbHV0aW9uGAEgASgCUgpyZXNvbHV0aW9uEhQKBXdpZHRoGA'
    'IgASgHUgV3aWR0aBIWCgZoZWlnaHQYAyABKAdSBmhlaWdodBIrCgZvcmlnaW4YBCABKAsyEy5l'
    'YW1lX3pzX2FwcC5Qb3NlMkRSBm9yaWdpbg==');

@$core.Deprecated('Use pointCloud2Descriptor instead')
const PointCloud2$json = {
  '1': 'PointCloud2',
  '2': [
    {'1': 'height', '3': 1, '4': 1, '5': 13, '10': 'height'},
    {'1': 'width', '3': 2, '4': 1, '5': 13, '10': 'width'},
    {'1': 'data', '3': 3, '4': 1, '5': 12, '10': 'data'},
  ],
};

/// Descriptor for `PointCloud2`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pointCloud2Descriptor = $convert.base64Decode(
    'CgtQb2ludENsb3VkMhIWCgZoZWlnaHQYASABKA1SBmhlaWdodBIUCgV3aWR0aBgCIAEoDVIFd2'
    'lkdGgSEgoEZGF0YRgDIAEoDFIEZGF0YQ==');

@$core.Deprecated('Use allMapInfoDescriptor instead')
const AllMapInfo$json = {
  '1': 'AllMapInfo',
  '2': [
    {'1': 'current_map_name', '3': 2, '4': 1, '5': 9, '10': 'currentMapName'},
    {
      '1': 'one_map_info_array',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.OneMapInfo',
      '10': 'oneMapInfoArray'
    },
  ],
};

/// Descriptor for `AllMapInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List allMapInfoDescriptor = $convert.base64Decode(
    'CgpBbGxNYXBJbmZvEigKEGN1cnJlbnRfbWFwX25hbWUYAiABKAlSDmN1cnJlbnRNYXBOYW1lEk'
    'QKEm9uZV9tYXBfaW5mb19hcnJheRgDIAMoCzIXLmVhbWVfenNfYXBwLk9uZU1hcEluZm9SD29u'
    'ZU1hcEluZm9BcnJheQ==');

@$core.Deprecated('Use oneMapInfoDescriptor instead')
const OneMapInfo$json = {
  '1': 'OneMapInfo',
  '2': [
    {'1': 'map_name', '3': 1, '4': 1, '5': 9, '10': 'mapName'},
    {
      '1': 'meta_data',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.MapMetaData',
      '10': 'metaData'
    },
    {'1': 'bytes', '3': 3, '4': 1, '5': 12, '10': 'bytes'},
    {
      '1': 'guide_task_array',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.GuideTask',
      '10': 'guideTaskArray'
    },
    {
      '1': 'vw_array',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.VirtualWall',
      '10': 'vwArray'
    },
    {
      '1': 'charge_station_location',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Pose2D',
      '10': 'chargeStationLocation'
    },
    {
      '1': 'solicit_pose',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Pose2D',
      '10': 'solicitPose'
    },
    {
      '1': 'noise_wipe_areas',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.PolyRegion',
      '10': 'noiseWipeAreas'
    },
    {
      '1': 'forbidden_zones',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.PolyRegion',
      '10': 'forbiddenZones'
    },
    {
      '1': 'obstacles',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.Obstacle',
      '10': 'obstacles'
    },
  ],
};

/// Descriptor for `OneMapInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List oneMapInfoDescriptor = $convert.base64Decode(
    'CgpPbmVNYXBJbmZvEhkKCG1hcF9uYW1lGAEgASgJUgdtYXBOYW1lEjUKCW1ldGFfZGF0YRgCIA'
    'EoCzIYLmVhbWVfenNfYXBwLk1hcE1ldGFEYXRhUghtZXRhRGF0YRIUCgVieXRlcxgDIAEoDFIF'
    'Ynl0ZXMSQAoQZ3VpZGVfdGFza19hcnJheRgEIAMoCzIWLmVhbWVfenNfYXBwLkd1aWRlVGFza1'
    'IOZ3VpZGVUYXNrQXJyYXkSMwoIdndfYXJyYXkYBSADKAsyGC5lYW1lX3pzX2FwcC5WaXJ0dWFs'
    'V2FsbFIHdndBcnJheRJLChdjaGFyZ2Vfc3RhdGlvbl9sb2NhdGlvbhgGIAEoCzITLmVhbWVfen'
    'NfYXBwLlBvc2UyRFIVY2hhcmdlU3RhdGlvbkxvY2F0aW9uEjYKDHNvbGljaXRfcG9zZRgHIAEo'
    'CzITLmVhbWVfenNfYXBwLlBvc2UyRFILc29saWNpdFBvc2USQQoQbm9pc2Vfd2lwZV9hcmVhcx'
    'gIIAMoCzIXLmVhbWVfenNfYXBwLlBvbHlSZWdpb25SDm5vaXNlV2lwZUFyZWFzEkAKD2ZvcmJp'
    'ZGRlbl96b25lcxgJIAMoCzIXLmVhbWVfenNfYXBwLlBvbHlSZWdpb25SDmZvcmJpZGRlblpvbm'
    'VzEjMKCW9ic3RhY2xlcxgKIAMoCzIVLmVhbWVfenNfYXBwLk9ic3RhY2xlUglvYnN0YWNsZXM=');

@$core.Deprecated('Use mapNoiseWipeRequestDescriptor instead')
const MapNoiseWipeRequest$json = {
  '1': 'MapNoiseWipeRequest',
  '2': [
    {'1': 'map_name', '3': 1, '4': 1, '5': 9, '10': 'mapName'},
    {'1': 'map_version', '3': 2, '4': 1, '5': 9, '10': 'mapVersion'},
    {
      '1': 'noise_wipe_areas',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.PolyRegion',
      '10': 'noiseWipeAreas'
    },
  ],
};

/// Descriptor for `MapNoiseWipeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mapNoiseWipeRequestDescriptor = $convert.base64Decode(
    'ChNNYXBOb2lzZVdpcGVSZXF1ZXN0EhkKCG1hcF9uYW1lGAEgASgJUgdtYXBOYW1lEh8KC21hcF'
    '92ZXJzaW9uGAIgASgJUgptYXBWZXJzaW9uEkEKEG5vaXNlX3dpcGVfYXJlYXMYAyADKAsyFy5l'
    'YW1lX3pzX2FwcC5Qb2x5UmVnaW9uUg5ub2lzZVdpcGVBcmVhcw==');

@$core.Deprecated('Use polyRegionDescriptor instead')
const PolyRegion$json = {
  '1': 'PolyRegion',
  '2': [
    {
      '1': 'points',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.Point2D',
      '10': 'points'
    },
  ],
};

/// Descriptor for `PolyRegion`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List polyRegionDescriptor = $convert.base64Decode(
    'CgpQb2x5UmVnaW9uEiwKBnBvaW50cxgBIAMoCzIULmVhbWVfenNfYXBwLlBvaW50MkRSBnBvaW'
    '50cw==');

@$core.Deprecated('Use oneMapInfoResponseDescriptor instead')
const OneMapInfoResponse$json = {
  '1': 'OneMapInfoResponse',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {
      '1': 'one_map_info',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.OneMapInfo',
      '10': 'oneMapInfo'
    },
  ],
};

/// Descriptor for `OneMapInfoResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List oneMapInfoResponseDescriptor = $convert.base64Decode(
    'ChJPbmVNYXBJbmZvUmVzcG9uc2USKwoGcmVzdWx0GAEgASgLMhMuZWFtZV96c19hcHAuUmVzdW'
    'x0UgZyZXN1bHQSOQoMb25lX21hcF9pbmZvGAIgASgLMhcuZWFtZV96c19hcHAuT25lTWFwSW5m'
    'b1IKb25lTWFwSW5mbw==');

@$core.Deprecated('Use allMapInfoResponseDescriptor instead')
const AllMapInfoResponse$json = {
  '1': 'AllMapInfoResponse',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {
      '1': 'all_map_info',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.AllMapInfo',
      '10': 'allMapInfo'
    },
  ],
};

/// Descriptor for `AllMapInfoResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List allMapInfoResponseDescriptor = $convert.base64Decode(
    'ChJBbGxNYXBJbmZvUmVzcG9uc2USKwoGcmVzdWx0GAEgASgLMhMuZWFtZV96c19hcHAuUmVzdW'
    'x0UgZyZXN1bHQSOQoMYWxsX21hcF9pbmZvGAIgASgLMhcuZWFtZV96c19hcHAuQWxsTWFwSW5m'
    'b1IKYWxsTWFwSW5mbw==');

@$core.Deprecated('Use point2DDescriptor instead')
const Point2D$json = {
  '1': 'Point2D',
  '2': [
    {'1': 'x', '3': 1, '4': 1, '5': 2, '10': 'x'},
    {'1': 'y', '3': 2, '4': 1, '5': 2, '10': 'y'},
  ],
};

/// Descriptor for `Point2D`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List point2DDescriptor = $convert
    .base64Decode('CgdQb2ludDJEEgwKAXgYASABKAJSAXgSDAoBeRgCIAEoAlIBeQ==');

@$core.Deprecated('Use pose2DDescriptor instead')
const Pose2D$json = {
  '1': 'Pose2D',
  '2': [
    {'1': 'x', '3': 1, '4': 1, '5': 2, '10': 'x'},
    {'1': 'y', '3': 2, '4': 1, '5': 2, '10': 'y'},
    {'1': 'yaw', '3': 3, '4': 1, '5': 2, '10': 'yaw'},
  ],
};

/// Descriptor for `Pose2D`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pose2DDescriptor = $convert.base64Decode(
    'CgZQb3NlMkQSDAoBeBgBIAEoAlIBeBIMCgF5GAIgASgCUgF5EhAKA3lhdxgDIAEoAlIDeWF3');

@$core.Deprecated('Use point3DDescriptor instead')
const Point3D$json = {
  '1': 'Point3D',
  '2': [
    {'1': 'x', '3': 1, '4': 1, '5': 2, '10': 'x'},
    {'1': 'y', '3': 2, '4': 1, '5': 2, '10': 'y'},
    {'1': 'z', '3': 3, '4': 1, '5': 2, '10': 'z'},
  ],
};

/// Descriptor for `Point3D`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List point3DDescriptor = $convert.base64Decode(
    'CgdQb2ludDNEEgwKAXgYASABKAJSAXgSDAoBeRgCIAEoAlIBeRIMCgF6GAMgASgCUgF6');

@$core.Deprecated('Use pose3DDescriptor instead')
const Pose3D$json = {
  '1': 'Pose3D',
  '2': [
    {'1': 'x', '3': 1, '4': 1, '5': 2, '10': 'x'},
    {'1': 'y', '3': 2, '4': 1, '5': 2, '10': 'y'},
    {'1': 'z', '3': 3, '4': 1, '5': 2, '10': 'z'},
    {'1': 'yaw', '3': 4, '4': 1, '5': 2, '10': 'yaw'},
  ],
};

/// Descriptor for `Pose3D`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pose3DDescriptor = $convert.base64Decode(
    'CgZQb3NlM0QSDAoBeBgBIAEoAlIBeBIMCgF5GAIgASgCUgF5EgwKAXoYAyABKAJSAXoSEAoDeW'
    'F3GAQgASgCUgN5YXc=');

@$core.Deprecated('Use lineDescriptor instead')
const Line$json = {
  '1': 'Line',
  '2': [
    {'1': 'x1', '3': 1, '4': 1, '5': 2, '10': 'x1'},
    {'1': 'y1', '3': 2, '4': 1, '5': 2, '10': 'y1'},
    {'1': 'x2', '3': 3, '4': 1, '5': 2, '10': 'x2'},
    {'1': 'y2', '3': 4, '4': 1, '5': 2, '10': 'y2'},
  ],
};

/// Descriptor for `Line`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List lineDescriptor = $convert.base64Decode(
    'CgRMaW5lEg4KAngxGAEgASgCUgJ4MRIOCgJ5MRgCIAEoAlICeTESDgoCeDIYAyABKAJSAngyEg'
    '4KAnkyGAQgASgCUgJ5Mg==');

@$core.Deprecated('Use rectangleDescriptor instead')
const Rectangle$json = {
  '1': 'Rectangle',
  '2': [
    {'1': 'x1', '3': 1, '4': 1, '5': 2, '10': 'x1'},
    {'1': 'y1', '3': 2, '4': 1, '5': 2, '10': 'y1'},
    {'1': 'x2', '3': 3, '4': 1, '5': 2, '10': 'x2'},
    {'1': 'y2', '3': 4, '4': 1, '5': 2, '10': 'y2'},
  ],
};

/// Descriptor for `Rectangle`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rectangleDescriptor = $convert.base64Decode(
    'CglSZWN0YW5nbGUSDgoCeDEYASABKAJSAngxEg4KAnkxGAIgASgCUgJ5MRIOCgJ4MhgDIAEoAl'
    'ICeDISDgoCeTIYBCABKAJSAnky');

@$core.Deprecated('Use virtualWallDescriptor instead')
const VirtualWall$json = {
  '1': 'VirtualWall',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
    {
      '1': 'start',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Point3D',
      '10': 'start'
    },
    {
      '1': 'end',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Point3D',
      '10': 'end'
    },
    {'1': 'width', '3': 4, '4': 1, '5': 2, '10': 'width'},
    {'1': 'height', '3': 5, '4': 1, '5': 2, '10': 'height'},
    {'1': 'attribute', '3': 6, '4': 1, '5': 9, '10': 'attribute'},
  ],
};

/// Descriptor for `VirtualWall`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List virtualWallDescriptor = $convert.base64Decode(
    'CgtWaXJ0dWFsV2FsbBIOCgJpZBgBIAEoBVICaWQSKgoFc3RhcnQYAiABKAsyFC5lYW1lX3pzX2'
    'FwcC5Qb2ludDNEUgVzdGFydBImCgNlbmQYAyABKAsyFC5lYW1lX3pzX2FwcC5Qb2ludDNEUgNl'
    'bmQSFAoFd2lkdGgYBCABKAJSBXdpZHRoEhYKBmhlaWdodBgFIAEoAlIGaGVpZ2h0EhwKCWF0dH'
    'JpYnV0ZRgGIAEoCVIJYXR0cmlidXRl');

@$core.Deprecated('Use setVirtualWallRequestDescriptor instead')
const SetVirtualWallRequest$json = {
  '1': 'SetVirtualWallRequest',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'map_name', '3': 2, '4': 1, '5': 9, '10': 'mapName'},
    {
      '1': 'vw_array',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.VirtualWall',
      '10': 'vwArray'
    },
  ],
};

/// Descriptor for `SetVirtualWallRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setVirtualWallRequestDescriptor = $convert.base64Decode(
    'ChVTZXRWaXJ0dWFsV2FsbFJlcXVlc3QSGwoJc2VuZGVyX2lwGAEgASgJUghzZW5kZXJJcBIZCg'
    'htYXBfbmFtZRgCIAEoCVIHbWFwTmFtZRIzCgh2d19hcnJheRgDIAMoCzIYLmVhbWVfenNfYXBw'
    'LlZpcnR1YWxXYWxsUgd2d0FycmF5');

@$core.Deprecated('Use forbiddenZoneRequestDescriptor instead')
const ForbiddenZoneRequest$json = {
  '1': 'ForbiddenZoneRequest',
  '2': [
    {'1': 'map_name', '3': 1, '4': 1, '5': 9, '10': 'mapName'},
    {'1': 'map_version', '3': 2, '4': 1, '5': 9, '10': 'mapVersion'},
    {
      '1': 'forbidden_zones',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.PolyRegion',
      '10': 'forbiddenZones'
    },
  ],
};

/// Descriptor for `ForbiddenZoneRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List forbiddenZoneRequestDescriptor = $convert.base64Decode(
    'ChRGb3JiaWRkZW5ab25lUmVxdWVzdBIZCghtYXBfbmFtZRgBIAEoCVIHbWFwTmFtZRIfCgttYX'
    'BfdmVyc2lvbhgCIAEoCVIKbWFwVmVyc2lvbhJACg9mb3JiaWRkZW5fem9uZXMYAyADKAsyFy5l'
    'YW1lX3pzX2FwcC5Qb2x5UmVnaW9uUg5mb3JiaWRkZW5ab25lcw==');

@$core.Deprecated('Use obstacleDescriptor instead')
const Obstacle$json = {
  '1': 'Obstacle',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
    {
      '1': 'points',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.Point2D',
      '10': 'points'
    },
  ],
};

/// Descriptor for `Obstacle`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List obstacleDescriptor = $convert.base64Decode(
    'CghPYnN0YWNsZRIOCgJpZBgBIAEoBVICaWQSLAoGcG9pbnRzGAIgAygLMhQuZWFtZV96c19hcH'
    'AuUG9pbnQyRFIGcG9pbnRz');

@$core.Deprecated('Use obstacleRequestDescriptor instead')
const ObstacleRequest$json = {
  '1': 'ObstacleRequest',
  '2': [
    {'1': 'map_name', '3': 1, '4': 1, '5': 9, '10': 'mapName'},
    {'1': 'map_version', '3': 2, '4': 1, '5': 9, '10': 'mapVersion'},
    {
      '1': 'obstacles',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.Obstacle',
      '10': 'obstacles'
    },
  ],
};

/// Descriptor for `ObstacleRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List obstacleRequestDescriptor = $convert.base64Decode(
    'Cg9PYnN0YWNsZVJlcXVlc3QSGQoIbWFwX25hbWUYASABKAlSB21hcE5hbWUSHwoLbWFwX3Zlcn'
    'Npb24YAiABKAlSCm1hcFZlcnNpb24SMwoJb2JzdGFjbGVzGAMgAygLMhUuZWFtZV96c19hcHAu'
    'T2JzdGFjbGVSCW9ic3RhY2xlcw==');

@$core.Deprecated('Use guideTaskCmdDescriptor instead')
const GuideTaskCmd$json = {
  '1': 'GuideTaskCmd',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {
      '1': 'cmd',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.GuideTaskCmd.CMD',
      '10': 'cmd'
    },
    {'1': 'route_name', '3': 3, '4': 1, '5': 9, '10': 'routeName'},
    {'1': 'start_point_index', '3': 4, '4': 1, '5': 5, '10': 'startPointIndex'},
  ],
  '4': [GuideTaskCmd_CMD$json],
};

@$core.Deprecated('Use guideTaskCmdDescriptor instead')
const GuideTaskCmd_CMD$json = {
  '1': 'CMD',
  '2': [
    {'1': 'NONE', '2': 0},
    {'1': 'START', '2': 1},
    {'1': 'END', '2': 2},
    {'1': 'PAUSE', '2': 3},
    {'1': 'RESUME', '2': 4},
  ],
};

/// Descriptor for `GuideTaskCmd`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List guideTaskCmdDescriptor = $convert.base64Decode(
    'CgxHdWlkZVRhc2tDbWQSGwoJc2VuZGVyX2lwGAEgASgJUghzZW5kZXJJcBIvCgNjbWQYAiABKA'
    '4yHS5lYW1lX3pzX2FwcC5HdWlkZVRhc2tDbWQuQ01EUgNjbWQSHQoKcm91dGVfbmFtZRgDIAEo'
    'CVIJcm91dGVOYW1lEioKEXN0YXJ0X3BvaW50X2luZGV4GAQgASgFUg9zdGFydFBvaW50SW5kZX'
    'giOgoDQ01EEggKBE5PTkUQABIJCgVTVEFSVBABEgcKA0VORBACEgkKBVBBVVNFEAMSCgoGUkVT'
    'VU1FEAQ=');

@$core.Deprecated('Use guideTaskStateDescriptor instead')
const GuideTaskState$json = {
  '1': 'GuideTaskState',
  '2': [
    {'1': 'target_id', '3': 1, '4': 1, '5': 5, '10': 'targetId'},
    {
      '1': 'state',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.GuideTaskState.GUIDE_TASK_STATE',
      '10': 'state'
    },
    {'1': 'describe', '3': 3, '4': 1, '5': 9, '10': 'describe'},
  ],
  '4': [GuideTaskState_GUIDE_TASK_STATE$json],
};

@$core.Deprecated('Use guideTaskStateDescriptor instead')
const GuideTaskState_GUIDE_TASK_STATE$json = {
  '1': 'GUIDE_TASK_STATE',
  '2': [
    {'1': 'IDLE', '2': 0},
    {'1': 'RUNNING', '2': 1},
    {'1': 'SUCCEED', '2': 2},
    {'1': 'FAILED', '2': 3},
    {'1': 'PAUSE_SUCCEED', '2': 4},
    {'1': 'PAUSE_FAILED', '2': 5},
    {'1': 'RESUME_SUCCEED', '2': 6},
    {'1': 'RESUME_FAILED', '2': 7},
    {'1': 'END_SUCCEED', '2': 8},
    {'1': 'END_FAILED', '2': 9},
    {'1': 'FAILED_FOR_OBSTACLE', '2': 10},
  ],
};

/// Descriptor for `GuideTaskState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List guideTaskStateDescriptor = $convert.base64Decode(
    'Cg5HdWlkZVRhc2tTdGF0ZRIbCgl0YXJnZXRfaWQYASABKAVSCHRhcmdldElkEkIKBXN0YXRlGA'
    'IgASgOMiwuZWFtZV96c19hcHAuR3VpZGVUYXNrU3RhdGUuR1VJREVfVEFTS19TVEFURVIFc3Rh'
    'dGUSGgoIZGVzY3JpYmUYAyABKAlSCGRlc2NyaWJlIsgBChBHVUlERV9UQVNLX1NUQVRFEggKBE'
    'lETEUQABILCgdSVU5OSU5HEAESCwoHU1VDQ0VFRBACEgoKBkZBSUxFRBADEhEKDVBBVVNFX1NV'
    'Q0NFRUQQBBIQCgxQQVVTRV9GQUlMRUQQBRISCg5SRVNVTUVfU1VDQ0VFRBAGEhEKDVJFU1VNRV'
    '9GQUlMRUQQBxIPCgtFTkRfU1VDQ0VFRBAIEg4KCkVORF9GQUlMRUQQCRIXChNGQUlMRURfRk9S'
    'X09CU1RBQ0xFEAo=');

@$core.Deprecated('Use initialPoseDescriptor instead')
const InitialPose$json = {
  '1': 'InitialPose',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {
      '1': 'pose',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Pose2D',
      '10': 'pose'
    },
  ],
};

/// Descriptor for `InitialPose`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List initialPoseDescriptor = $convert.base64Decode(
    'CgtJbml0aWFsUG9zZRIbCglzZW5kZXJfaXAYASABKAlSCHNlbmRlcklwEicKBHBvc2UYAiABKA'
    'syEy5lYW1lX3pzX2FwcC5Qb3NlMkRSBHBvc2U=');

@$core.Deprecated('Use mappingCmdDescriptor instead')
const MappingCmd$json = {
  '1': 'MappingCmd',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'cmd', '3': 2, '4': 1, '5': 5, '10': 'cmd'},
    {'1': 'cmd_param', '3': 3, '4': 1, '5': 9, '10': 'cmdParam'},
  ],
  '4': [MappingCmd_CMD$json],
};

@$core.Deprecated('Use mappingCmdDescriptor instead')
const MappingCmd_CMD$json = {
  '1': 'CMD',
  '2': [
    {'1': 'NONE', '2': 0},
    {'1': 'MAPPING_MANUAL', '2': 1},
    {'1': 'MAPPING_EXPAND', '2': 2},
    {'1': 'MAPPING_DISCARD', '2': 3},
    {'1': 'SAVE_MAPPING_MANUAL', '2': 4},
    {'1': 'SAVE_MAPPING_EXPAND', '2': 5},
    {'1': 'MAPPING_MANUAL_CRADLE', '2': 6},
  ],
};

/// Descriptor for `MappingCmd`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mappingCmdDescriptor = $convert.base64Decode(
    'CgpNYXBwaW5nQ21kEhsKCXNlbmRlcl9pcBgBIAEoCVIIc2VuZGVySXASEAoDY21kGAIgASgFUg'
    'NjbWQSGwoJY21kX3BhcmFtGAMgASgJUghjbWRQYXJhbSKZAQoDQ01EEggKBE5PTkUQABISCg5N'
    'QVBQSU5HX01BTlVBTBABEhIKDk1BUFBJTkdfRVhQQU5EEAISEwoPTUFQUElOR19ESVNDQVJEEA'
    'MSFwoTU0FWRV9NQVBQSU5HX01BTlVBTBAEEhcKE1NBVkVfTUFQUElOR19FWFBBTkQQBRIZChVN'
    'QVBQSU5HX01BTlVBTF9DUkFETEUQBg==');

@$core.Deprecated('Use mapManagerL1Descriptor instead')
const MapManagerL1$json = {
  '1': 'MapManagerL1',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'cmd', '3': 2, '4': 1, '5': 5, '10': 'cmd'},
    {'1': 'cmd_param1', '3': 3, '4': 1, '5': 9, '10': 'cmdParam1'},
    {'1': 'cmd_param2', '3': 4, '4': 1, '5': 9, '10': 'cmdParam2'},
  ],
  '4': [MapManagerL1_CMD$json],
};

@$core.Deprecated('Use mapManagerL1Descriptor instead')
const MapManagerL1_CMD$json = {
  '1': 'CMD',
  '2': [
    {'1': 'PLACE_HOLD', '2': 0},
    {'1': 'DELETE', '2': 1},
    {'1': 'RENAME', '2': 2},
    {'1': 'SET_DEFAULT', '2': 3},
  ],
};

/// Descriptor for `MapManagerL1`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mapManagerL1Descriptor = $convert.base64Decode(
    'CgxNYXBNYW5hZ2VyTDESGwoJc2VuZGVyX2lwGAEgASgJUghzZW5kZXJJcBIQCgNjbWQYAiABKA'
    'VSA2NtZBIdCgpjbWRfcGFyYW0xGAMgASgJUgljbWRQYXJhbTESHQoKY21kX3BhcmFtMhgEIAEo'
    'CVIJY21kUGFyYW0yIj4KA0NNRBIOCgpQTEFDRV9IT0xEEAASCgoGREVMRVRFEAESCgoGUkVOQU'
    '1FEAISDwoLU0VUX0RFRkFVTFQQAw==');

@$core.Deprecated('Use mapManagerL2Descriptor instead')
const MapManagerL2$json = {
  '1': 'MapManagerL2',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'cmd', '3': 2, '4': 1, '5': 5, '10': 'cmd'},
    {'1': 'folder_l1', '3': 3, '4': 1, '5': 9, '10': 'folderL1'},
    {'1': 'folder_l2', '3': 4, '4': 1, '5': 9, '10': 'folderL2'},
  ],
  '4': [MapManagerL2_CMD$json],
};

@$core.Deprecated('Use mapManagerL2Descriptor instead')
const MapManagerL2_CMD$json = {
  '1': 'CMD',
  '2': [
    {'1': 'PLACE_HOLD', '2': 0},
    {'1': 'GET_MAP_LIST', '2': 1},
    {'1': 'DELETE', '2': 2},
    {'1': 'ENABLE', '2': 3},
  ],
};

/// Descriptor for `MapManagerL2`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mapManagerL2Descriptor = $convert.base64Decode(
    'CgxNYXBNYW5hZ2VyTDISGwoJc2VuZGVyX2lwGAEgASgJUghzZW5kZXJJcBIQCgNjbWQYAiABKA'
    'VSA2NtZBIbCglmb2xkZXJfbDEYAyABKAlSCGZvbGRlckwxEhsKCWZvbGRlcl9sMhgEIAEoCVII'
    'Zm9sZGVyTDIiPwoDQ01EEg4KClBMQUNFX0hPTEQQABIQCgxHRVRfTUFQX0xJU1QQARIKCgZERU'
    'xFVEUQAhIKCgZFTkFCTEUQAw==');

@$core.Deprecated('Use mapManagerL2ResultDescriptor instead')
const MapManagerL2Result$json = {
  '1': 'MapManagerL2Result',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 7, '10': 'code'},
    {'1': 'message', '3': 2, '4': 1, '5': 9, '10': 'message'},
    {'1': 'enable_map', '3': 3, '4': 1, '5': 9, '10': 'enableMap'},
    {'1': 'map_list', '3': 4, '4': 3, '5': 9, '10': 'mapList'},
  ],
};

/// Descriptor for `MapManagerL2Result`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mapManagerL2ResultDescriptor = $convert.base64Decode(
    'ChJNYXBNYW5hZ2VyTDJSZXN1bHQSEgoEY29kZRgBIAEoB1IEY29kZRIYCgdtZXNzYWdlGAIgAS'
    'gJUgdtZXNzYWdlEh0KCmVuYWJsZV9tYXAYAyABKAlSCWVuYWJsZU1hcBIZCghtYXBfbGlzdBgE'
    'IAMoCVIHbWFwTGlzdA==');

@$core.Deprecated('Use baseMsgBoolDescriptor instead')
const BaseMsgBool$json = {
  '1': 'BaseMsgBool',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'data', '3': 2, '4': 1, '5': 8, '10': 'data'},
  ],
};

/// Descriptor for `BaseMsgBool`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List baseMsgBoolDescriptor = $convert.base64Decode(
    'CgtCYXNlTXNnQm9vbBIbCglzZW5kZXJfaXAYASABKAlSCHNlbmRlcklwEhIKBGRhdGEYAiABKA'
    'hSBGRhdGE=');

@$core.Deprecated('Use baseMsgStringDescriptor instead')
const BaseMsgString$json = {
  '1': 'BaseMsgString',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'data', '3': 2, '4': 1, '5': 9, '10': 'data'},
  ],
};

/// Descriptor for `BaseMsgString`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List baseMsgStringDescriptor = $convert.base64Decode(
    'Cg1CYXNlTXNnU3RyaW5nEhsKCXNlbmRlcl9pcBgBIAEoCVIIc2VuZGVySXASEgoEZGF0YRgCIA'
    'EoCVIEZGF0YQ==');

@$core.Deprecated('Use faceRegisterStatusDescriptor instead')
const FaceRegisterStatus$json = {
  '1': 'FaceRegisterStatus',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'success', '3': 2, '4': 1, '5': 8, '10': 'success'},
    {'1': 'suggest', '3': 3, '4': 1, '5': 9, '10': 'suggest'},
    {'1': 'image_data', '3': 4, '4': 1, '5': 12, '10': 'imageData'},
  ],
};

/// Descriptor for `FaceRegisterStatus`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List faceRegisterStatusDescriptor = $convert.base64Decode(
    'ChJGYWNlUmVnaXN0ZXJTdGF0dXMSGwoJc2VuZGVyX2lwGAEgASgJUghzZW5kZXJJcBIYCgdzdW'
    'NjZXNzGAIgASgIUgdzdWNjZXNzEhgKB3N1Z2dlc3QYAyABKAlSB3N1Z2dlc3QSHQoKaW1hZ2Vf'
    'ZGF0YRgEIAEoDFIJaW1hZ2VEYXRh');

@$core.Deprecated('Use faceRegisterCmdDescriptor instead')
const FaceRegisterCmd$json = {
  '1': 'FaceRegisterCmd',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'cmd', '3': 2, '4': 1, '5': 5, '10': 'cmd'},
    {'1': 'user_name', '3': 3, '4': 1, '5': 9, '10': 'userName'},
    {'1': 'rename_user_name', '3': 4, '4': 1, '5': 9, '10': 'renameUserName'},
  ],
  '4': [FaceRegisterCmd_CMD$json],
};

@$core.Deprecated('Use faceRegisterCmdDescriptor instead')
const FaceRegisterCmd_CMD$json = {
  '1': 'CMD',
  '2': [
    {'1': 'START_REGISTER', '2': 0},
    {'1': 'EXIT_REGISTER', '2': 1},
    {'1': 'CONFIRM_REGISTER', '2': 2},
    {'1': 'CANCEL_REGISTER', '2': 3},
    {'1': 'RE_REGISTER_IMAGE', '2': 4},
    {'1': 'RE_REGISTER_USER', '2': 5},
    {'1': 'DELETE_USER', '2': 6},
    {'1': 'DELETE_STRANGER', '2': 7},
    {'1': 'MOVE_TO_WHITELIST', '2': 8},
    {'1': 'MOVE_TO_BLACKLIST', '2': 9},
    {'1': 'RENAME_USER_NAME', '2': 10},
  ],
};

/// Descriptor for `FaceRegisterCmd`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List faceRegisterCmdDescriptor = $convert.base64Decode(
    'Cg9GYWNlUmVnaXN0ZXJDbWQSGwoJc2VuZGVyX2lwGAEgASgJUghzZW5kZXJJcBIQCgNjbWQYAi'
    'ABKAVSA2NtZBIbCgl1c2VyX25hbWUYAyABKAlSCHVzZXJOYW1lEigKEHJlbmFtZV91c2VyX25h'
    'bWUYBCABKAlSDnJlbmFtZVVzZXJOYW1lIu4BCgNDTUQSEgoOU1RBUlRfUkVHSVNURVIQABIRCg'
    '1FWElUX1JFR0lTVEVSEAESFAoQQ09ORklSTV9SRUdJU1RFUhACEhMKD0NBTkNFTF9SRUdJU1RF'
    'UhADEhUKEVJFX1JFR0lTVEVSX0lNQUdFEAQSFAoQUkVfUkVHSVNURVJfVVNFUhAFEg8KC0RFTE'
    'VURV9VU0VSEAYSEwoPREVMRVRFX1NUUkFOR0VSEAcSFQoRTU9WRV9UT19XSElURUxJU1QQCBIV'
    'ChFNT1ZFX1RPX0JMQUNLTElTVBAJEhQKEFJFTkFNRV9VU0VSX05BTUUQCg==');

@$core.Deprecated('Use userListDescriptor instead')
const UserList$json = {
  '1': 'UserList',
  '2': [
    {
      '1': 'white_list',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.User',
      '10': 'whiteList'
    },
    {
      '1': 'black_list',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.User',
      '10': 'blackList'
    },
  ],
};

/// Descriptor for `UserList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userListDescriptor = $convert.base64Decode(
    'CghVc2VyTGlzdBIwCgp3aGl0ZV9saXN0GAEgAygLMhEuZWFtZV96c19hcHAuVXNlclIJd2hpdG'
    'VMaXN0EjAKCmJsYWNrX2xpc3QYAiADKAsyES5lYW1lX3pzX2FwcC5Vc2VyUglibGFja0xpc3Q=');

@$core.Deprecated('Use userDescriptor instead')
const User$json = {
  '1': 'User',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'face_image', '3': 2, '4': 1, '5': 12, '10': 'faceImage'},
  ],
};

/// Descriptor for `User`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userDescriptor = $convert.base64Decode(
    'CgRVc2VyEhIKBG5hbWUYASABKAlSBG5hbWUSHQoKZmFjZV9pbWFnZRgCIAEoDFIJZmFjZUltYW'
    'dl');

@$core.Deprecated('Use deviceSNDescriptor instead')
const DeviceSN$json = {
  '1': 'DeviceSN',
  '2': [
    {'1': 'sn', '3': 1, '4': 1, '5': 9, '10': 'sn'},
  ],
};

/// Descriptor for `DeviceSN`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deviceSNDescriptor =
    $convert.base64Decode('CghEZXZpY2VTThIOCgJzbhgBIAEoCVICc24=');

@$core.Deprecated('Use setTimeZoneDescriptor instead')
const SetTimeZone$json = {
  '1': 'SetTimeZone',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'time_zone', '3': 2, '4': 1, '5': 9, '10': 'timeZone'},
  ],
};

/// Descriptor for `SetTimeZone`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setTimeZoneDescriptor = $convert.base64Decode(
    'CgtTZXRUaW1lWm9uZRIbCglzZW5kZXJfaXAYASABKAlSCHNlbmRlcklwEhsKCXRpbWVfem9uZR'
    'gCIAEoCVIIdGltZVpvbmU=');

@$core.Deprecated('Use savedWifiListDescriptor instead')
const SavedWifiList$json = {
  '1': 'SavedWifiList',
  '2': [
    {'1': 'ssid', '3': 1, '4': 3, '5': 9, '10': 'ssid'},
  ],
};

/// Descriptor for `SavedWifiList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List savedWifiListDescriptor =
    $convert.base64Decode('Cg1TYXZlZFdpZmlMaXN0EhIKBHNzaWQYASADKAlSBHNzaWQ=');

@$core.Deprecated('Use abnormalInfoDescriptor instead')
const AbnormalInfo$json = {
  '1': 'AbnormalInfo',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 5, '10': 'code'},
    {'1': 'describe', '3': 2, '4': 1, '5': 9, '10': 'describe'},
  ],
};

/// Descriptor for `AbnormalInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List abnormalInfoDescriptor = $convert.base64Decode(
    'CgxBYm5vcm1hbEluZm8SEgoEY29kZRgBIAEoBVIEY29kZRIaCghkZXNjcmliZRgCIAEoCVIIZG'
    'VzY3JpYmU=');

@$core.Deprecated('Use majorAlarmDescriptor instead')
const MajorAlarm$json = {
  '1': 'MajorAlarm',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 5, '10': 'code'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'describe', '3': 3, '4': 1, '5': 9, '10': 'describe'},
  ],
};

/// Descriptor for `MajorAlarm`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List majorAlarmDescriptor = $convert.base64Decode(
    'CgpNYWpvckFsYXJtEhIKBGNvZGUYASABKAVSBGNvZGUSEgoEbmFtZRgCIAEoCVIEbmFtZRIaCg'
    'hkZXNjcmliZRgDIAEoCVIIZGVzY3JpYmU=');

@$core.Deprecated('Use tTSStateDescriptor instead')
const TTSState$json = {
  '1': 'TTSState',
  '2': [
    {'1': 'tts_id', '3': 1, '4': 1, '5': 9, '10': 'ttsId'},
    {
      '1': 'tts_status',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.TTSState.Status',
      '10': 'ttsStatus'
    },
    {'1': 'has_duration', '3': 3, '4': 1, '5': 8, '10': 'hasDuration'},
  ],
  '4': [TTSState_Status$json],
};

@$core.Deprecated('Use tTSStateDescriptor instead')
const TTSState_Status$json = {
  '1': 'Status',
  '2': [
    {'1': 'IDLE', '2': 0},
    {'1': 'RUNNING', '2': 1},
  ],
};

/// Descriptor for `TTSState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tTSStateDescriptor = $convert.base64Decode(
    'CghUVFNTdGF0ZRIVCgZ0dHNfaWQYASABKAlSBXR0c0lkEjsKCnR0c19zdGF0dXMYAiABKA4yHC'
    '5lYW1lX3pzX2FwcC5UVFNTdGF0ZS5TdGF0dXNSCXR0c1N0YXR1cxIhCgxoYXNfZHVyYXRpb24Y'
    'AyABKAhSC2hhc0R1cmF0aW9uIh8KBlN0YXR1cxIICgRJRExFEAASCwoHUlVOTklORxAB');

@$core.Deprecated('Use robotStateDescriptor instead')
const RobotState$json = {
  '1': 'RobotState',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {
      '1': 'wifi_signal_strength',
      '3': 2,
      '4': 1,
      '5': 5,
      '10': 'wifiSignalStrength'
    },
    {
      '1': 'battery_state',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.BatteryState',
      '10': 'batteryState'
    },
    {
      '1': 'robot_pose',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Pose2D',
      '10': 'robotPose'
    },
    {
      '1': 'robot_mode',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.CheckoutMode_request.Mode',
      '10': 'robotMode'
    },
    {
      '1': 'avoidance_obstacle_on',
      '3': 6,
      '4': 1,
      '5': 8,
      '10': 'avoidanceObstacleOn'
    },
    {
      '1': 'abnormal_info',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.AbnormalInfo',
      '10': 'abnormalInfo'
    },
    {'1': 'ota_upgrading', '3': 10, '4': 1, '5': 8, '10': 'otaUpgrading'},
    {
      '1': 'localization_succeed',
      '3': 11,
      '4': 1,
      '5': 8,
      '10': 'localizationSucceed'
    },
    {
      '1': 'robot_selftest_finish',
      '3': 12,
      '4': 1,
      '5': 8,
      '10': 'robotSelftestFinish'
    },
    {'1': 'order_id', '3': 13, '4': 1, '5': 7, '10': 'orderId'},
    {'1': 'gait_id', '3': 14, '4': 1, '5': 7, '10': 'gaitId'},
    {
      '1': 'major_alarm',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.MajorAlarm',
      '10': 'majorAlarm'
    },
    {'1': 'is_mapping', '3': 16, '4': 1, '5': 8, '10': 'isMapping'},
    {
      '1': 'tts_state',
      '3': 18,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.TTSState',
      '10': 'ttsState'
    },
  ],
  '9': [
    {'1': 8, '2': 9},
    {'1': 9, '2': 10},
  ],
};

/// Descriptor for `RobotState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List robotStateDescriptor = $convert.base64Decode(
    'CgpSb2JvdFN0YXRlEhsKCXNlbmRlcl9pcBgBIAEoCVIIc2VuZGVySXASMAoUd2lmaV9zaWduYW'
    'xfc3RyZW5ndGgYAiABKAVSEndpZmlTaWduYWxTdHJlbmd0aBI+Cg1iYXR0ZXJ5X3N0YXRlGAMg'
    'ASgLMhkuZWFtZV96c19hcHAuQmF0dGVyeVN0YXRlUgxiYXR0ZXJ5U3RhdGUSMgoKcm9ib3RfcG'
    '9zZRgEIAEoCzITLmVhbWVfenNfYXBwLlBvc2UyRFIJcm9ib3RQb3NlEkUKCnJvYm90X21vZGUY'
    'BSABKA4yJi5lYW1lX3pzX2FwcC5DaGVja291dE1vZGVfcmVxdWVzdC5Nb2RlUglyb2JvdE1vZG'
    'USMgoVYXZvaWRhbmNlX29ic3RhY2xlX29uGAYgASgIUhNhdm9pZGFuY2VPYnN0YWNsZU9uEj4K'
    'DWFibm9ybWFsX2luZm8YByADKAsyGS5lYW1lX3pzX2FwcC5BYm5vcm1hbEluZm9SDGFibm9ybW'
    'FsSW5mbxIjCg1vdGFfdXBncmFkaW5nGAogASgIUgxvdGFVcGdyYWRpbmcSMQoUbG9jYWxpemF0'
    'aW9uX3N1Y2NlZWQYCyABKAhSE2xvY2FsaXphdGlvblN1Y2NlZWQSMgoVcm9ib3Rfc2VsZnRlc3'
    'RfZmluaXNoGAwgASgIUhNyb2JvdFNlbGZ0ZXN0RmluaXNoEhkKCG9yZGVyX2lkGA0gASgHUgdv'
    'cmRlcklkEhcKB2dhaXRfaWQYDiABKAdSBmdhaXRJZBI4CgttYWpvcl9hbGFybRgPIAEoCzIXLm'
    'VhbWVfenNfYXBwLk1ham9yQWxhcm1SCm1ham9yQWxhcm0SHQoKaXNfbWFwcGluZxgQIAEoCFIJ'
    'aXNNYXBwaW5nEjIKCXR0c19zdGF0ZRgSIAEoCzIVLmVhbWVfenNfYXBwLlRUU1N0YXRlUgh0dH'
    'NTdGF0ZUoECAgQCUoECAkQCg==');

@$core.Deprecated('Use oneSavedWifiDescriptor instead')
const OneSavedWifi$json = {
  '1': 'OneSavedWifi',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'ssid', '3': 2, '4': 1, '5': 9, '10': 'ssid'},
  ],
};

/// Descriptor for `OneSavedWifi`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List oneSavedWifiDescriptor = $convert.base64Decode(
    'CgxPbmVTYXZlZFdpZmkSGwoJc2VuZGVyX2lwGAEgASgJUghzZW5kZXJJcBISCgRzc2lkGAIgAS'
    'gJUgRzc2lk');

@$core.Deprecated('Use otaTypeDescriptor instead')
const OtaType$json = {
  '1': 'OtaType',
  '2': [
    {'1': 'ota_type', '3': 1, '4': 1, '5': 5, '10': 'otaType'},
  ],
  '4': [OtaType_OTA_TYPE$json],
};

@$core.Deprecated('Use otaTypeDescriptor instead')
const OtaType_OTA_TYPE$json = {
  '1': 'OTA_TYPE',
  '2': [
    {'1': 'OTA_MANUAL', '2': 0},
    {'1': 'OTA_AUTO', '2': 1},
  ],
};

/// Descriptor for `OtaType`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List otaTypeDescriptor = $convert.base64Decode(
    'CgdPdGFUeXBlEhkKCG90YV90eXBlGAEgASgFUgdvdGFUeXBlIigKCE9UQV9UWVBFEg4KCk9UQV'
    '9NQU5VQUwQABIMCghPVEFfQVVUTxAB');

@$core.Deprecated('Use adAudioItemDescriptor instead')
const AdAudioItem$json = {
  '1': 'AdAudioItem',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
};

/// Descriptor for `AdAudioItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List adAudioItemDescriptor = $convert.base64Decode(
    'CgtBZEF1ZGlvSXRlbRIOCgJpZBgBIAEoCVICaWQSFAoFdmFsdWUYAiABKAlSBXZhbHVl');

@$core.Deprecated('Use skillAudioItemDescriptor instead')
const SkillAudioItem$json = {
  '1': 'SkillAudioItem',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
    {'1': 'order_id', '3': 3, '4': 1, '5': 7, '10': 'orderId'},
  ],
};

/// Descriptor for `SkillAudioItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List skillAudioItemDescriptor = $convert.base64Decode(
    'Cg5Ta2lsbEF1ZGlvSXRlbRIOCgJpZBgBIAEoCVICaWQSFAoFdmFsdWUYAiABKAlSBXZhbHVlEh'
    'kKCG9yZGVyX2lkGAMgASgHUgdvcmRlcklk');

@$core.Deprecated('Use customAudioDescriptor instead')
const CustomAudio$json = {
  '1': 'CustomAudio',
  '2': [
    {'1': 'op_type', '3': 1, '4': 1, '5': 5, '10': 'opType'},
    {
      '1': 'adContents',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.AdAudioItem',
      '10': 'adContents'
    },
    {
      '1': 'skillContents',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.SkillAudioItem',
      '10': 'skillContents'
    },
  ],
  '4': [CustomAudio_OPType$json],
};

@$core.Deprecated('Use customAudioDescriptor instead')
const CustomAudio_OPType$json = {
  '1': 'OPType',
  '2': [
    {'1': 'NONE', '2': 0},
    {'1': 'ADD', '2': 1},
    {'1': 'DEL', '2': 2},
    {'1': 'MOD', '2': 3},
  ],
};

/// Descriptor for `CustomAudio`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List customAudioDescriptor = $convert.base64Decode(
    'CgtDdXN0b21BdWRpbxIXCgdvcF90eXBlGAEgASgFUgZvcFR5cGUSOAoKYWRDb250ZW50cxgCIA'
    'MoCzIYLmVhbWVfenNfYXBwLkFkQXVkaW9JdGVtUgphZENvbnRlbnRzEkEKDXNraWxsQ29udGVu'
    'dHMYAyADKAsyGy5lYW1lX3pzX2FwcC5Ta2lsbEF1ZGlvSXRlbVINc2tpbGxDb250ZW50cyItCg'
    'ZPUFR5cGUSCAoETk9ORRAAEgcKA0FERBABEgcKA0RFTBACEgcKA01PRBAD');

@$core.Deprecated('Use setOtaTypeReqDescriptor instead')
const SetOtaTypeReq$json = {
  '1': 'SetOtaTypeReq',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {
      '1': 'ota_type',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.OtaType',
      '10': 'otaType'
    },
  ],
};

/// Descriptor for `SetOtaTypeReq`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setOtaTypeReqDescriptor = $convert.base64Decode(
    'Cg1TZXRPdGFUeXBlUmVxEhsKCXNlbmRlcl9pcBgBIAEoCVIIc2VuZGVySXASLwoIb3RhX3R5cG'
    'UYAiABKAsyFC5lYW1lX3pzX2FwcC5PdGFUeXBlUgdvdGFUeXBl');

@$core.Deprecated('Use getOtaTypeResDescriptor instead')
const GetOtaTypeRes$json = {
  '1': 'GetOtaTypeRes',
  '2': [
    {
      '1': 'ota_type',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.OtaType',
      '10': 'otaType'
    },
    {
      '1': 'result',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
  ],
};

/// Descriptor for `GetOtaTypeRes`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getOtaTypeResDescriptor = $convert.base64Decode(
    'Cg1HZXRPdGFUeXBlUmVzEi8KCG90YV90eXBlGAEgASgLMhQuZWFtZV96c19hcHAuT3RhVHlwZV'
    'IHb3RhVHlwZRIrCgZyZXN1bHQYAiABKAsyEy5lYW1lX3pzX2FwcC5SZXN1bHRSBnJlc3VsdA==');

@$core.Deprecated('Use checkUpdateDescriptor instead')
const CheckUpdate$json = {
  '1': 'CheckUpdate',
  '2': [
    {'1': 'dev_sn', '3': 1, '4': 1, '5': 9, '10': 'devSn'},
    {'1': 'current_version', '3': 2, '4': 1, '5': 9, '10': 'currentVersion'},
    {
      '1': 'result',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
  ],
};

/// Descriptor for `CheckUpdate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List checkUpdateDescriptor = $convert.base64Decode(
    'CgtDaGVja1VwZGF0ZRIVCgZkZXZfc24YASABKAlSBWRldlNuEicKD2N1cnJlbnRfdmVyc2lvbh'
    'gCIAEoCVIOY3VycmVudFZlcnNpb24SKwoGcmVzdWx0GAMgASgLMhMuZWFtZV96c19hcHAuUmVz'
    'dWx0UgZyZXN1bHQ=');

@$core.Deprecated('Use otaRequestDescriptor instead')
const OtaRequest$json = {
  '1': 'OtaRequest',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'url', '3': 2, '4': 1, '5': 9, '10': 'url'},
    {'1': 'new_version', '3': 3, '4': 1, '5': 9, '10': 'newVersion'},
  ],
};

/// Descriptor for `OtaRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List otaRequestDescriptor = $convert.base64Decode(
    'CgpPdGFSZXF1ZXN0EhsKCXNlbmRlcl9pcBgBIAEoCVIIc2VuZGVySXASEAoDdXJsGAIgASgJUg'
    'N1cmwSHwoLbmV3X3ZlcnNpb24YAyABKAlSCm5ld1ZlcnNpb24=');

@$core.Deprecated('Use updateStateDescriptor instead')
const UpdateState$json = {
  '1': 'UpdateState',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'pkg_total', '3': 2, '4': 1, '5': 5, '10': 'pkgTotal'},
    {'1': 'pkg_current', '3': 3, '4': 1, '5': 5, '10': 'pkgCurrent'},
    {'1': 'ota_state', '3': 4, '4': 1, '5': 5, '10': 'otaState'},
    {
      '1': 'download_progress',
      '3': 5,
      '4': 1,
      '5': 5,
      '10': 'downloadProgress'
    },
    {'1': 'ota_state_details', '3': 6, '4': 1, '5': 9, '10': 'otaStateDetails'},
  ],
  '4': [UpdateState_OTA_STATE$json],
};

@$core.Deprecated('Use updateStateDescriptor instead')
const UpdateState_OTA_STATE$json = {
  '1': 'OTA_STATE',
  '2': [
    {'1': 'OTA_IDLE', '2': 0},
    {'1': 'OTA_PREPARE', '2': 1},
    {'1': 'OTA_DOWNLOAD_START', '2': 2},
    {'1': 'OTA_DOWNLOAD_SUCCESS', '2': 3},
    {'1': 'OTA_UPDATING', '2': 4},
    {'1': 'OTA_SUCCESS', '2': 5},
    {'1': 'OTA_FAIL', '2': 6},
  ],
};

/// Descriptor for `UpdateState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateStateDescriptor = $convert.base64Decode(
    'CgtVcGRhdGVTdGF0ZRIbCglzZW5kZXJfaXAYASABKAlSCHNlbmRlcklwEhsKCXBrZ190b3RhbB'
    'gCIAEoBVIIcGtnVG90YWwSHwoLcGtnX2N1cnJlbnQYAyABKAVSCnBrZ0N1cnJlbnQSGwoJb3Rh'
    'X3N0YXRlGAQgASgFUghvdGFTdGF0ZRIrChFkb3dubG9hZF9wcm9ncmVzcxgFIAEoBVIQZG93bm'
    'xvYWRQcm9ncmVzcxIqChFvdGFfc3RhdGVfZGV0YWlscxgGIAEoCVIPb3RhU3RhdGVEZXRhaWxz'
    'Io0BCglPVEFfU1RBVEUSDAoIT1RBX0lETEUQABIPCgtPVEFfUFJFUEFSRRABEhYKEk9UQV9ET1'
    'dOTE9BRF9TVEFSVBACEhgKFE9UQV9ET1dOTE9BRF9TVUNDRVNTEAMSEAoMT1RBX1VQREFUSU5H'
    'EAQSDwoLT1RBX1NVQ0NFU1MQBRIMCghPVEFfRkFJTBAG');

@$core.Deprecated('Use scratchCodeDescriptor instead')
const ScratchCode$json = {
  '1': 'ScratchCode',
  '2': [
    {'1': 'vp_task_id', '3': 1, '4': 1, '5': 9, '10': 'vpTaskId'},
    {'1': 'code', '3': 2, '4': 1, '5': 9, '10': 'code'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
  ],
};

/// Descriptor for `ScratchCode`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List scratchCodeDescriptor = $convert.base64Decode(
    'CgtTY3JhdGNoQ29kZRIcCgp2cF90YXNrX2lkGAEgASgJUgh2cFRhc2tJZBISCgRjb2RlGAIgAS'
    'gJUgRjb2RlEhIKBG5hbWUYAyABKAlSBG5hbWU=');

@$core.Deprecated('Use scracthStopReuqestDescriptor instead')
const ScracthStopReuqest$json = {
  '1': 'ScracthStopReuqest',
  '2': [
    {'1': 'vp_task_id', '3': 1, '4': 1, '5': 9, '10': 'vpTaskId'},
  ],
};

/// Descriptor for `ScracthStopReuqest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List scracthStopReuqestDescriptor =
    $convert.base64Decode(
        'ChJTY3JhY3RoU3RvcFJldXFlc3QSHAoKdnBfdGFza19pZBgBIAEoCVIIdnBUYXNrSWQ=');

@$core.Deprecated('Use scratchRunRequestDescriptor instead')
const ScratchRunRequest$json = {
  '1': 'ScratchRunRequest',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {
      '1': 'code',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.ScratchCode',
      '10': 'code'
    },
    {'1': 'schdule_time', '3': 3, '4': 1, '5': 9, '10': 'schduleTime'},
    {
      '1': 'schdule_type',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.ScratchRunRequest.ScratchRunScheudleType',
      '10': 'schduleType'
    },
  ],
  '4': [ScratchRunRequest_ScratchRunScheudleType$json],
};

@$core.Deprecated('Use scratchRunRequestDescriptor instead')
const ScratchRunRequest_ScratchRunScheudleType$json = {
  '1': 'ScratchRunScheudleType',
  '2': [
    {'1': 'ONCE', '2': 0},
    {'1': 'REPEAT_EVERY_DAY', '2': 1},
    {'1': 'NOW', '2': 2},
  ],
};

/// Descriptor for `ScratchRunRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List scratchRunRequestDescriptor = $convert.base64Decode(
    'ChFTY3JhdGNoUnVuUmVxdWVzdBIbCglzZW5kZXJfaXAYASABKAlSCHNlbmRlcklwEiwKBGNvZG'
    'UYAiABKAsyGC5lYW1lX3pzX2FwcC5TY3JhdGNoQ29kZVIEY29kZRIhCgxzY2hkdWxlX3RpbWUY'
    'AyABKAlSC3NjaGR1bGVUaW1lElgKDHNjaGR1bGVfdHlwZRgEIAEoDjI1LmVhbWVfenNfYXBwLl'
    'NjcmF0Y2hSdW5SZXF1ZXN0LlNjcmF0Y2hSdW5TY2hldWRsZVR5cGVSC3NjaGR1bGVUeXBlIkEK'
    'FlNjcmF0Y2hSdW5TY2hldWRsZVR5cGUSCAoET05DRRAAEhQKEFJFUEVBVF9FVkVSWV9EQVkQAR'
    'IHCgNOT1cQAg==');

@$core.Deprecated('Use scratchRuningStatusDescriptor instead')
const ScratchRuningStatus$json = {
  '1': 'ScratchRuningStatus',
  '2': [
    {
      '1': 'status',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.ScratchRuningStatus.ScratchRunStatus',
      '10': 'status'
    },
    {
      '1': 'code',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.ScratchCode',
      '10': 'code'
    },
  ],
  '4': [ScratchRuningStatus_ScratchRunStatus$json],
};

@$core.Deprecated('Use scratchRuningStatusDescriptor instead')
const ScratchRuningStatus_ScratchRunStatus$json = {
  '1': 'ScratchRunStatus',
  '2': [
    {'1': 'IDLE', '2': 0},
    {'1': 'RUNNING', '2': 1},
    {'1': 'ERROR', '2': 3},
  ],
};

/// Descriptor for `ScratchRuningStatus`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List scratchRuningStatusDescriptor = $convert.base64Decode(
    'ChNTY3JhdGNoUnVuaW5nU3RhdHVzEkkKBnN0YXR1cxgBIAEoDjIxLmVhbWVfenNfYXBwLlNjcm'
    'F0Y2hSdW5pbmdTdGF0dXMuU2NyYXRjaFJ1blN0YXR1c1IGc3RhdHVzEiwKBGNvZGUYAiABKAsy'
    'GC5lYW1lX3pzX2FwcC5TY3JhdGNoQ29kZVIEY29kZSI0ChBTY3JhdGNoUnVuU3RhdHVzEggKBE'
    'lETEUQABILCgdSVU5OSU5HEAESCQoFRVJST1IQAw==');

@$core.Deprecated('Use deleteMediaFileDescriptor instead')
const DeleteMediaFile$json = {
  '1': 'DeleteMediaFile',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'media_file_type', '3': 2, '4': 1, '5': 5, '10': 'mediaFileType'},
    {'1': 'media_file_name', '3': 3, '4': 3, '5': 9, '10': 'mediaFileName'},
  ],
};

/// Descriptor for `DeleteMediaFile`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteMediaFileDescriptor = $convert.base64Decode(
    'Cg9EZWxldGVNZWRpYUZpbGUSGwoJc2VuZGVyX2lwGAEgASgJUghzZW5kZXJJcBImCg9tZWRpYV'
    '9maWxlX3R5cGUYAiABKAVSDW1lZGlhRmlsZVR5cGUSJgoPbWVkaWFfZmlsZV9uYW1lGAMgAygJ'
    'Ug1tZWRpYUZpbGVOYW1l');

@$core.Deprecated('Use calibrationStateDescriptor instead')
const CalibrationState$json = {
  '1': 'CalibrationState',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {
      '1': 'state',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.CalibrationState.State',
      '10': 'state'
    },
    {'1': 'message', '3': 3, '4': 1, '5': 9, '10': 'message'},
  ],
  '4': [CalibrationState_State$json],
};

@$core.Deprecated('Use calibrationStateDescriptor instead')
const CalibrationState_State$json = {
  '1': 'State',
  '2': [
    {'1': 'CALIBRATING', '2': 0},
    {'1': 'SUCCESS', '2': 1},
    {'1': 'FAILED', '2': 2},
  ],
};

/// Descriptor for `CalibrationState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List calibrationStateDescriptor = $convert.base64Decode(
    'ChBDYWxpYnJhdGlvblN0YXRlEhsKCXNlbmRlcl9pcBgBIAEoCVIIc2VuZGVySXASOQoFc3RhdG'
    'UYAiABKA4yIy5lYW1lX3pzX2FwcC5DYWxpYnJhdGlvblN0YXRlLlN0YXRlUgVzdGF0ZRIYCgdt'
    'ZXNzYWdlGAMgASgJUgdtZXNzYWdlIjEKBVN0YXRlEg8KC0NBTElCUkFUSU5HEAASCwoHU1VDQ0'
    'VTUxABEgoKBkZBSUxFRBAC');

@$core.Deprecated('Use mocapCmdDescriptor instead')
const MocapCmd$json = {
  '1': 'MocapCmd',
  '2': [
    {
      '1': 'mocap_cmd',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.MocapCmd.MOCAP_CMD',
      '10': 'mocapCmd'
    },
    {'1': 'mocap_ip', '3': 2, '4': 1, '5': 9, '10': 'mocapIp'},
  ],
  '4': [MocapCmd_MOCAP_CMD$json],
};

@$core.Deprecated('Use mocapCmdDescriptor instead')
const MocapCmd_MOCAP_CMD$json = {
  '1': 'MOCAP_CMD',
  '2': [
    {'1': 'NONE', '2': 0},
    {'1': 'START', '2': 1},
    {'1': 'STOP', '2': 2},
  ],
};

/// Descriptor for `MocapCmd`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mocapCmdDescriptor = $convert.base64Decode(
    'CghNb2NhcENtZBI8Cgltb2NhcF9jbWQYASABKA4yHy5lYW1lX3pzX2FwcC5Nb2NhcENtZC5NT0'
    'NBUF9DTURSCG1vY2FwQ21kEhkKCG1vY2FwX2lwGAIgASgJUgdtb2NhcElwIioKCU1PQ0FQX0NN'
    'RBIICgROT05FEAASCQoFU1RBUlQQARIICgRTVE9QEAI=');

@$core.Deprecated('Use mocapStateDescriptor instead')
const MocapState$json = {
  '1': 'MocapState',
  '2': [
    {'1': 'state', '3': 1, '4': 1, '5': 5, '10': 'state'},
    {'1': 'describe', '3': 2, '4': 1, '5': 9, '10': 'describe'},
  ],
  '4': [MocapState_MOCAP_STATE$json],
};

@$core.Deprecated('Use mocapStateDescriptor instead')
const MocapState_MOCAP_STATE$json = {
  '1': 'MOCAP_STATE',
  '2': [
    {'1': 'IDLE', '2': 0},
    {'1': 'RUNNING', '2': 1},
    {'1': 'SUCCEED', '2': 2},
    {'1': 'FAILED', '2': 3},
  ],
};

/// Descriptor for `MocapState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mocapStateDescriptor = $convert.base64Decode(
    'CgpNb2NhcFN0YXRlEhQKBXN0YXRlGAEgASgFUgVzdGF0ZRIaCghkZXNjcmliZRgCIAEoCVIIZG'
    'VzY3JpYmUiPQoLTU9DQVBfU1RBVEUSCAoESURMRRAAEgsKB1JVTk5JTkcQARILCgdTVUNDRUVE'
    'EAISCgoGRkFJTEVEEAM=');

@$core.Deprecated('Use versionNumDescriptor instead')
const VersionNum$json = {
  '1': 'VersionNum',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {'1': 'num', '3': 2, '4': 1, '5': 5, '10': 'num'},
  ],
};

/// Descriptor for `VersionNum`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List versionNumDescriptor = $convert.base64Decode(
    'CgpWZXJzaW9uTnVtEisKBnJlc3VsdBgBIAEoCzITLmVhbWVfenNfYXBwLlJlc3VsdFIGcmVzdW'
    'x0EhAKA251bRgCIAEoBVIDbnVt');

@$core.Deprecated('Use guideActionEntityDescriptor instead')
const GuideActionEntity$json = {
  '1': 'GuideActionEntity',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 7, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'play_duration', '3': 3, '4': 1, '5': 5, '10': 'playDuration'},
    {'1': 'play_url', '3': 4, '4': 1, '5': 9, '10': 'playUrl'},
    {'1': 'cover_image', '3': 5, '4': 1, '5': 9, '10': 'coverImage'},
  ],
};

/// Descriptor for `GuideActionEntity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List guideActionEntityDescriptor = $convert.base64Decode(
    'ChFHdWlkZUFjdGlvbkVudGl0eRIOCgJpZBgBIAEoB1ICaWQSEgoEbmFtZRgCIAEoCVIEbmFtZR'
    'IjCg1wbGF5X2R1cmF0aW9uGAMgASgFUgxwbGF5RHVyYXRpb24SGQoIcGxheV91cmwYBCABKAlS'
    'B3BsYXlVcmwSHwoLY292ZXJfaW1hZ2UYBSABKAlSCmNvdmVySW1hZ2U=');

@$core.Deprecated('Use guideExpressionEntityDescriptor instead')
const GuideExpressionEntity$json = {
  '1': 'GuideExpressionEntity',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 7, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'play_duration', '3': 3, '4': 1, '5': 5, '10': 'playDuration'},
    {'1': 'play_url', '3': 4, '4': 1, '5': 9, '10': 'playUrl'},
    {'1': 'cover_image', '3': 5, '4': 1, '5': 9, '10': 'coverImage'},
  ],
};

/// Descriptor for `GuideExpressionEntity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List guideExpressionEntityDescriptor = $convert.base64Decode(
    'ChVHdWlkZUV4cHJlc3Npb25FbnRpdHkSDgoCaWQYASABKAdSAmlkEhIKBG5hbWUYAiABKAlSBG'
    '5hbWUSIwoNcGxheV9kdXJhdGlvbhgDIAEoBVIMcGxheUR1cmF0aW9uEhkKCHBsYXlfdXJsGAQg'
    'ASgJUgdwbGF5VXJsEh8KC2NvdmVyX2ltYWdlGAUgASgJUgpjb3ZlckltYWdl');

@$core.Deprecated('Use guideActionsResponseDescriptor instead')
const GuideActionsResponse$json = {
  '1': 'GuideActionsResponse',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {
      '1': 'guide_actions',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.GuideActionEntity',
      '10': 'guideActions'
    },
  ],
};

/// Descriptor for `GuideActionsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List guideActionsResponseDescriptor = $convert.base64Decode(
    'ChRHdWlkZUFjdGlvbnNSZXNwb25zZRIrCgZyZXN1bHQYASABKAsyEy5lYW1lX3pzX2FwcC5SZX'
    'N1bHRSBnJlc3VsdBJDCg1ndWlkZV9hY3Rpb25zGAIgAygLMh4uZWFtZV96c19hcHAuR3VpZGVB'
    'Y3Rpb25FbnRpdHlSDGd1aWRlQWN0aW9ucw==');

@$core.Deprecated('Use guideExpressionsResponseDescriptor instead')
const GuideExpressionsResponse$json = {
  '1': 'GuideExpressionsResponse',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {
      '1': 'expressions',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.GuideExpressionEntity',
      '10': 'expressions'
    },
  ],
};

/// Descriptor for `GuideExpressionsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List guideExpressionsResponseDescriptor = $convert.base64Decode(
    'ChhHdWlkZUV4cHJlc3Npb25zUmVzcG9uc2USKwoGcmVzdWx0GAEgASgLMhMuZWFtZV96c19hcH'
    'AuUmVzdWx0UgZyZXN1bHQSRAoLZXhwcmVzc2lvbnMYAiADKAsyIi5lYW1lX3pzX2FwcC5HdWlk'
    'ZUV4cHJlc3Npb25FbnRpdHlSC2V4cHJlc3Npb25z');

@$core.Deprecated('Use smartScreenEntityDescriptor instead')
const SmartScreenEntity$json = {
  '1': 'SmartScreenEntity',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'screen_ip', '3': 2, '4': 1, '5': 9, '10': 'screenIp'},
    {
      '1': 'video_list',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.SmartScreenVideoEntity',
      '10': 'videoList'
    },
  ],
};

/// Descriptor for `SmartScreenEntity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List smartScreenEntityDescriptor = $convert.base64Decode(
    'ChFTbWFydFNjcmVlbkVudGl0eRIOCgJpZBgBIAEoCVICaWQSGwoJc2NyZWVuX2lwGAIgASgJUg'
    'hzY3JlZW5JcBJCCgp2aWRlb19saXN0GAMgAygLMiMuZWFtZV96c19hcHAuU21hcnRTY3JlZW5W'
    'aWRlb0VudGl0eVIJdmlkZW9MaXN0');

@$core.Deprecated('Use smartScreenVideoEntityDescriptor instead')
const SmartScreenVideoEntity$json = {
  '1': 'SmartScreenVideoEntity',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'enable', '3': 2, '4': 1, '5': 8, '10': 'enable'},
    {'1': 'port', '3': 3, '4': 1, '5': 5, '10': 'port'},
    {'1': 'play_duration', '3': 4, '4': 1, '5': 6, '10': 'playDuration'},
    {'1': 'cmd_list', '3': 5, '4': 3, '5': 9, '10': 'cmdList'},
    {
      '1': 'location',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.PlayLocationEntity',
      '10': 'location'
    },
  ],
};

/// Descriptor for `SmartScreenVideoEntity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List smartScreenVideoEntityDescriptor = $convert.base64Decode(
    'ChZTbWFydFNjcmVlblZpZGVvRW50aXR5Eg4KAmlkGAEgASgJUgJpZBIWCgZlbmFibGUYAiABKA'
    'hSBmVuYWJsZRISCgRwb3J0GAMgASgFUgRwb3J0EiMKDXBsYXlfZHVyYXRpb24YBCABKAZSDHBs'
    'YXlEdXJhdGlvbhIZCghjbWRfbGlzdBgFIAMoCVIHY21kTGlzdBI7Cghsb2NhdGlvbhgGIAEoCz'
    'IfLmVhbWVfenNfYXBwLlBsYXlMb2NhdGlvbkVudGl0eVIIbG9jYXRpb24=');

@$core.Deprecated('Use playLocationEntityDescriptor instead')
const PlayLocationEntity$json = {
  '1': 'PlayLocationEntity',
  '2': [
    {'1': 'audio_id', '3': 1, '4': 1, '5': 9, '10': 'audioId'},
    {
      '1': 'location_type',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.PlayLocationEntity.Type',
      '10': 'locationType'
    },
  ],
  '4': [PlayLocationEntity_Type$json],
};

@$core.Deprecated('Use playLocationEntityDescriptor instead')
const PlayLocationEntity_Type$json = {
  '1': 'Type',
  '2': [
    {'1': 'BeforeTTS', '2': 0},
    {'1': 'AfterTTS', '2': 1},
  ],
};

/// Descriptor for `PlayLocationEntity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List playLocationEntityDescriptor = $convert.base64Decode(
    'ChJQbGF5TG9jYXRpb25FbnRpdHkSGQoIYXVkaW9faWQYASABKAlSB2F1ZGlvSWQSSQoNbG9jYX'
    'Rpb25fdHlwZRgCIAEoDjIkLmVhbWVfenNfYXBwLlBsYXlMb2NhdGlvbkVudGl0eS5UeXBlUgxs'
    'b2NhdGlvblR5cGUiIwoEVHlwZRINCglCZWZvcmVUVFMQABIMCghBZnRlclRUUxAB');

@$core.Deprecated('Use guideVipEntityDescriptor instead')
const GuideVipEntity$json = {
  '1': 'GuideVipEntity',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'play_duration', '3': 2, '4': 1, '5': 13, '10': 'playDuration'},
    {'1': 'vip_people', '3': 3, '4': 3, '5': 9, '10': 'vipPeople'},
    {
      '1': 'location',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.PlayLocationEntity',
      '10': 'location'
    },
  ],
};

/// Descriptor for `GuideVipEntity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List guideVipEntityDescriptor = $convert.base64Decode(
    'Cg5HdWlkZVZpcEVudGl0eRIOCgJpZBgBIAEoCVICaWQSIwoNcGxheV9kdXJhdGlvbhgCIAEoDV'
    'IMcGxheUR1cmF0aW9uEh0KCnZpcF9wZW9wbGUYAyADKAlSCXZpcFBlb3BsZRI7Cghsb2NhdGlv'
    'bhgEIAEoCzIfLmVhbWVfenNfYXBwLlBsYXlMb2NhdGlvbkVudGl0eVIIbG9jYXRpb24=');

@$core.Deprecated('Use vipLibResponseDescriptor instead')
const VipLibResponse$json = {
  '1': 'VipLibResponse',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {
      '1': 'vips',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.VipLibResponseEntity',
      '10': 'vips'
    },
  ],
};

/// Descriptor for `VipLibResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List vipLibResponseDescriptor = $convert.base64Decode(
    'Cg5WaXBMaWJSZXNwb25zZRIrCgZyZXN1bHQYASABKAsyEy5lYW1lX3pzX2FwcC5SZXN1bHRSBn'
    'Jlc3VsdBI1CgR2aXBzGAIgAygLMiEuZWFtZV96c19hcHAuVmlwTGliUmVzcG9uc2VFbnRpdHlS'
    'BHZpcHM=');

@$core.Deprecated('Use imageDataDescriptor instead')
const ImageData$json = {
  '1': 'ImageData',
  '2': [
    {'1': 'data', '3': 1, '4': 1, '5': 12, '10': 'data'},
    {'1': 'fmt', '3': 2, '4': 1, '5': 9, '10': 'fmt'},
    {'1': 'img_w', '3': 3, '4': 1, '5': 5, '10': 'imgW'},
    {'1': 'img_h', '3': 4, '4': 1, '5': 5, '10': 'imgH'},
    {'1': 'chann', '3': 5, '4': 1, '5': 5, '10': 'chann'},
  ],
};

/// Descriptor for `ImageData`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List imageDataDescriptor = $convert.base64Decode(
    'CglJbWFnZURhdGESEgoEZGF0YRgBIAEoDFIEZGF0YRIQCgNmbXQYAiABKAlSA2ZtdBITCgVpbW'
    'dfdxgDIAEoBVIEaW1nVxITCgVpbWdfaBgEIAEoBVIEaW1nSBIUCgVjaGFubhgFIAEoBVIFY2hh'
    'bm4=');

@$core.Deprecated('Use vipFaceImgsDescriptor instead')
const VipFaceImgs$json = {
  '1': 'VipFaceImgs',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {
      '1': 'face_images',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.ImageData',
      '10': 'faceImages'
    },
  ],
};

/// Descriptor for `VipFaceImgs`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List vipFaceImgsDescriptor = $convert.base64Decode(
    'CgtWaXBGYWNlSW1ncxIrCgZyZXN1bHQYASABKAsyEy5lYW1lX3pzX2FwcC5SZXN1bHRSBnJlc3'
    'VsdBI3CgtmYWNlX2ltYWdlcxgCIAMoCzIWLmVhbWVfenNfYXBwLkltYWdlRGF0YVIKZmFjZUlt'
    'YWdlcw==');

@$core.Deprecated('Use vipClientCreateRequestDescriptor instead')
const VipClientCreateRequest$json = {
  '1': 'VipClientCreateRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {
      '1': 'interactive_times',
      '3': 3,
      '4': 1,
      '5': 5,
      '10': 'interactiveTimes'
    },
  ],
};

/// Descriptor for `VipClientCreateRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List vipClientCreateRequestDescriptor =
    $convert.base64Decode(
        'ChZWaXBDbGllbnRDcmVhdGVSZXF1ZXN0Eg4KAmlkGAEgASgJUgJpZBISCgRuYW1lGAIgASgJUg'
        'RuYW1lEisKEWludGVyYWN0aXZlX3RpbWVzGAMgASgFUhBpbnRlcmFjdGl2ZVRpbWVz');

@$core.Deprecated('Use vipClientEditRequestDescriptor instead')
const VipClientEditRequest$json = {
  '1': 'VipClientEditRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {
      '1': 'edit_type',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.VipClientEditRequest.EditType',
      '10': 'editType'
    },
    {'1': 'content', '3': 3, '4': 1, '5': 9, '10': 'content'},
    {'1': 'times', '3': 4, '4': 1, '5': 5, '10': 'times'},
    {'1': 'face_image', '3': 5, '4': 1, '5': 12, '10': 'faceImage'},
    {'1': 'face_picture_url', '3': 6, '4': 1, '5': 9, '10': 'facePictureUrl'},
  ],
  '4': [VipClientEditRequest_EditType$json],
};

@$core.Deprecated('Use vipClientEditRequestDescriptor instead')
const VipClientEditRequest_EditType$json = {
  '1': 'EditType',
  '2': [
    {'1': 'NONE', '2': 0},
    {'1': 'MODIFY_NAME', '2': 1},
    {'1': 'MODIFY_RECEPTION_TEXT', '2': 2},
    {'1': 'MODIFY_RECEPTION_TIMES', '2': 3},
    {'1': 'ADD_PICTURE', '2': 4},
    {'1': 'DELETE_PICTURE', '2': 5},
    {'1': 'DELETE_CLIENT', '2': 6},
  ],
};

/// Descriptor for `VipClientEditRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List vipClientEditRequestDescriptor = $convert.base64Decode(
    'ChRWaXBDbGllbnRFZGl0UmVxdWVzdBIOCgJpZBgBIAEoCVICaWQSRwoJZWRpdF90eXBlGAIgAS'
    'gOMiouZWFtZV96c19hcHAuVmlwQ2xpZW50RWRpdFJlcXVlc3QuRWRpdFR5cGVSCGVkaXRUeXBl'
    'EhgKB2NvbnRlbnQYAyABKAlSB2NvbnRlbnQSFAoFdGltZXMYBCABKAVSBXRpbWVzEh0KCmZhY2'
    'VfaW1hZ2UYBSABKAxSCWZhY2VJbWFnZRIoChBmYWNlX3BpY3R1cmVfdXJsGAYgASgJUg5mYWNl'
    'UGljdHVyZVVybCKUAQoIRWRpdFR5cGUSCAoETk9ORRAAEg8KC01PRElGWV9OQU1FEAESGQoVTU'
    '9ESUZZX1JFQ0VQVElPTl9URVhUEAISGgoWTU9ESUZZX1JFQ0VQVElPTl9USU1FUxADEg8KC0FE'
    'RF9QSUNUVVJFEAQSEgoOREVMRVRFX1BJQ1RVUkUQBRIRCg1ERUxFVEVfQ0xJRU5UEAY=');

@$core.Deprecated('Use vipLibResponseEntityDescriptor instead')
const VipLibResponseEntity$json = {
  '1': 'VipLibResponseEntity',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'image_url_array', '3': 3, '4': 3, '5': 9, '10': 'imageUrlArray'},
    {
      '1': 'interactive_content',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'interactiveContent'
    },
    {
      '1': 'interactive_times',
      '3': 5,
      '4': 1,
      '5': 5,
      '10': 'interactiveTimes'
    },
  ],
};

/// Descriptor for `VipLibResponseEntity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List vipLibResponseEntityDescriptor = $convert.base64Decode(
    'ChRWaXBMaWJSZXNwb25zZUVudGl0eRIOCgJpZBgBIAEoCVICaWQSEgoEbmFtZRgCIAEoCVIEbm'
    'FtZRImCg9pbWFnZV91cmxfYXJyYXkYAyADKAlSDWltYWdlVXJsQXJyYXkSLwoTaW50ZXJhY3Rp'
    'dmVfY29udGVudBgEIAEoCVISaW50ZXJhY3RpdmVDb250ZW50EisKEWludGVyYWN0aXZlX3RpbW'
    'VzGAUgASgFUhBpbnRlcmFjdGl2ZVRpbWVz');

@$core.Deprecated('Use guidePointLineBehaviourDescriptor instead')
const GuidePointLineBehaviour$json = {
  '1': 'GuidePointLineBehaviour',
  '2': [
    {'1': 'head_lag_time', '3': 1, '4': 1, '5': 5, '10': 'headLagTime'},
    {'1': 'tail_lag_time', '3': 2, '4': 1, '5': 5, '10': 'tailLagTime'},
    {
      '1': 'audio_actions',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.GuideAudioActionEntity',
      '10': 'audioActions'
    },
    {
      '1': 'smart_screen_enabled',
      '3': 4,
      '4': 1,
      '5': 8,
      '10': 'smartScreenEnabled'
    },
    {
      '1': 'smart_screen_entity',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.SmartScreenEntity',
      '10': 'smartScreenEntity'
    },
    {'1': 'interrupt_audio', '3': 6, '4': 1, '5': 8, '10': 'interruptAudio'},
    {
      '1': 'vip_reception_enabled',
      '3': 7,
      '4': 1,
      '5': 8,
      '10': 'vipReceptionEnabled'
    },
    {
      '1': 'vip_entity',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.GuideVipEntity',
      '10': 'vipEntity'
    },
  ],
};

/// Descriptor for `GuidePointLineBehaviour`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List guidePointLineBehaviourDescriptor = $convert.base64Decode(
    'ChdHdWlkZVBvaW50TGluZUJlaGF2aW91chIiCg1oZWFkX2xhZ190aW1lGAEgASgFUgtoZWFkTG'
    'FnVGltZRIiCg10YWlsX2xhZ190aW1lGAIgASgFUgt0YWlsTGFnVGltZRJICg1hdWRpb19hY3Rp'
    'b25zGAMgAygLMiMuZWFtZV96c19hcHAuR3VpZGVBdWRpb0FjdGlvbkVudGl0eVIMYXVkaW9BY3'
    'Rpb25zEjAKFHNtYXJ0X3NjcmVlbl9lbmFibGVkGAQgASgIUhJzbWFydFNjcmVlbkVuYWJsZWQS'
    'TgoTc21hcnRfc2NyZWVuX2VudGl0eRgFIAEoCzIeLmVhbWVfenNfYXBwLlNtYXJ0U2NyZWVuRW'
    '50aXR5UhFzbWFydFNjcmVlbkVudGl0eRInCg9pbnRlcnJ1cHRfYXVkaW8YBiABKAhSDmludGVy'
    'cnVwdEF1ZGlvEjIKFXZpcF9yZWNlcHRpb25fZW5hYmxlZBgHIAEoCFITdmlwUmVjZXB0aW9uRW'
    '5hYmxlZBI6Cgp2aXBfZW50aXR5GAggASgLMhsuZWFtZV96c19hcHAuR3VpZGVWaXBFbnRpdHlS'
    'CXZpcEVudGl0eQ==');

@$core.Deprecated('Use guideAudioActionEntityDescriptor instead')
const GuideAudioActionEntity$json = {
  '1': 'GuideAudioActionEntity',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'audio_id', '3': 2, '4': 1, '5': 9, '10': 'audioId'},
    {'1': 'audio_content', '3': 3, '4': 1, '5': 9, '10': 'audioContent'},
    {'1': 'play_duration', '3': 4, '4': 1, '5': 6, '10': 'playDuration'},
    {
      '1': 'guide_actions',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.GuideActionBehaviour',
      '10': 'guideActions'
    },
    {'1': 'face_id', '3': 6, '4': 1, '5': 5, '10': 'faceId'},
    {'1': 'auto_gen_action', '3': 7, '4': 1, '5': 8, '10': 'autoGenAction'},
    {
      '1': 'auto_gen_pre_action',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.GuideActionBehaviour',
      '10': 'autoGenPreAction'
    },
    {
      '1': 'auto_gen_post_action',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.GuideActionBehaviour',
      '10': 'autoGenPostAction'
    },
  ],
};

/// Descriptor for `GuideAudioActionEntity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List guideAudioActionEntityDescriptor = $convert.base64Decode(
    'ChZHdWlkZUF1ZGlvQWN0aW9uRW50aXR5Eg4KAmlkGAEgASgJUgJpZBIZCghhdWRpb19pZBgCIA'
    'EoCVIHYXVkaW9JZBIjCg1hdWRpb19jb250ZW50GAMgASgJUgxhdWRpb0NvbnRlbnQSIwoNcGxh'
    'eV9kdXJhdGlvbhgEIAEoBlIMcGxheUR1cmF0aW9uEkYKDWd1aWRlX2FjdGlvbnMYBSADKAsyIS'
    '5lYW1lX3pzX2FwcC5HdWlkZUFjdGlvbkJlaGF2aW91clIMZ3VpZGVBY3Rpb25zEhcKB2ZhY2Vf'
    'aWQYBiABKAVSBmZhY2VJZBImCg9hdXRvX2dlbl9hY3Rpb24YByABKAhSDWF1dG9HZW5BY3Rpb2'
    '4SUAoTYXV0b19nZW5fcHJlX2FjdGlvbhgIIAEoCzIhLmVhbWVfenNfYXBwLkd1aWRlQWN0aW9u'
    'QmVoYXZpb3VyUhBhdXRvR2VuUHJlQWN0aW9uElIKFGF1dG9fZ2VuX3Bvc3RfYWN0aW9uGAkgAS'
    'gLMiEuZWFtZV96c19hcHAuR3VpZGVBY3Rpb25CZWhhdmlvdXJSEWF1dG9HZW5Qb3N0QWN0aW9u');

@$core.Deprecated('Use guideActionBehaviourDescriptor instead')
const GuideActionBehaviour$json = {
  '1': 'GuideActionBehaviour',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'action_id', '3': 2, '4': 1, '5': 7, '10': 'actionId'},
    {'1': 'action_interval', '3': 3, '4': 1, '5': 5, '10': 'actionInterval'},
  ],
};

/// Descriptor for `GuideActionBehaviour`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List guideActionBehaviourDescriptor = $convert.base64Decode(
    'ChRHdWlkZUFjdGlvbkJlaGF2aW91chIOCgJpZBgBIAEoCVICaWQSGwoJYWN0aW9uX2lkGAIgAS'
    'gHUghhY3Rpb25JZBInCg9hY3Rpb25faW50ZXJ2YWwYAyABKAVSDmFjdGlvbkludGVydmFs');

@$core.Deprecated('Use pointTaskDescriptor instead')
const PointTask$json = {
  '1': 'PointTask',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {
      '1': 'pose',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Pose2D',
      '10': 'pose'
    },
    {
      '1': 'point_behav',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.GuidePointLineBehaviour',
      '9': 0,
      '10': 'pointBehav',
      '17': true
    },
    {
      '1': 'line_behav',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.GuidePointLineBehaviour',
      '9': 1,
      '10': 'lineBehav',
      '17': true
    },
  ],
  '8': [
    {'1': '_point_behav'},
    {'1': '_line_behav'},
  ],
};

/// Descriptor for `PointTask`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pointTaskDescriptor = $convert.base64Decode(
    'CglQb2ludFRhc2sSDgoCaWQYASABKAVSAmlkEhIKBG5hbWUYAiABKAlSBG5hbWUSJwoEcG9zZR'
    'gDIAEoCzITLmVhbWVfenNfYXBwLlBvc2UyRFIEcG9zZRJKCgtwb2ludF9iZWhhdhgEIAEoCzIk'
    'LmVhbWVfenNfYXBwLkd1aWRlUG9pbnRMaW5lQmVoYXZpb3VySABSCnBvaW50QmVoYXaIAQESSA'
    'oKbGluZV9iZWhhdhgFIAEoCzIkLmVhbWVfenNfYXBwLkd1aWRlUG9pbnRMaW5lQmVoYXZpb3Vy'
    'SAFSCWxpbmVCZWhhdogBAUIOCgxfcG9pbnRfYmVoYXZCDQoLX2xpbmVfYmVoYXY=');

@$core.Deprecated('Use guideTaskDescriptor instead')
const GuideTask$json = {
  '1': 'GuideTask',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {
      '1': 'points',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.PointTask',
      '10': 'points'
    },
  ],
};

/// Descriptor for `GuideTask`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List guideTaskDescriptor = $convert.base64Decode(
    'CglHdWlkZVRhc2sSDgoCaWQYASABKAlSAmlkEhIKBG5hbWUYAiABKAlSBG5hbWUSLgoGcG9pbn'
    'RzGAMgAygLMhYuZWFtZV96c19hcHAuUG9pbnRUYXNrUgZwb2ludHM=');

@$core.Deprecated('Use updateGuideTaskDescriptor instead')
const UpdateGuideTask$json = {
  '1': 'UpdateGuideTask',
  '2': [
    {'1': 'map_name', '3': 1, '4': 1, '5': 9, '10': 'mapName'},
    {
      '1': 'tasks',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.GuideTask',
      '10': 'tasks'
    },
  ],
};

/// Descriptor for `UpdateGuideTask`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateGuideTaskDescriptor = $convert.base64Decode(
    'Cg9VcGRhdGVHdWlkZVRhc2sSGQoIbWFwX25hbWUYASABKAlSB21hcE5hbWUSLAoFdGFza3MYAi'
    'ADKAsyFi5lYW1lX3pzX2FwcC5HdWlkZVRhc2tSBXRhc2tz');

@$core.Deprecated('Use updateGuideTaskResponseDescriptor instead')
const UpdateGuideTaskResponse$json = {
  '1': 'UpdateGuideTaskResponse',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
  ],
};

/// Descriptor for `UpdateGuideTaskResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateGuideTaskResponseDescriptor =
    $convert.base64Decode(
        'ChdVcGRhdGVHdWlkZVRhc2tSZXNwb25zZRIrCgZyZXN1bHQYASABKAsyEy5lYW1lX3pzX2FwcC'
        '5SZXN1bHRSBnJlc3VsdA==');

@$core.Deprecated('Use updateTtsDescriptor instead')
const UpdateTts$json = {
  '1': 'UpdateTts',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'content', '3': 2, '4': 1, '5': 9, '10': 'content'},
  ],
};

/// Descriptor for `UpdateTts`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateTtsDescriptor = $convert.base64Decode(
    'CglVcGRhdGVUdHMSDgoCaWQYASABKAlSAmlkEhgKB2NvbnRlbnQYAiABKAlSB2NvbnRlbnQ=');

@$core.Deprecated('Use ttsActionEntityDescriptor instead')
const TtsActionEntity$json = {
  '1': 'TtsActionEntity',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {
      '1': 'action',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.TtsActionEntity.Action',
      '10': 'action'
    },
  ],
  '4': [TtsActionEntity_Action$json],
};

@$core.Deprecated('Use ttsActionEntityDescriptor instead')
const TtsActionEntity_Action$json = {
  '1': 'Action',
  '2': [
    {'1': 'PLAY', '2': 0},
    {'1': 'STOP', '2': 1},
  ],
};

/// Descriptor for `TtsActionEntity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List ttsActionEntityDescriptor = $convert.base64Decode(
    'Cg9UdHNBY3Rpb25FbnRpdHkSDgoCaWQYASABKAlSAmlkEjsKBmFjdGlvbhgCIAEoDjIjLmVhbW'
    'VfenNfYXBwLlR0c0FjdGlvbkVudGl0eS5BY3Rpb25SBmFjdGlvbiIcCgZBY3Rpb24SCAoEUExB'
    'WRAAEggKBFNUT1AQAQ==');

@$core.Deprecated('Use ctrlTtsResponseDescriptor instead')
const CtrlTtsResponse$json = {
  '1': 'CtrlTtsResponse',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {
      '1': 'state',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.CtrlTtsResponse.State',
      '10': 'state'
    },
    {'1': 'hasExactDuration', '3': 3, '4': 1, '5': 8, '10': 'hasExactDuration'},
  ],
  '4': [CtrlTtsResponse_State$json],
};

@$core.Deprecated('Use ctrlTtsResponseDescriptor instead')
const CtrlTtsResponse_State$json = {
  '1': 'State',
  '2': [
    {'1': 'NONE', '2': 0},
    {'1': 'RUNNING', '2': 1},
    {'1': 'COMPLETE', '2': 2},
  ],
};

/// Descriptor for `CtrlTtsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List ctrlTtsResponseDescriptor = $convert.base64Decode(
    'Cg9DdHJsVHRzUmVzcG9uc2USKwoGcmVzdWx0GAEgASgLMhMuZWFtZV96c19hcHAuUmVzdWx0Ug'
    'ZyZXN1bHQSOAoFc3RhdGUYAiABKA4yIi5lYW1lX3pzX2FwcC5DdHJsVHRzUmVzcG9uc2UuU3Rh'
    'dGVSBXN0YXRlEioKEGhhc0V4YWN0RHVyYXRpb24YAyABKAhSEGhhc0V4YWN0RHVyYXRpb24iLA'
    'oFU3RhdGUSCAoETk9ORRAAEgsKB1JVTk5JTkcQARIMCghDT01QTEVURRAC');

@$core.Deprecated('Use ttsDurationResponseDescriptor instead')
const TtsDurationResponse$json = {
  '1': 'TtsDurationResponse',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {'1': 'play_duration', '3': 2, '4': 1, '5': 6, '10': 'playDuration'},
  ],
};

/// Descriptor for `TtsDurationResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List ttsDurationResponseDescriptor = $convert.base64Decode(
    'ChNUdHNEdXJhdGlvblJlc3BvbnNlEisKBnJlc3VsdBgBIAEoCzITLmVhbWVfenNfYXBwLlJlc3'
    'VsdFIGcmVzdWx0EiMKDXBsYXlfZHVyYXRpb24YAiABKAZSDHBsYXlEdXJhdGlvbg==');

@$core.Deprecated('Use bridgeSwitchStatusDescriptor instead')
const BridgeSwitchStatus$json = {
  '1': 'BridgeSwitchStatus',
  '2': [
    {
      '1': 'type',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.BridgeSwitchType',
      '10': 'type'
    },
    {'1': 'is_active', '3': 2, '4': 1, '5': 8, '10': 'isActive'},
  ],
};

/// Descriptor for `BridgeSwitchStatus`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List bridgeSwitchStatusDescriptor = $convert.base64Decode(
    'ChJCcmlkZ2VTd2l0Y2hTdGF0dXMSMQoEdHlwZRgBIAEoDjIdLmVhbWVfenNfYXBwLkJyaWRnZV'
    'N3aXRjaFR5cGVSBHR5cGUSGwoJaXNfYWN0aXZlGAIgASgIUghpc0FjdGl2ZQ==');

@$core.Deprecated('Use bridgeSwitchRequestDescriptor instead')
const BridgeSwitchRequest$json = {
  '1': 'BridgeSwitchRequest',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {
      '1': 'status',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.BridgeSwitchStatus',
      '10': 'status'
    },
  ],
};

/// Descriptor for `BridgeSwitchRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List bridgeSwitchRequestDescriptor = $convert.base64Decode(
    'ChNCcmlkZ2VTd2l0Y2hSZXF1ZXN0EhsKCXNlbmRlcl9pcBgBIAEoCVIIc2VuZGVySXASNwoGc3'
    'RhdHVzGAIgAygLMh8uZWFtZV96c19hcHAuQnJpZGdlU3dpdGNoU3RhdHVzUgZzdGF0dXM=');

@$core.Deprecated('Use bridgeSwitchResponseDescriptor instead')
const BridgeSwitchResponse$json = {
  '1': 'BridgeSwitchResponse',
  '2': [
    {
      '1': 'status',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.BridgeSwitchStatus',
      '10': 'status'
    },
  ],
};

/// Descriptor for `BridgeSwitchResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List bridgeSwitchResponseDescriptor = $convert.base64Decode(
    'ChRCcmlkZ2VTd2l0Y2hSZXNwb25zZRI3CgZzdGF0dXMYASADKAsyHy5lYW1lX3pzX2FwcC5Ccm'
    'lkZ2VTd2l0Y2hTdGF0dXNSBnN0YXR1cw==');

@$core.Deprecated('Use headMoveRequestDescriptor instead')
const HeadMoveRequest$json = {
  '1': 'HeadMoveRequest',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'shake_angle', '3': 2, '4': 1, '5': 2, '10': 'shakeAngle'},
    {'1': 'nod_angle', '3': 3, '4': 1, '5': 2, '10': 'nodAngle'},
  ],
};

/// Descriptor for `HeadMoveRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List headMoveRequestDescriptor = $convert.base64Decode(
    'Cg9IZWFkTW92ZVJlcXVlc3QSGwoJc2VuZGVyX2lwGAEgASgJUghzZW5kZXJJcBIfCgtzaGFrZV'
    '9hbmdsZRgCIAEoAlIKc2hha2VBbmdsZRIbCglub2RfYW5nbGUYAyABKAJSCG5vZEFuZ2xl');

@$core.Deprecated('Use quaternionDescriptor instead')
const Quaternion$json = {
  '1': 'Quaternion',
  '2': [
    {'1': 'roll', '3': 1, '4': 1, '5': 2, '10': 'roll'},
    {'1': 'pitch', '3': 2, '4': 1, '5': 2, '10': 'pitch'},
    {'1': 'yaw', '3': 3, '4': 1, '5': 2, '10': 'yaw'},
  ],
};

/// Descriptor for `Quaternion`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List quaternionDescriptor = $convert.base64Decode(
    'CgpRdWF0ZXJuaW9uEhIKBHJvbGwYASABKAJSBHJvbGwSFAoFcGl0Y2gYAiABKAJSBXBpdGNoEh'
    'AKA3lhdxgDIAEoAlIDeWF3');

@$core.Deprecated('Use vector3Descriptor instead')
const Vector3$json = {
  '1': 'Vector3',
  '2': [
    {'1': 'x', '3': 1, '4': 1, '5': 1, '10': 'x'},
    {'1': 'y', '3': 2, '4': 1, '5': 1, '10': 'y'},
    {'1': 'z', '3': 3, '4': 1, '5': 1, '10': 'z'},
  ],
};

/// Descriptor for `Vector3`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List vector3Descriptor = $convert.base64Decode(
    'CgdWZWN0b3IzEgwKAXgYASABKAFSAXgSDAoBeRgCIAEoAVIBeRIMCgF6GAMgASgBUgF6');

@$core.Deprecated('Use setSlamModeRequestDescriptor instead')
const SetSlamModeRequest$json = {
  '1': 'SetSlamModeRequest',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {
      '1': 'mode',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.SlamMode',
      '10': 'mode'
    },
    {'1': 'reused_map_path', '3': 3, '4': 1, '5': 9, '10': 'reusedMapPath'},
  ],
};

/// Descriptor for `SetSlamModeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setSlamModeRequestDescriptor = $convert.base64Decode(
    'ChJTZXRTbGFtTW9kZVJlcXVlc3QSGwoJc2VuZGVyX2lwGAEgASgJUghzZW5kZXJJcBIpCgRtb2'
    'RlGAIgASgOMhUuZWFtZV96c19hcHAuU2xhbU1vZGVSBG1vZGUSJgoPcmV1c2VkX21hcF9wYXRo'
    'GAMgASgJUg1yZXVzZWRNYXBQYXRo');

@$core.Deprecated('Use setNavModeRequestDescriptor instead')
const SetNavModeRequest$json = {
  '1': 'SetNavModeRequest',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {
      '1': 'mode',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.NavMode',
      '10': 'mode'
    },
    {'1': 'dir', '3': 3, '4': 1, '5': 9, '10': 'dir'},
  ],
};

/// Descriptor for `SetNavModeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setNavModeRequestDescriptor = $convert.base64Decode(
    'ChFTZXROYXZNb2RlUmVxdWVzdBIbCglzZW5kZXJfaXAYASABKAlSCHNlbmRlcklwEigKBG1vZG'
    'UYAiABKA4yFC5lYW1lX3pzX2FwcC5OYXZNb2RlUgRtb2RlEhAKA2RpchgDIAEoCVIDZGly');

@$core.Deprecated('Use setTargetGoalRequestDescriptor instead')
const SetTargetGoalRequest$json = {
  '1': 'SetTargetGoalRequest',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'goal_id', '3': 2, '4': 1, '5': 5, '10': 'goalId'},
    {'1': 'frame_id', '3': 3, '4': 1, '5': 9, '10': 'frameId'},
    {
      '1': 'position',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Vector3',
      '10': 'position'
    },
    {
      '1': 'orientation',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Quaternion',
      '10': 'orientation'
    },
  ],
};

/// Descriptor for `SetTargetGoalRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setTargetGoalRequestDescriptor = $convert.base64Decode(
    'ChRTZXRUYXJnZXRHb2FsUmVxdWVzdBIbCglzZW5kZXJfaXAYASABKAlSCHNlbmRlcklwEhcKB2'
    'dvYWxfaWQYAiABKAVSBmdvYWxJZBIZCghmcmFtZV9pZBgDIAEoCVIHZnJhbWVJZBIwCghwb3Np'
    'dGlvbhgEIAEoCzIULmVhbWVfenNfYXBwLlZlY3RvcjNSCHBvc2l0aW9uEjkKC29yaWVudGF0aW'
    '9uGAUgASgLMhcuZWFtZV96c19hcHAuUXVhdGVybmlvblILb3JpZW50YXRpb24=');

@$core.Deprecated('Use sendNavTaskCmdRequestDescriptor instead')
const SendNavTaskCmdRequest$json = {
  '1': 'SendNavTaskCmdRequest',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {
      '1': 'cmd',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.TaskCmd',
      '10': 'cmd'
    },
  ],
};

/// Descriptor for `SendNavTaskCmdRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sendNavTaskCmdRequestDescriptor = $convert.base64Decode(
    'ChVTZW5kTmF2VGFza0NtZFJlcXVlc3QSGwoJc2VuZGVyX2lwGAEgASgJUghzZW5kZXJJcBImCg'
    'NjbWQYAiABKA4yFC5lYW1lX3pzX2FwcC5UYXNrQ21kUgNjbWQ=');

@$core.Deprecated('Use getPointCloudMapResponseDescriptor instead')
const getPointCloudMapResponse$json = {
  '1': 'getPointCloudMapResponse',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {
      '1': 'data',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.PointCloud2',
      '10': 'data'
    },
  ],
};

/// Descriptor for `getPointCloudMapResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPointCloudMapResponseDescriptor = $convert.base64Decode(
    'ChhnZXRQb2ludENsb3VkTWFwUmVzcG9uc2USKwoGcmVzdWx0GAEgASgLMhMuZWFtZV96c19hcH'
    'AuUmVzdWx0UgZyZXN1bHQSLAoEZGF0YRgCIAEoCzIYLmVhbWVfenNfYXBwLlBvaW50Q2xvdWQy'
    'UgRkYXRh');

@$core.Deprecated('Use enablePerceptionRequestDescriptor instead')
const enablePerceptionRequest$json = {
  '1': 'enablePerceptionRequest',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
    {'1': 'is_active', '3': 2, '4': 1, '5': 8, '10': 'isActive'},
  ],
};

/// Descriptor for `enablePerceptionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List enablePerceptionRequestDescriptor =
    $convert.base64Decode(
        'ChdlbmFibGVQZXJjZXB0aW9uUmVxdWVzdBIbCglzZW5kZXJfaXAYASABKAlSCHNlbmRlcklwEh'
        'sKCWlzX2FjdGl2ZRgCIAEoCFIIaXNBY3RpdmU=');

@$core.Deprecated('Use trajUnitDescriptor instead')
const TrajUnit$json = {
  '1': 'TrajUnit',
  '2': [
    {'1': 'filename', '3': 1, '4': 1, '5': 9, '10': 'filename'},
    {'1': 'traj_duration', '3': 2, '4': 1, '5': 5, '10': 'trajDuration'},
    {'1': 'last_modify_time', '3': 3, '4': 1, '5': 9, '10': 'lastModifyTime'},
    {'1': 'cover_image', '3': 4, '4': 1, '5': 9, '10': 'coverImage'},
  ],
};

/// Descriptor for `TrajUnit`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trajUnitDescriptor = $convert.base64Decode(
    'CghUcmFqVW5pdBIaCghmaWxlbmFtZRgBIAEoCVIIZmlsZW5hbWUSIwoNdHJhal9kdXJhdGlvbh'
    'gCIAEoBVIMdHJhakR1cmF0aW9uEigKEGxhc3RfbW9kaWZ5X3RpbWUYAyABKAlSDmxhc3RNb2Rp'
    'ZnlUaW1lEh8KC2NvdmVyX2ltYWdlGAQgASgJUgpjb3ZlckltYWdl');

@$core.Deprecated('Use trajListResponseDescriptor instead')
const TrajListResponse$json = {
  '1': 'TrajListResponse',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {
      '1': 'oem_traj',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.TrajUnit',
      '10': 'oemTraj'
    },
    {
      '1': 'user_traj',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.eame_zs_app.TrajUnit',
      '10': 'userTraj'
    },
  ],
};

/// Descriptor for `TrajListResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trajListResponseDescriptor = $convert.base64Decode(
    'ChBUcmFqTGlzdFJlc3BvbnNlEisKBnJlc3VsdBgBIAEoCzITLmVhbWVfenNfYXBwLlJlc3VsdF'
    'IGcmVzdWx0EjAKCG9lbV90cmFqGAIgAygLMhUuZWFtZV96c19hcHAuVHJhalVuaXRSB29lbVRy'
    'YWoSMgoJdXNlcl90cmFqGAMgAygLMhUuZWFtZV96c19hcHAuVHJhalVuaXRSCHVzZXJUcmFq');

@$core.Deprecated('Use trajDeleteRequestDescriptor instead')
const TrajDeleteRequest$json = {
  '1': 'TrajDeleteRequest',
  '2': [
    {'1': 'traj_filename', '3': 1, '4': 3, '5': 9, '10': 'trajFilename'},
  ],
};

/// Descriptor for `TrajDeleteRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trajDeleteRequestDescriptor = $convert.base64Decode(
    'ChFUcmFqRGVsZXRlUmVxdWVzdBIjCg10cmFqX2ZpbGVuYW1lGAEgAygJUgx0cmFqRmlsZW5hbW'
    'U=');

@$core.Deprecated('Use trajDetailRequestDescriptor instead')
const TrajDetailRequest$json = {
  '1': 'TrajDetailRequest',
  '2': [
    {'1': 'traj_filename', '3': 1, '4': 1, '5': 9, '10': 'trajFilename'},
  ],
};

/// Descriptor for `TrajDetailRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trajDetailRequestDescriptor = $convert.base64Decode(
    'ChFUcmFqRGV0YWlsUmVxdWVzdBIjCg10cmFqX2ZpbGVuYW1lGAEgASgJUgx0cmFqRmlsZW5hbW'
    'U=');

@$core.Deprecated('Use trajDetailResponseDescriptor instead')
const TrajDetailResponse$json = {
  '1': 'TrajDetailResponse',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {'1': 'traj_filename', '3': 2, '4': 1, '5': 9, '10': 'trajFilename'},
    {'1': 'speed', '3': 3, '4': 1, '5': 2, '10': 'speed'},
    {'1': 'smooth_level', '3': 4, '4': 1, '5': 5, '10': 'smoothLevel'},
    {'1': 'traj_duration', '3': 6, '4': 1, '5': 7, '10': 'trajDuration'},
    {'1': 'audio_content', '3': 7, '4': 1, '5': 9, '10': 'audioContent'},
    {'1': 'audio_duration', '3': 8, '4': 1, '5': 7, '10': 'audioDuration'},
    {'1': 'audio_id', '3': 9, '4': 1, '5': 9, '10': 'audioId'},
    {
      '1': 'display_mode',
      '3': 10,
      '4': 3,
      '5': 14,
      '6': '.eame_zs_app.TRAJ_DISPLAY_MODE',
      '10': 'displayMode'
    },
  ],
};

/// Descriptor for `TrajDetailResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trajDetailResponseDescriptor = $convert.base64Decode(
    'ChJUcmFqRGV0YWlsUmVzcG9uc2USKwoGcmVzdWx0GAEgASgLMhMuZWFtZV96c19hcHAuUmVzdW'
    'x0UgZyZXN1bHQSIwoNdHJhal9maWxlbmFtZRgCIAEoCVIMdHJhakZpbGVuYW1lEhQKBXNwZWVk'
    'GAMgASgCUgVzcGVlZBIhCgxzbW9vdGhfbGV2ZWwYBCABKAVSC3Ntb290aExldmVsEiMKDXRyYW'
    'pfZHVyYXRpb24YBiABKAdSDHRyYWpEdXJhdGlvbhIjCg1hdWRpb19jb250ZW50GAcgASgJUgxh'
    'dWRpb0NvbnRlbnQSJQoOYXVkaW9fZHVyYXRpb24YCCABKAdSDWF1ZGlvRHVyYXRpb24SGQoIYX'
    'VkaW9faWQYCSABKAlSB2F1ZGlvSWQSQQoMZGlzcGxheV9tb2RlGAogAygOMh4uZWFtZV96c19h'
    'cHAuVFJBSl9ESVNQTEFZX01PREVSC2Rpc3BsYXlNb2Rl');

@$core.Deprecated('Use trajGenRequestDescriptor instead')
const TrajGenRequest$json = {
  '1': 'TrajGenRequest',
  '2': [
    {'1': 'cmd', '3': 1, '4': 1, '5': 5, '10': 'cmd'},
    {'1': 'drag_parts', '3': 3, '4': 3, '5': 8, '10': 'dragParts'},
  ],
  '4': [TrajGenRequest_CMD$json],
};

@$core.Deprecated('Use trajGenRequestDescriptor instead')
const TrajGenRequest_CMD$json = {
  '1': 'CMD',
  '2': [
    {'1': 'DEFAULT', '2': 0},
    {'1': 'START', '2': 1},
  ],
};

/// Descriptor for `TrajGenRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trajGenRequestDescriptor = $convert.base64Decode(
    'Cg5UcmFqR2VuUmVxdWVzdBIQCgNjbWQYASABKAVSA2NtZBIdCgpkcmFnX3BhcnRzGAMgAygIUg'
    'lkcmFnUGFydHMiHQoDQ01EEgsKB0RFRkFVTFQQABIJCgVTVEFSVBAB');

@$core.Deprecated('Use trajGenResponseDescriptor instead')
const TrajGenResponse$json = {
  '1': 'TrajGenResponse',
  '2': [
    {'1': 'cmd_ack', '3': 1, '4': 1, '5': 5, '10': 'cmdAck'},
    {
      '1': 'result',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {'1': 'elapsed_time', '3': 3, '4': 1, '5': 2, '10': 'elapsedTime'},
    {'1': 'duration', '3': 4, '4': 1, '5': 2, '10': 'duration'},
    {'1': 'finished', '3': 5, '4': 1, '5': 8, '10': 'finished'},
  ],
};

/// Descriptor for `TrajGenResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trajGenResponseDescriptor = $convert.base64Decode(
    'Cg9UcmFqR2VuUmVzcG9uc2USFwoHY21kX2FjaxgBIAEoBVIGY21kQWNrEisKBnJlc3VsdBgCIA'
    'EoCzITLmVhbWVfenNfYXBwLlJlc3VsdFIGcmVzdWx0EiEKDGVsYXBzZWRfdGltZRgDIAEoAlIL'
    'ZWxhcHNlZFRpbWUSGgoIZHVyYXRpb24YBCABKAJSCGR1cmF0aW9uEhoKCGZpbmlzaGVkGAUgAS'
    'gIUghmaW5pc2hlZA==');

@$core.Deprecated('Use trajGenCmdRequestDescriptor instead')
const TrajGenCmdRequest$json = {
  '1': 'TrajGenCmdRequest',
  '2': [
    {'1': 'cmd', '3': 1, '4': 1, '5': 5, '10': 'cmd'},
    {'1': 'file_name', '3': 2, '4': 1, '5': 9, '10': 'fileName'},
  ],
  '4': [TrajGenCmdRequest_CMD$json],
};

@$core.Deprecated('Use trajGenCmdRequestDescriptor instead')
const TrajGenCmdRequest_CMD$json = {
  '1': 'CMD',
  '2': [
    {'1': 'DEFAULT', '2': 0},
    {'1': 'INIT_POSE_CHECK', '2': 1},
    {'1': 'STOP', '2': 2},
    {'1': 'SAVE', '2': 3},
  ],
};

/// Descriptor for `TrajGenCmdRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trajGenCmdRequestDescriptor = $convert.base64Decode(
    'ChFUcmFqR2VuQ21kUmVxdWVzdBIQCgNjbWQYASABKAVSA2NtZBIbCglmaWxlX25hbWUYAiABKA'
    'lSCGZpbGVOYW1lIjsKA0NNRBILCgdERUZBVUxUEAASEwoPSU5JVF9QT1NFX0NIRUNLEAESCAoE'
    'U1RPUBACEggKBFNBVkUQAw==');

@$core.Deprecated('Use trajGenCmdResponseDescriptor instead')
const TrajGenCmdResponse$json = {
  '1': 'TrajGenCmdResponse',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {'1': 'duration', '3': 2, '4': 1, '5': 2, '10': 'duration'},
  ],
};

/// Descriptor for `TrajGenCmdResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trajGenCmdResponseDescriptor = $convert.base64Decode(
    'ChJUcmFqR2VuQ21kUmVzcG9uc2USKwoGcmVzdWx0GAEgASgLMhMuZWFtZV96c19hcHAuUmVzdW'
    'x0UgZyZXN1bHQSGgoIZHVyYXRpb24YAiABKAJSCGR1cmF0aW9u');

@$core.Deprecated('Use trajOptRequestDescriptor instead')
const TrajOptRequest$json = {
  '1': 'TrajOptRequest',
  '2': [
    {'1': 'old_traj_filename', '3': 1, '4': 1, '5': 9, '10': 'oldTrajFilename'},
    {'1': 'new_traj_filename', '3': 2, '4': 1, '5': 9, '10': 'newTrajFilename'},
    {'1': 'mode', '3': 3, '4': 1, '5': 5, '10': 'mode'},
    {'1': 'speed', '3': 4, '4': 1, '5': 2, '10': 'speed'},
    {'1': 'smooth_level', '3': 5, '4': 1, '5': 5, '10': 'smoothLevel'},
    {'1': 'traj_duration', '3': 6, '4': 1, '5': 7, '10': 'trajDuration'},
    {'1': 'audio_content', '3': 7, '4': 1, '5': 9, '10': 'audioContent'},
    {'1': 'audio_duration', '3': 8, '4': 1, '5': 7, '10': 'audioDuration'},
    {'1': 'audio_id', '3': 9, '4': 1, '5': 9, '10': 'audioId'},
    {
      '1': 'display_mode',
      '3': 10,
      '4': 3,
      '5': 14,
      '6': '.eame_zs_app.TRAJ_DISPLAY_MODE',
      '10': 'displayMode'
    },
    {
      '1': 'save_mode',
      '3': 11,
      '4': 1,
      '5': 14,
      '6': '.eame_zs_app.TrajOptRequest.SAVE_MODE',
      '10': 'saveMode'
    },
  ],
  '4': [TrajOptRequest_SAVE_MODE$json],
};

@$core.Deprecated('Use trajOptRequestDescriptor instead')
const TrajOptRequest_SAVE_MODE$json = {
  '1': 'SAVE_MODE',
  '2': [
    {'1': 'SAVE_REPLACE', '2': 0},
    {'1': 'SAVE_AS', '2': 1},
  ],
};

/// Descriptor for `TrajOptRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trajOptRequestDescriptor = $convert.base64Decode(
    'Cg5UcmFqT3B0UmVxdWVzdBIqChFvbGRfdHJhal9maWxlbmFtZRgBIAEoCVIPb2xkVHJhakZpbG'
    'VuYW1lEioKEW5ld190cmFqX2ZpbGVuYW1lGAIgASgJUg9uZXdUcmFqRmlsZW5hbWUSEgoEbW9k'
    'ZRgDIAEoBVIEbW9kZRIUCgVzcGVlZBgEIAEoAlIFc3BlZWQSIQoMc21vb3RoX2xldmVsGAUgAS'
    'gFUgtzbW9vdGhMZXZlbBIjCg10cmFqX2R1cmF0aW9uGAYgASgHUgx0cmFqRHVyYXRpb24SIwoN'
    'YXVkaW9fY29udGVudBgHIAEoCVIMYXVkaW9Db250ZW50EiUKDmF1ZGlvX2R1cmF0aW9uGAggAS'
    'gHUg1hdWRpb0R1cmF0aW9uEhkKCGF1ZGlvX2lkGAkgASgJUgdhdWRpb0lkEkEKDGRpc3BsYXlf'
    'bW9kZRgKIAMoDjIeLmVhbWVfenNfYXBwLlRSQUpfRElTUExBWV9NT0RFUgtkaXNwbGF5TW9kZR'
    'JCCglzYXZlX21vZGUYCyABKA4yJS5lYW1lX3pzX2FwcC5UcmFqT3B0UmVxdWVzdC5TQVZFX01P'
    'REVSCHNhdmVNb2RlIioKCVNBVkVfTU9ERRIQCgxTQVZFX1JFUExBQ0UQABILCgdTQVZFX0FTEA'
    'E=');

@$core.Deprecated('Use trajPlayRequestDescriptor instead')
const TrajPlayRequest$json = {
  '1': 'TrajPlayRequest',
  '2': [
    {'1': 'cmd', '3': 1, '4': 1, '5': 5, '10': 'cmd'},
    {'1': 'file_name', '3': 2, '4': 1, '5': 9, '10': 'fileName'},
    {'1': 'speed', '3': 3, '4': 1, '5': 2, '10': 'speed'},
    {'1': 'smooth_level', '3': 4, '4': 1, '5': 5, '10': 'smoothLevel'},
    {'1': 'audio_content', '3': 5, '4': 1, '5': 9, '10': 'audioContent'},
    {'1': 'audio_id', '3': 6, '4': 1, '5': 9, '10': 'audioId'},
  ],
  '4': [TrajPlayRequest_CMD$json],
};

@$core.Deprecated('Use trajPlayRequestDescriptor instead')
const TrajPlayRequest_CMD$json = {
  '1': 'CMD',
  '2': [
    {'1': 'DEFAULT', '2': 0},
    {'1': 'PLAY', '2': 1},
  ],
};

/// Descriptor for `TrajPlayRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trajPlayRequestDescriptor = $convert.base64Decode(
    'Cg9UcmFqUGxheVJlcXVlc3QSEAoDY21kGAEgASgFUgNjbWQSGwoJZmlsZV9uYW1lGAIgASgJUg'
    'hmaWxlTmFtZRIUCgVzcGVlZBgDIAEoAlIFc3BlZWQSIQoMc21vb3RoX2xldmVsGAQgASgFUgtz'
    'bW9vdGhMZXZlbBIjCg1hdWRpb19jb250ZW50GAUgASgJUgxhdWRpb0NvbnRlbnQSGQoIYXVkaW'
    '9faWQYBiABKAlSB2F1ZGlvSWQiHAoDQ01EEgsKB0RFRkFVTFQQABIICgRQTEFZEAE=');

@$core.Deprecated('Use trajPlayResponseDescriptor instead')
const TrajPlayResponse$json = {
  '1': 'TrajPlayResponse',
  '2': [
    {'1': 'cmd_ack', '3': 1, '4': 1, '5': 5, '10': 'cmdAck'},
    {
      '1': 'result',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {'1': 'progress', '3': 3, '4': 1, '5': 2, '10': 'progress'},
    {'1': 'finished', '3': 4, '4': 1, '5': 8, '10': 'finished'},
  ],
};

/// Descriptor for `TrajPlayResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trajPlayResponseDescriptor = $convert.base64Decode(
    'ChBUcmFqUGxheVJlc3BvbnNlEhcKB2NtZF9hY2sYASABKAVSBmNtZEFjaxIrCgZyZXN1bHQYAi'
    'ABKAsyEy5lYW1lX3pzX2FwcC5SZXN1bHRSBnJlc3VsdBIaCghwcm9ncmVzcxgDIAEoAlIIcHJv'
    'Z3Jlc3MSGgoIZmluaXNoZWQYBCABKAhSCGZpbmlzaGVk');

@$core.Deprecated('Use trajPlayCmdRequestDescriptor instead')
const TrajPlayCmdRequest$json = {
  '1': 'TrajPlayCmdRequest',
  '2': [
    {'1': 'cmd', '3': 1, '4': 1, '5': 5, '10': 'cmd'},
    {'1': 'audio_content', '3': 2, '4': 1, '5': 9, '10': 'audioContent'},
    {'1': 'audio_id', '3': 3, '4': 1, '5': 9, '10': 'audioId'},
  ],
  '4': [TrajPlayCmdRequest_CMD$json],
};

@$core.Deprecated('Use trajPlayCmdRequestDescriptor instead')
const TrajPlayCmdRequest_CMD$json = {
  '1': 'CMD',
  '2': [
    {'1': 'DEFAULT', '2': 0},
    {'1': 'PAUSE', '2': 1},
    {'1': 'RESUME', '2': 2},
    {'1': 'RESET', '2': 3},
  ],
};

/// Descriptor for `TrajPlayCmdRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trajPlayCmdRequestDescriptor = $convert.base64Decode(
    'ChJUcmFqUGxheUNtZFJlcXVlc3QSEAoDY21kGAEgASgFUgNjbWQSIwoNYXVkaW9fY29udGVudB'
    'gCIAEoCVIMYXVkaW9Db250ZW50EhkKCGF1ZGlvX2lkGAMgASgJUgdhdWRpb0lkIjQKA0NNRBIL'
    'CgdERUZBVUxUEAASCQoFUEFVU0UQARIKCgZSRVNVTUUQAhIJCgVSRVNFVBAD');

@$core.Deprecated('Use movementRequestDescriptor instead')
const MovementRequest$json = {
  '1': 'MovementRequest',
  '2': [
    {'1': 'movement_id', '3': 1, '4': 1, '5': 5, '10': 'movementId'},
  ],
};

/// Descriptor for `MovementRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List movementRequestDescriptor = $convert.base64Decode(
    'Cg9Nb3ZlbWVudFJlcXVlc3QSHwoLbW92ZW1lbnRfaWQYASABKAVSCm1vdmVtZW50SWQ=');

@$core.Deprecated('Use movementResponseDescriptor instead')
const MovementResponse$json = {
  '1': 'MovementResponse',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {'1': 'movement_id', '3': 2, '4': 1, '5': 5, '10': 'movementId'},
    {'1': 'finished', '3': 3, '4': 1, '5': 8, '10': 'finished'},
  ],
};

/// Descriptor for `MovementResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List movementResponseDescriptor = $convert.base64Decode(
    'ChBNb3ZlbWVudFJlc3BvbnNlEisKBnJlc3VsdBgBIAEoCzITLmVhbWVfenNfYXBwLlJlc3VsdF'
    'IGcmVzdWx0Eh8KC21vdmVtZW50X2lkGAIgASgFUgptb3ZlbWVudElkEhoKCGZpbmlzaGVkGAMg'
    'ASgIUghmaW5pc2hlZA==');

@$core.Deprecated('Use movementMusicResponseDescriptor instead')
const MovementMusicResponse$json = {
  '1': 'MovementMusicResponse',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {'1': 'enable_music', '3': 2, '4': 1, '5': 8, '10': 'enableMusic'},
  ],
};

/// Descriptor for `MovementMusicResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List movementMusicResponseDescriptor = $convert.base64Decode(
    'ChVNb3ZlbWVudE11c2ljUmVzcG9uc2USKwoGcmVzdWx0GAEgASgLMhMuZWFtZV96c19hcHAuUm'
    'VzdWx0UgZyZXN1bHQSIQoMZW5hYmxlX211c2ljGAIgASgIUgtlbmFibGVNdXNpYw==');

@$core.Deprecated('Use movementMusicRequestDescriptor instead')
const MovementMusicRequest$json = {
  '1': 'MovementMusicRequest',
  '2': [
    {'1': 'enable_music', '3': 1, '4': 1, '5': 8, '10': 'enableMusic'},
  ],
};

/// Descriptor for `MovementMusicRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List movementMusicRequestDescriptor = $convert.base64Decode(
    'ChRNb3ZlbWVudE11c2ljUmVxdWVzdBIhCgxlbmFibGVfbXVzaWMYASABKAhSC2VuYWJsZU11c2'
    'lj');

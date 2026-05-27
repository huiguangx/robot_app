// This is a generated file - do not edit.
//
// Generated from robot.proto.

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

@$core.Deprecated('Use commandTypeDescriptor instead')
const CommandType$json = {
  '1': 'CommandType',
  '2': [
    {'1': 'COMMAND_TYPE_UNSPECIFIED', '2': 0},
    {'1': 'MOVE_FORWARD', '2': 1},
    {'1': 'MOVE_BACKWARD', '2': 2},
    {'1': 'TURN_LEFT', '2': 3},
    {'1': 'TURN_RIGHT', '2': 4},
    {'1': 'STOP', '2': 5},
    {'1': 'CUSTOM_ACTION', '2': 6},
  ],
};

/// Descriptor for `CommandType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List commandTypeDescriptor = $convert.base64Decode(
    'CgtDb21tYW5kVHlwZRIcChhDT01NQU5EX1RZUEVfVU5TUEVDSUZJRUQQABIQCgxNT1ZFX0ZPUl'
    'dBUkQQARIRCg1NT1ZFX0JBQ0tXQVJEEAISDQoJVFVSTl9MRUZUEAMSDgoKVFVSTl9SSUdIVBAE'
    'EggKBFNUT1AQBRIRCg1DVVNUT01fQUNUSU9OEAY=');

@$core.Deprecated('Use connectionStateDescriptor instead')
const ConnectionState$json = {
  '1': 'ConnectionState',
  '2': [
    {'1': 'CONNECTION_STATE_UNSPECIFIED', '2': 0},
    {'1': 'CONNECTED', '2': 1},
    {'1': 'DISCONNECTED', '2': 2},
    {'1': 'RECONNECTING', '2': 3},
  ],
};

/// Descriptor for `ConnectionState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List connectionStateDescriptor = $convert.base64Decode(
    'Cg9Db25uZWN0aW9uU3RhdGUSIAocQ09OTkVDVElPTl9TVEFURV9VTlNQRUNJRklFRBAAEg0KCU'
    'NPTk5FQ1RFRBABEhAKDERJU0NPTk5FQ1RFRBACEhAKDFJFQ09OTkVDVElORxAD');

@$core.Deprecated('Use wifiConfigRequestDescriptor instead')
const WifiConfigRequest$json = {
  '1': 'WifiConfigRequest',
  '2': [
    {'1': 'ssid', '3': 1, '4': 1, '5': 9, '10': 'ssid'},
    {'1': 'password', '3': 2, '4': 1, '5': 9, '10': 'password'},
  ],
};

/// Descriptor for `WifiConfigRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List wifiConfigRequestDescriptor = $convert.base64Decode(
    'ChFXaWZpQ29uZmlnUmVxdWVzdBISCgRzc2lkGAEgASgJUgRzc2lkEhoKCHBhc3N3b3JkGAIgAS'
    'gJUghwYXNzd29yZA==');

@$core.Deprecated('Use wifiConfigResponseDescriptor instead')
const WifiConfigResponse$json = {
  '1': 'WifiConfigResponse',
  '2': [
    {'1': 'success', '3': 1, '4': 1, '5': 8, '10': 'success'},
    {'1': 'message', '3': 2, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `WifiConfigResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List wifiConfigResponseDescriptor = $convert.base64Decode(
    'ChJXaWZpQ29uZmlnUmVzcG9uc2USGAoHc3VjY2VzcxgBIAEoCFIHc3VjY2VzcxIYCgdtZXNzYW'
    'dlGAIgASgJUgdtZXNzYWdl');

@$core.Deprecated('Use commandRequestDescriptor instead')
const CommandRequest$json = {
  '1': 'CommandRequest',
  '2': [
    {
      '1': 'type',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.robot.CommandType',
      '10': 'type'
    },
    {'1': 'parameters', '3': 2, '4': 3, '5': 1, '10': 'parameters'},
  ],
};

/// Descriptor for `CommandRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commandRequestDescriptor = $convert.base64Decode(
    'Cg5Db21tYW5kUmVxdWVzdBImCgR0eXBlGAEgASgOMhIucm9ib3QuQ29tbWFuZFR5cGVSBHR5cG'
    'USHgoKcGFyYW1ldGVycxgCIAMoAVIKcGFyYW1ldGVycw==');

@$core.Deprecated('Use commandResponseDescriptor instead')
const CommandResponse$json = {
  '1': 'CommandResponse',
  '2': [
    {'1': 'accepted', '3': 1, '4': 1, '5': 8, '10': 'accepted'},
    {'1': 'message', '3': 2, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `CommandResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commandResponseDescriptor = $convert.base64Decode(
    'Cg9Db21tYW5kUmVzcG9uc2USGgoIYWNjZXB0ZWQYASABKAhSCGFjY2VwdGVkEhgKB21lc3NhZ2'
    'UYAiABKAlSB21lc3NhZ2U=');

@$core.Deprecated('Use robotStatusDescriptor instead')
const RobotStatus$json = {
  '1': 'RobotStatus',
  '2': [
    {'1': 'battery_percent', '3': 1, '4': 1, '5': 1, '10': 'batteryPercent'},
    {
      '1': 'connection_state',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.robot.ConnectionState',
      '10': 'connectionState'
    },
    {
      '1': 'timestamp',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'timestamp'
    },
    {
      '1': 'joints',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.robot.JointState',
      '10': 'joints'
    },
  ],
};

/// Descriptor for `RobotStatus`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List robotStatusDescriptor = $convert.base64Decode(
    'CgtSb2JvdFN0YXR1cxInCg9iYXR0ZXJ5X3BlcmNlbnQYASABKAFSDmJhdHRlcnlQZXJjZW50Ek'
    'EKEGNvbm5lY3Rpb25fc3RhdGUYAiABKA4yFi5yb2JvdC5Db25uZWN0aW9uU3RhdGVSD2Nvbm5l'
    'Y3Rpb25TdGF0ZRI4Cgl0aW1lc3RhbXAYAyABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW'
    '1wUgl0aW1lc3RhbXASKQoGam9pbnRzGAQgAygLMhEucm9ib3QuSm9pbnRTdGF0ZVIGam9pbnRz');

@$core.Deprecated('Use jointStateDescriptor instead')
const JointState$json = {
  '1': 'JointState',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'angle', '3': 2, '4': 1, '5': 1, '10': 'angle'},
    {'1': 'velocity', '3': 3, '4': 1, '5': 1, '10': 'velocity'},
  ],
};

/// Descriptor for `JointState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List jointStateDescriptor = $convert.base64Decode(
    'CgpKb2ludFN0YXRlEhIKBG5hbWUYASABKAlSBG5hbWUSFAoFYW5nbGUYAiABKAFSBWFuZ2xlEh'
    'oKCHZlbG9jaXR5GAMgASgBUgh2ZWxvY2l0eQ==');

@$core.Deprecated('Use robotInfoDescriptor instead')
const RobotInfo$json = {
  '1': 'RobotInfo',
  '2': [
    {'1': 'model', '3': 1, '4': 1, '5': 9, '10': 'model'},
    {'1': 'firmware_version', '3': 2, '4': 1, '5': 9, '10': 'firmwareVersion'},
    {'1': 'serial_number', '3': 3, '4': 1, '5': 9, '10': 'serialNumber'},
  ],
};

/// Descriptor for `RobotInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List robotInfoDescriptor = $convert.base64Decode(
    'CglSb2JvdEluZm8SFAoFbW9kZWwYASABKAlSBW1vZGVsEikKEGZpcm13YXJlX3ZlcnNpb24YAi'
    'ABKAlSD2Zpcm13YXJlVmVyc2lvbhIjCg1zZXJpYWxfbnVtYmVyGAMgASgJUgxzZXJpYWxOdW1i'
    'ZXI=');

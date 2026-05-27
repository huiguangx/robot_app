// This is a generated file - do not edit.
//
// Generated from robot.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class CommandType extends $pb.ProtobufEnum {
  static const CommandType COMMAND_TYPE_UNSPECIFIED =
      CommandType._(0, _omitEnumNames ? '' : 'COMMAND_TYPE_UNSPECIFIED');
  static const CommandType MOVE_FORWARD =
      CommandType._(1, _omitEnumNames ? '' : 'MOVE_FORWARD');
  static const CommandType MOVE_BACKWARD =
      CommandType._(2, _omitEnumNames ? '' : 'MOVE_BACKWARD');
  static const CommandType TURN_LEFT =
      CommandType._(3, _omitEnumNames ? '' : 'TURN_LEFT');
  static const CommandType TURN_RIGHT =
      CommandType._(4, _omitEnumNames ? '' : 'TURN_RIGHT');
  static const CommandType STOP =
      CommandType._(5, _omitEnumNames ? '' : 'STOP');
  static const CommandType CUSTOM_ACTION =
      CommandType._(6, _omitEnumNames ? '' : 'CUSTOM_ACTION');

  static const $core.List<CommandType> values = <CommandType>[
    COMMAND_TYPE_UNSPECIFIED,
    MOVE_FORWARD,
    MOVE_BACKWARD,
    TURN_LEFT,
    TURN_RIGHT,
    STOP,
    CUSTOM_ACTION,
  ];

  static final $core.List<CommandType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static CommandType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CommandType._(super.value, super.name);
}

class ConnectionState extends $pb.ProtobufEnum {
  static const ConnectionState CONNECTION_STATE_UNSPECIFIED = ConnectionState._(
      0, _omitEnumNames ? '' : 'CONNECTION_STATE_UNSPECIFIED');
  static const ConnectionState CONNECTED =
      ConnectionState._(1, _omitEnumNames ? '' : 'CONNECTED');
  static const ConnectionState DISCONNECTED =
      ConnectionState._(2, _omitEnumNames ? '' : 'DISCONNECTED');
  static const ConnectionState RECONNECTING =
      ConnectionState._(3, _omitEnumNames ? '' : 'RECONNECTING');

  static const $core.List<ConnectionState> values = <ConnectionState>[
    CONNECTION_STATE_UNSPECIFIED,
    CONNECTED,
    DISCONNECTED,
    RECONNECTING,
  ];

  static final $core.List<ConnectionState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static ConnectionState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ConnectionState._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');

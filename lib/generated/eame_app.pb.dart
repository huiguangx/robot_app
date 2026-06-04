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

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'eame_app.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'eame_app.pbenum.dart';

class TtsCommand extends $pb.GeneratedMessage {
  factory TtsCommand({
    $core.String? senderIp,
    $core.String? id,
    $core.String? content,
    TtsCommand_TtsPriority? priority,
    TtsCommand_TtsMode? mode,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (id != null) result.id = id;
    if (content != null) result.content = content;
    if (priority != null) result.priority = priority;
    if (mode != null) result.mode = mode;
    return result;
  }

  TtsCommand._();

  factory TtsCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TtsCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TtsCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aOS(2, _omitFieldNames ? '' : 'id')
    ..aOS(3, _omitFieldNames ? '' : 'content')
    ..aE<TtsCommand_TtsPriority>(4, _omitFieldNames ? '' : 'priority',
        enumValues: TtsCommand_TtsPriority.values)
    ..aE<TtsCommand_TtsMode>(5, _omitFieldNames ? '' : 'mode',
        enumValues: TtsCommand_TtsMode.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TtsCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TtsCommand copyWith(void Function(TtsCommand) updates) =>
      super.copyWith((message) => updates(message as TtsCommand)) as TtsCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TtsCommand create() => TtsCommand._();
  @$core.override
  TtsCommand createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TtsCommand getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TtsCommand>(create);
  static TtsCommand? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get id => $_getSZ(1);
  @$pb.TagNumber(2)
  set id($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasId() => $_has(1);
  @$pb.TagNumber(2)
  void clearId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get content => $_getSZ(2);
  @$pb.TagNumber(3)
  set content($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasContent() => $_has(2);
  @$pb.TagNumber(3)
  void clearContent() => $_clearField(3);

  @$pb.TagNumber(4)
  TtsCommand_TtsPriority get priority => $_getN(3);
  @$pb.TagNumber(4)
  set priority(TtsCommand_TtsPriority value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasPriority() => $_has(3);
  @$pb.TagNumber(4)
  void clearPriority() => $_clearField(4);

  @$pb.TagNumber(5)
  TtsCommand_TtsMode get mode => $_getN(4);
  @$pb.TagNumber(5)
  set mode(TtsCommand_TtsMode value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasMode() => $_has(4);
  @$pb.TagNumber(5)
  void clearMode() => $_clearField(5);
}

class MediaInfo extends $pb.GeneratedMessage {
  factory MediaInfo({
    MediaInfo_MediaAction? action,
    MediaInfo_MediaState? state,
  }) {
    final result = create();
    if (action != null) result.action = action;
    if (state != null) result.state = state;
    return result;
  }

  MediaInfo._();

  factory MediaInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MediaInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MediaInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aE<MediaInfo_MediaAction>(1, _omitFieldNames ? '' : 'action',
        enumValues: MediaInfo_MediaAction.values)
    ..aE<MediaInfo_MediaState>(2, _omitFieldNames ? '' : 'state',
        enumValues: MediaInfo_MediaState.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MediaInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MediaInfo copyWith(void Function(MediaInfo) updates) =>
      super.copyWith((message) => updates(message as MediaInfo)) as MediaInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MediaInfo create() => MediaInfo._();
  @$core.override
  MediaInfo createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static MediaInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MediaInfo>(create);
  static MediaInfo? _defaultInstance;

  @$pb.TagNumber(1)
  MediaInfo_MediaAction get action => $_getN(0);
  @$pb.TagNumber(1)
  set action(MediaInfo_MediaAction value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAction() => $_has(0);
  @$pb.TagNumber(1)
  void clearAction() => $_clearField(1);

  @$pb.TagNumber(2)
  MediaInfo_MediaState get state => $_getN(1);
  @$pb.TagNumber(2)
  set state(MediaInfo_MediaState value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasState() => $_has(1);
  @$pb.TagNumber(2)
  void clearState() => $_clearField(2);
}

class VoiceConfigInfo extends $pb.GeneratedMessage {
  factory VoiceConfigInfo({
    $core.String? data,
    $core.String? modelData,
    Result? result,
  }) {
    final result$ = create();
    if (data != null) result$.data = data;
    if (modelData != null) result$.modelData = modelData;
    if (result != null) result$.result = result;
    return result$;
  }

  VoiceConfigInfo._();

  factory VoiceConfigInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory VoiceConfigInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VoiceConfigInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'data')
    ..aOS(2, _omitFieldNames ? '' : 'modelData')
    ..aOM<Result>(3, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VoiceConfigInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VoiceConfigInfo copyWith(void Function(VoiceConfigInfo) updates) =>
      super.copyWith((message) => updates(message as VoiceConfigInfo))
          as VoiceConfigInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VoiceConfigInfo create() => VoiceConfigInfo._();
  @$core.override
  VoiceConfigInfo createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static VoiceConfigInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<VoiceConfigInfo>(create);
  static VoiceConfigInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get data => $_getSZ(0);
  @$pb.TagNumber(1)
  set data($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasData() => $_has(0);
  @$pb.TagNumber(1)
  void clearData() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get modelData => $_getSZ(1);
  @$pb.TagNumber(2)
  set modelData($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasModelData() => $_has(1);
  @$pb.TagNumber(2)
  void clearModelData() => $_clearField(2);

  @$pb.TagNumber(3)
  Result get result => $_getN(2);
  @$pb.TagNumber(3)
  set result(Result value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasResult() => $_has(2);
  @$pb.TagNumber(3)
  void clearResult() => $_clearField(3);
  @$pb.TagNumber(3)
  Result ensureResult() => $_ensure(2);
}

class SetVoiceConfig_Request extends $pb.GeneratedMessage {
  factory SetVoiceConfig_Request({
    $core.String? data,
    $core.String? modelData,
  }) {
    final result = create();
    if (data != null) result.data = data;
    if (modelData != null) result.modelData = modelData;
    return result;
  }

  SetVoiceConfig_Request._();

  factory SetVoiceConfig_Request.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetVoiceConfig_Request.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetVoiceConfig_Request',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'data')
    ..aOS(2, _omitFieldNames ? '' : 'modelData')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetVoiceConfig_Request clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetVoiceConfig_Request copyWith(
          void Function(SetVoiceConfig_Request) updates) =>
      super.copyWith((message) => updates(message as SetVoiceConfig_Request))
          as SetVoiceConfig_Request;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetVoiceConfig_Request create() => SetVoiceConfig_Request._();
  @$core.override
  SetVoiceConfig_Request createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SetVoiceConfig_Request getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetVoiceConfig_Request>(create);
  static SetVoiceConfig_Request? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get data => $_getSZ(0);
  @$pb.TagNumber(1)
  set data($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasData() => $_has(0);
  @$pb.TagNumber(1)
  void clearData() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get modelData => $_getSZ(1);
  @$pb.TagNumber(2)
  set modelData($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasModelData() => $_has(1);
  @$pb.TagNumber(2)
  void clearModelData() => $_clearField(2);
}

/// 【消息】切换运动模式请求
class CheckoutMode_request extends $pb.GeneratedMessage {
  factory CheckoutMode_request({
    $core.String? senderIp,
    $core.int? mode,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (mode != null) result.mode = mode;
    return result;
  }

  CheckoutMode_request._();

  factory CheckoutMode_request.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CheckoutMode_request.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CheckoutMode_request',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aI(2, _omitFieldNames ? '' : 'mode')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckoutMode_request clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckoutMode_request copyWith(void Function(CheckoutMode_request) updates) =>
      super.copyWith((message) => updates(message as CheckoutMode_request))
          as CheckoutMode_request;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CheckoutMode_request create() => CheckoutMode_request._();
  @$core.override
  CheckoutMode_request createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CheckoutMode_request getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CheckoutMode_request>(create);
  static CheckoutMode_request? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get mode => $_getIZ(1);
  @$pb.TagNumber(2)
  set mode($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMode() => $_has(1);
  @$pb.TagNumber(2)
  void clearMode() => $_clearField(2);
}

class Action extends $pb.GeneratedMessage {
  factory Action({
    $core.int? duration,
    $core.int? robotFsm,
    $core.Iterable<$core.double>? velDes,
    $core.Iterable<$core.double>? rpyDes,
    $core.double? bodyHeight,
    $core.double? stepHeight,
  }) {
    final result = create();
    if (duration != null) result.duration = duration;
    if (robotFsm != null) result.robotFsm = robotFsm;
    if (velDes != null) result.velDes.addAll(velDes);
    if (rpyDes != null) result.rpyDes.addAll(rpyDes);
    if (bodyHeight != null) result.bodyHeight = bodyHeight;
    if (stepHeight != null) result.stepHeight = stepHeight;
    return result;
  }

  Action._();

  factory Action.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Action.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Action',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'duration')
    ..aI(2, _omitFieldNames ? '' : 'robotFsm')
    ..p<$core.double>(3, _omitFieldNames ? '' : 'velDes', $pb.PbFieldType.KF)
    ..p<$core.double>(4, _omitFieldNames ? '' : 'rpyDes', $pb.PbFieldType.KF)
    ..aD(5, _omitFieldNames ? '' : 'bodyHeight', fieldType: $pb.PbFieldType.OF)
    ..aD(6, _omitFieldNames ? '' : 'stepHeight', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Action clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Action copyWith(void Function(Action) updates) =>
      super.copyWith((message) => updates(message as Action)) as Action;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Action create() => Action._();
  @$core.override
  Action createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Action getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Action>(create);
  static Action? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get duration => $_getIZ(0);
  @$pb.TagNumber(1)
  set duration($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDuration() => $_has(0);
  @$pb.TagNumber(1)
  void clearDuration() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get robotFsm => $_getIZ(1);
  @$pb.TagNumber(2)
  set robotFsm($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRobotFsm() => $_has(1);
  @$pb.TagNumber(2)
  void clearRobotFsm() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.double> get velDes => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<$core.double> get rpyDes => $_getList(3);

  @$pb.TagNumber(5)
  $core.double get bodyHeight => $_getN(4);
  @$pb.TagNumber(5)
  set bodyHeight($core.double value) => $_setFloat(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBodyHeight() => $_has(4);
  @$pb.TagNumber(5)
  void clearBodyHeight() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.double get stepHeight => $_getN(5);
  @$pb.TagNumber(6)
  set stepHeight($core.double value) => $_setFloat(5, value);
  @$pb.TagNumber(6)
  $core.bool hasStepHeight() => $_has(5);
  @$pb.TagNumber(6)
  void clearStepHeight() => $_clearField(6);
}

class MotionOrderSpeedRatio extends $pb.GeneratedMessage {
  factory MotionOrderSpeedRatio({
    $core.int? orderId,
    $core.double? speedRatio,
  }) {
    final result = create();
    if (orderId != null) result.orderId = orderId;
    if (speedRatio != null) result.speedRatio = speedRatio;
    return result;
  }

  MotionOrderSpeedRatio._();

  factory MotionOrderSpeedRatio.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MotionOrderSpeedRatio.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MotionOrderSpeedRatio',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'orderId', fieldType: $pb.PbFieldType.OF3)
    ..aD(2, _omitFieldNames ? '' : 'speedRatio', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MotionOrderSpeedRatio clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MotionOrderSpeedRatio copyWith(
          void Function(MotionOrderSpeedRatio) updates) =>
      super.copyWith((message) => updates(message as MotionOrderSpeedRatio))
          as MotionOrderSpeedRatio;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MotionOrderSpeedRatio create() => MotionOrderSpeedRatio._();
  @$core.override
  MotionOrderSpeedRatio createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static MotionOrderSpeedRatio getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MotionOrderSpeedRatio>(create);
  static MotionOrderSpeedRatio? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get orderId => $_getIZ(0);
  @$pb.TagNumber(1)
  set orderId($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOrderId() => $_has(0);
  @$pb.TagNumber(1)
  void clearOrderId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get speedRatio => $_getN(1);
  @$pb.TagNumber(2)
  set speedRatio($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSpeedRatio() => $_has(1);
  @$pb.TagNumber(2)
  void clearSpeedRatio() => $_clearField(2);
}

class MotionOrderSpeedConfig extends $pb.GeneratedMessage {
  factory MotionOrderSpeedConfig({
    $core.Iterable<MotionOrderSpeedRatio>? configs,
  }) {
    final result = create();
    if (configs != null) result.configs.addAll(configs);
    return result;
  }

  MotionOrderSpeedConfig._();

  factory MotionOrderSpeedConfig.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MotionOrderSpeedConfig.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MotionOrderSpeedConfig',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..pPM<MotionOrderSpeedRatio>(1, _omitFieldNames ? '' : 'configs',
        subBuilder: MotionOrderSpeedRatio.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MotionOrderSpeedConfig clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MotionOrderSpeedConfig copyWith(
          void Function(MotionOrderSpeedConfig) updates) =>
      super.copyWith((message) => updates(message as MotionOrderSpeedConfig))
          as MotionOrderSpeedConfig;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MotionOrderSpeedConfig create() => MotionOrderSpeedConfig._();
  @$core.override
  MotionOrderSpeedConfig createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static MotionOrderSpeedConfig getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MotionOrderSpeedConfig>(create);
  static MotionOrderSpeedConfig? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<MotionOrderSpeedRatio> get configs => $_getList(0);
}

/// 【消息】结果
class Result extends $pb.GeneratedMessage {
  factory Result({
    $core.int? code,
    $core.String? message,
  }) {
    final result = create();
    if (code != null) result.code = code;
    if (message != null) result.message = message;
    return result;
  }

  Result._();

  factory Result.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Result.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Result',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'code', fieldType: $pb.PbFieldType.OF3)
    ..aOS(2, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Result clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Result copyWith(void Function(Result) updates) =>
      super.copyWith((message) => updates(message as Result)) as Result;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Result create() => Result._();
  @$core.override
  Result createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Result getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Result>(create);
  static Result? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get code => $_getIZ(0);
  @$pb.TagNumber(1)
  set code($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get message => $_getSZ(1);
  @$pb.TagNumber(2)
  set message($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMessage() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessage() => $_clearField(2);
}

/// app左右摇杆控制
/// horizontal简写H（水平），app水平向右为x正方向
/// vertical简写V（垂直），app垂直向下为y正方向
class Rocker extends $pb.GeneratedMessage {
  factory Rocker({
    $core.String? senderIp,
    $core.double? leftH,
    $core.double? leftV,
    $core.double? rightH,
    $core.double? rightV,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (leftH != null) result.leftH = leftH;
    if (leftV != null) result.leftV = leftV;
    if (rightH != null) result.rightH = rightH;
    if (rightV != null) result.rightV = rightV;
    return result;
  }

  Rocker._();

  factory Rocker.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Rocker.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Rocker',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aD(2, _omitFieldNames ? '' : 'leftH')
    ..aD(3, _omitFieldNames ? '' : 'leftV')
    ..aD(4, _omitFieldNames ? '' : 'rightH')
    ..aD(5, _omitFieldNames ? '' : 'rightV')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Rocker clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Rocker copyWith(void Function(Rocker) updates) =>
      super.copyWith((message) => updates(message as Rocker)) as Rocker;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Rocker create() => Rocker._();
  @$core.override
  Rocker createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Rocker getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Rocker>(create);
  static Rocker? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get leftH => $_getN(1);
  @$pb.TagNumber(2)
  set leftH($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLeftH() => $_has(1);
  @$pb.TagNumber(2)
  void clearLeftH() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get leftV => $_getN(2);
  @$pb.TagNumber(3)
  set leftV($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLeftV() => $_has(2);
  @$pb.TagNumber(3)
  void clearLeftV() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get rightH => $_getN(3);
  @$pb.TagNumber(4)
  set rightH($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRightH() => $_has(3);
  @$pb.TagNumber(4)
  void clearRightH() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get rightV => $_getN(4);
  @$pb.TagNumber(5)
  set rightV($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRightV() => $_has(4);
  @$pb.TagNumber(5)
  void clearRightV() => $_clearField(5);
}

class HeadCtlNew extends $pb.GeneratedMessage {
  factory HeadCtlNew({
    $core.String? senderIp,
    $core.int? buttonType,
    $core.bool? buttonState,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (buttonType != null) result.buttonType = buttonType;
    if (buttonState != null) result.buttonState = buttonState;
    return result;
  }

  HeadCtlNew._();

  factory HeadCtlNew.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory HeadCtlNew.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HeadCtlNew',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aI(2, _omitFieldNames ? '' : 'buttonType')
    ..aOB(3, _omitFieldNames ? '' : 'buttonState')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HeadCtlNew clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HeadCtlNew copyWith(void Function(HeadCtlNew) updates) =>
      super.copyWith((message) => updates(message as HeadCtlNew)) as HeadCtlNew;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static HeadCtlNew create() => HeadCtlNew._();
  @$core.override
  HeadCtlNew createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static HeadCtlNew getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HeadCtlNew>(create);
  static HeadCtlNew? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get buttonType => $_getIZ(1);
  @$pb.TagNumber(2)
  set buttonType($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasButtonType() => $_has(1);
  @$pb.TagNumber(2)
  void clearButtonType() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get buttonState => $_getBF(2);
  @$pb.TagNumber(3)
  set buttonState($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasButtonState() => $_has(2);
  @$pb.TagNumber(3)
  void clearButtonState() => $_clearField(3);
}

class ArmCtrl extends $pb.GeneratedMessage {
  factory ArmCtrl({
    $core.String? senderIp,
    $core.int? armType,
    $core.int? jntIndex,
    $core.int? buttonType,
    $core.bool? buttonState,
    $core.int? speedLevel,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (armType != null) result.armType = armType;
    if (jntIndex != null) result.jntIndex = jntIndex;
    if (buttonType != null) result.buttonType = buttonType;
    if (buttonState != null) result.buttonState = buttonState;
    if (speedLevel != null) result.speedLevel = speedLevel;
    return result;
  }

  ArmCtrl._();

  factory ArmCtrl.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ArmCtrl.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArmCtrl',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aI(2, _omitFieldNames ? '' : 'armType')
    ..aI(3, _omitFieldNames ? '' : 'jntIndex')
    ..aI(4, _omitFieldNames ? '' : 'buttonType')
    ..aOB(5, _omitFieldNames ? '' : 'buttonState')
    ..aI(6, _omitFieldNames ? '' : 'speedLevel')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArmCtrl clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArmCtrl copyWith(void Function(ArmCtrl) updates) =>
      super.copyWith((message) => updates(message as ArmCtrl)) as ArmCtrl;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ArmCtrl create() => ArmCtrl._();
  @$core.override
  ArmCtrl createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ArmCtrl getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ArmCtrl>(create);
  static ArmCtrl? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get armType => $_getIZ(1);
  @$pb.TagNumber(2)
  set armType($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasArmType() => $_has(1);
  @$pb.TagNumber(2)
  void clearArmType() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get jntIndex => $_getIZ(2);
  @$pb.TagNumber(3)
  set jntIndex($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasJntIndex() => $_has(2);
  @$pb.TagNumber(3)
  void clearJntIndex() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get buttonType => $_getIZ(3);
  @$pb.TagNumber(4)
  set buttonType($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasButtonType() => $_has(3);
  @$pb.TagNumber(4)
  void clearButtonType() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get buttonState => $_getBF(4);
  @$pb.TagNumber(5)
  set buttonState($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasButtonState() => $_has(4);
  @$pb.TagNumber(5)
  void clearButtonState() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get speedLevel => $_getIZ(5);
  @$pb.TagNumber(6)
  set speedLevel($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSpeedLevel() => $_has(5);
  @$pb.TagNumber(6)
  void clearSpeedLevel() => $_clearField(6);
}

class EmptyRequest extends $pb.GeneratedMessage {
  factory EmptyRequest({
    $core.String? senderIp,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    return result;
  }

  EmptyRequest._();

  factory EmptyRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory EmptyRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EmptyRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmptyRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmptyRequest copyWith(void Function(EmptyRequest) updates) =>
      super.copyWith((message) => updates(message as EmptyRequest))
          as EmptyRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static EmptyRequest create() => EmptyRequest._();
  @$core.override
  EmptyRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static EmptyRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EmptyRequest>(create);
  static EmptyRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);
}

class VelRatio extends $pb.GeneratedMessage {
  factory VelRatio({
    $core.double? xForward,
    $core.double? xBackward,
    $core.double? y,
    $core.double? yaw,
  }) {
    final result = create();
    if (xForward != null) result.xForward = xForward;
    if (xBackward != null) result.xBackward = xBackward;
    if (y != null) result.y = y;
    if (yaw != null) result.yaw = yaw;
    return result;
  }

  VelRatio._();

  factory VelRatio.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory VelRatio.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VelRatio',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aD(1, _omitFieldNames ? '' : 'xForward', fieldType: $pb.PbFieldType.OF)
    ..aD(2, _omitFieldNames ? '' : 'xBackward', fieldType: $pb.PbFieldType.OF)
    ..aD(3, _omitFieldNames ? '' : 'y', fieldType: $pb.PbFieldType.OF)
    ..aD(4, _omitFieldNames ? '' : 'yaw', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VelRatio clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VelRatio copyWith(void Function(VelRatio) updates) =>
      super.copyWith((message) => updates(message as VelRatio)) as VelRatio;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VelRatio create() => VelRatio._();
  @$core.override
  VelRatio createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static VelRatio getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<VelRatio>(create);
  static VelRatio? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get xForward => $_getN(0);
  @$pb.TagNumber(1)
  set xForward($core.double value) => $_setFloat(0, value);
  @$pb.TagNumber(1)
  $core.bool hasXForward() => $_has(0);
  @$pb.TagNumber(1)
  void clearXForward() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get xBackward => $_getN(1);
  @$pb.TagNumber(2)
  set xBackward($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasXBackward() => $_has(1);
  @$pb.TagNumber(2)
  void clearXBackward() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get y => $_getN(2);
  @$pb.TagNumber(3)
  set y($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasY() => $_has(2);
  @$pb.TagNumber(3)
  void clearY() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get yaw => $_getN(3);
  @$pb.TagNumber(4)
  set yaw($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasYaw() => $_has(3);
  @$pb.TagNumber(4)
  void clearYaw() => $_clearField(4);
}

class GaitVelRatio extends $pb.GeneratedMessage {
  factory GaitVelRatio({
    $core.int? gaitId,
    VelRatio? velRation,
  }) {
    final result = create();
    if (gaitId != null) result.gaitId = gaitId;
    if (velRation != null) result.velRation = velRation;
    return result;
  }

  GaitVelRatio._();

  factory GaitVelRatio.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GaitVelRatio.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GaitVelRatio',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'gaitId', fieldType: $pb.PbFieldType.OF3)
    ..aOM<VelRatio>(2, _omitFieldNames ? '' : 'velRation',
        subBuilder: VelRatio.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GaitVelRatio clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GaitVelRatio copyWith(void Function(GaitVelRatio) updates) =>
      super.copyWith((message) => updates(message as GaitVelRatio))
          as GaitVelRatio;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GaitVelRatio create() => GaitVelRatio._();
  @$core.override
  GaitVelRatio createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GaitVelRatio getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GaitVelRatio>(create);
  static GaitVelRatio? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get gaitId => $_getIZ(0);
  @$pb.TagNumber(1)
  set gaitId($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGaitId() => $_has(0);
  @$pb.TagNumber(1)
  void clearGaitId() => $_clearField(1);

  @$pb.TagNumber(2)
  VelRatio get velRation => $_getN(1);
  @$pb.TagNumber(2)
  set velRation(VelRatio value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasVelRation() => $_has(1);
  @$pb.TagNumber(2)
  void clearVelRation() => $_clearField(2);
  @$pb.TagNumber(2)
  VelRatio ensureVelRation() => $_ensure(1);
}

class SetGaitVelRatioArray extends $pb.GeneratedMessage {
  factory SetGaitVelRatioArray({
    $core.Iterable<GaitVelRatio>? ratioArray,
  }) {
    final result = create();
    if (ratioArray != null) result.ratioArray.addAll(ratioArray);
    return result;
  }

  SetGaitVelRatioArray._();

  factory SetGaitVelRatioArray.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetGaitVelRatioArray.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetGaitVelRatioArray',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..pPM<GaitVelRatio>(1, _omitFieldNames ? '' : 'ratioArray',
        subBuilder: GaitVelRatio.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetGaitVelRatioArray clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetGaitVelRatioArray copyWith(void Function(SetGaitVelRatioArray) updates) =>
      super.copyWith((message) => updates(message as SetGaitVelRatioArray))
          as SetGaitVelRatioArray;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetGaitVelRatioArray create() => SetGaitVelRatioArray._();
  @$core.override
  SetGaitVelRatioArray createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SetGaitVelRatioArray getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetGaitVelRatioArray>(create);
  static SetGaitVelRatioArray? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<GaitVelRatio> get ratioArray => $_getList(0);
}

class VelRatioCfg extends $pb.GeneratedMessage {
  factory VelRatioCfg({
    VelRatio? current,
    VelRatio? min,
    VelRatio? max,
  }) {
    final result = create();
    if (current != null) result.current = current;
    if (min != null) result.min = min;
    if (max != null) result.max = max;
    return result;
  }

  VelRatioCfg._();

  factory VelRatioCfg.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory VelRatioCfg.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VelRatioCfg',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<VelRatio>(1, _omitFieldNames ? '' : 'current',
        subBuilder: VelRatio.create)
    ..aOM<VelRatio>(2, _omitFieldNames ? '' : 'min',
        subBuilder: VelRatio.create)
    ..aOM<VelRatio>(3, _omitFieldNames ? '' : 'max',
        subBuilder: VelRatio.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VelRatioCfg clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VelRatioCfg copyWith(void Function(VelRatioCfg) updates) =>
      super.copyWith((message) => updates(message as VelRatioCfg))
          as VelRatioCfg;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VelRatioCfg create() => VelRatioCfg._();
  @$core.override
  VelRatioCfg createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static VelRatioCfg getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<VelRatioCfg>(create);
  static VelRatioCfg? _defaultInstance;

  @$pb.TagNumber(1)
  VelRatio get current => $_getN(0);
  @$pb.TagNumber(1)
  set current(VelRatio value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCurrent() => $_has(0);
  @$pb.TagNumber(1)
  void clearCurrent() => $_clearField(1);
  @$pb.TagNumber(1)
  VelRatio ensureCurrent() => $_ensure(0);

  @$pb.TagNumber(2)
  VelRatio get min => $_getN(1);
  @$pb.TagNumber(2)
  set min(VelRatio value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMin() => $_has(1);
  @$pb.TagNumber(2)
  void clearMin() => $_clearField(2);
  @$pb.TagNumber(2)
  VelRatio ensureMin() => $_ensure(1);

  @$pb.TagNumber(3)
  VelRatio get max => $_getN(2);
  @$pb.TagNumber(3)
  set max(VelRatio value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasMax() => $_has(2);
  @$pb.TagNumber(3)
  void clearMax() => $_clearField(3);
  @$pb.TagNumber(3)
  VelRatio ensureMax() => $_ensure(2);
}

class GaitVelRatioCfg extends $pb.GeneratedMessage {
  factory GaitVelRatioCfg({
    $core.int? gaitId,
    VelRatioCfg? velRatioCfg,
  }) {
    final result = create();
    if (gaitId != null) result.gaitId = gaitId;
    if (velRatioCfg != null) result.velRatioCfg = velRatioCfg;
    return result;
  }

  GaitVelRatioCfg._();

  factory GaitVelRatioCfg.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GaitVelRatioCfg.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GaitVelRatioCfg',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'gaitId', fieldType: $pb.PbFieldType.OF3)
    ..aOM<VelRatioCfg>(2, _omitFieldNames ? '' : 'velRatioCfg',
        subBuilder: VelRatioCfg.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GaitVelRatioCfg clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GaitVelRatioCfg copyWith(void Function(GaitVelRatioCfg) updates) =>
      super.copyWith((message) => updates(message as GaitVelRatioCfg))
          as GaitVelRatioCfg;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GaitVelRatioCfg create() => GaitVelRatioCfg._();
  @$core.override
  GaitVelRatioCfg createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GaitVelRatioCfg getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GaitVelRatioCfg>(create);
  static GaitVelRatioCfg? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get gaitId => $_getIZ(0);
  @$pb.TagNumber(1)
  set gaitId($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGaitId() => $_has(0);
  @$pb.TagNumber(1)
  void clearGaitId() => $_clearField(1);

  @$pb.TagNumber(2)
  VelRatioCfg get velRatioCfg => $_getN(1);
  @$pb.TagNumber(2)
  set velRatioCfg(VelRatioCfg value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasVelRatioCfg() => $_has(1);
  @$pb.TagNumber(2)
  void clearVelRatioCfg() => $_clearField(2);
  @$pb.TagNumber(2)
  VelRatioCfg ensureVelRatioCfg() => $_ensure(1);
}

class GetGaitVelRatioCfgArray extends $pb.GeneratedMessage {
  factory GetGaitVelRatioCfgArray({
    $core.Iterable<GaitVelRatioCfg>? ratioCfgArray,
    Result? result,
  }) {
    final result$ = create();
    if (ratioCfgArray != null) result$.ratioCfgArray.addAll(ratioCfgArray);
    if (result != null) result$.result = result;
    return result$;
  }

  GetGaitVelRatioCfgArray._();

  factory GetGaitVelRatioCfgArray.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetGaitVelRatioCfgArray.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetGaitVelRatioCfgArray',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..pPM<GaitVelRatioCfg>(1, _omitFieldNames ? '' : 'ratioCfgArray',
        subBuilder: GaitVelRatioCfg.create)
    ..aOM<Result>(2, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetGaitVelRatioCfgArray clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetGaitVelRatioCfgArray copyWith(
          void Function(GetGaitVelRatioCfgArray) updates) =>
      super.copyWith((message) => updates(message as GetGaitVelRatioCfgArray))
          as GetGaitVelRatioCfgArray;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetGaitVelRatioCfgArray create() => GetGaitVelRatioCfgArray._();
  @$core.override
  GetGaitVelRatioCfgArray createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetGaitVelRatioCfgArray getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetGaitVelRatioCfgArray>(create);
  static GetGaitVelRatioCfgArray? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<GaitVelRatioCfg> get ratioCfgArray => $_getList(0);

  @$pb.TagNumber(2)
  Result get result => $_getN(1);
  @$pb.TagNumber(2)
  set result(Result value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasResult() => $_has(1);
  @$pb.TagNumber(2)
  void clearResult() => $_clearField(2);
  @$pb.TagNumber(2)
  Result ensureResult() => $_ensure(1);
}

class Volume extends $pb.GeneratedMessage {
  factory Volume({
    $core.String? senderIp,
    $core.int? volume,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (volume != null) result.volume = volume;
    return result;
  }

  Volume._();

  factory Volume.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Volume.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Volume',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aI(2, _omitFieldNames ? '' : 'volume')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Volume clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Volume copyWith(void Function(Volume) updates) =>
      super.copyWith((message) => updates(message as Volume)) as Volume;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Volume create() => Volume._();
  @$core.override
  Volume createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Volume getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Volume>(create);
  static Volume? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get volume => $_getIZ(1);
  @$pb.TagNumber(2)
  set volume($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVolume() => $_has(1);
  @$pb.TagNumber(2)
  void clearVolume() => $_clearField(2);
}

class VolumeResponse extends $pb.GeneratedMessage {
  factory VolumeResponse({
    $core.int? volume,
    Result? result,
  }) {
    final result$ = create();
    if (volume != null) result$.volume = volume;
    if (result != null) result$.result = result;
    return result$;
  }

  VolumeResponse._();

  factory VolumeResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory VolumeResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VolumeResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'volume')
    ..aOM<Result>(2, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VolumeResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VolumeResponse copyWith(void Function(VolumeResponse) updates) =>
      super.copyWith((message) => updates(message as VolumeResponse))
          as VolumeResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VolumeResponse create() => VolumeResponse._();
  @$core.override
  VolumeResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static VolumeResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<VolumeResponse>(create);
  static VolumeResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get volume => $_getIZ(0);
  @$pb.TagNumber(1)
  set volume($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVolume() => $_has(0);
  @$pb.TagNumber(1)
  void clearVolume() => $_clearField(1);

  @$pb.TagNumber(2)
  Result get result => $_getN(1);
  @$pb.TagNumber(2)
  set result(Result value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasResult() => $_has(1);
  @$pb.TagNumber(2)
  void clearResult() => $_clearField(2);
  @$pb.TagNumber(2)
  Result ensureResult() => $_ensure(1);
}

class HeadSpeed extends $pb.GeneratedMessage {
  factory HeadSpeed({
    $core.String? senderIp,
    HEAD_SPEED_GEAR? headSpeedGear,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (headSpeedGear != null) result.headSpeedGear = headSpeedGear;
    return result;
  }

  HeadSpeed._();

  factory HeadSpeed.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory HeadSpeed.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HeadSpeed',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aE<HEAD_SPEED_GEAR>(2, _omitFieldNames ? '' : 'headSpeedGear',
        enumValues: HEAD_SPEED_GEAR.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HeadSpeed clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HeadSpeed copyWith(void Function(HeadSpeed) updates) =>
      super.copyWith((message) => updates(message as HeadSpeed)) as HeadSpeed;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static HeadSpeed create() => HeadSpeed._();
  @$core.override
  HeadSpeed createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static HeadSpeed getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HeadSpeed>(create);
  static HeadSpeed? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  HEAD_SPEED_GEAR get headSpeedGear => $_getN(1);
  @$pb.TagNumber(2)
  set headSpeedGear(HEAD_SPEED_GEAR value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasHeadSpeedGear() => $_has(1);
  @$pb.TagNumber(2)
  void clearHeadSpeedGear() => $_clearField(2);
}

class HeadSpeedResponse extends $pb.GeneratedMessage {
  factory HeadSpeedResponse({
    HEAD_SPEED_GEAR? headSpeedGear,
    Result? result,
  }) {
    final result$ = create();
    if (headSpeedGear != null) result$.headSpeedGear = headSpeedGear;
    if (result != null) result$.result = result;
    return result$;
  }

  HeadSpeedResponse._();

  factory HeadSpeedResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory HeadSpeedResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HeadSpeedResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aE<HEAD_SPEED_GEAR>(1, _omitFieldNames ? '' : 'headSpeedGear',
        enumValues: HEAD_SPEED_GEAR.values)
    ..aOM<Result>(2, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HeadSpeedResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HeadSpeedResponse copyWith(void Function(HeadSpeedResponse) updates) =>
      super.copyWith((message) => updates(message as HeadSpeedResponse))
          as HeadSpeedResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static HeadSpeedResponse create() => HeadSpeedResponse._();
  @$core.override
  HeadSpeedResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static HeadSpeedResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HeadSpeedResponse>(create);
  static HeadSpeedResponse? _defaultInstance;

  @$pb.TagNumber(1)
  HEAD_SPEED_GEAR get headSpeedGear => $_getN(0);
  @$pb.TagNumber(1)
  set headSpeedGear(HEAD_SPEED_GEAR value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHeadSpeedGear() => $_has(0);
  @$pb.TagNumber(1)
  void clearHeadSpeedGear() => $_clearField(1);

  @$pb.TagNumber(2)
  Result get result => $_getN(1);
  @$pb.TagNumber(2)
  set result(Result value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasResult() => $_has(1);
  @$pb.TagNumber(2)
  void clearResult() => $_clearField(2);
  @$pb.TagNumber(2)
  Result ensureResult() => $_ensure(1);
}

/// 【消息】电池信息
class BatteryState extends $pb.GeneratedMessage {
  factory BatteryState({
    $core.int? percentage,
    $core.int? health,
    $core.int? state,
    $core.bool? charging,
  }) {
    final result = create();
    if (percentage != null) result.percentage = percentage;
    if (health != null) result.health = health;
    if (state != null) result.state = state;
    if (charging != null) result.charging = charging;
    return result;
  }

  BatteryState._();

  factory BatteryState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BatteryState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BatteryState',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'percentage', fieldType: $pb.PbFieldType.OF3)
    ..aI(2, _omitFieldNames ? '' : 'health', fieldType: $pb.PbFieldType.OF3)
    ..aI(3, _omitFieldNames ? '' : 'state', fieldType: $pb.PbFieldType.OF3)
    ..aOB(4, _omitFieldNames ? '' : 'charging')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatteryState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BatteryState copyWith(void Function(BatteryState) updates) =>
      super.copyWith((message) => updates(message as BatteryState))
          as BatteryState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BatteryState create() => BatteryState._();
  @$core.override
  BatteryState createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static BatteryState getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BatteryState>(create);
  static BatteryState? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get percentage => $_getIZ(0);
  @$pb.TagNumber(1)
  set percentage($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPercentage() => $_has(0);
  @$pb.TagNumber(1)
  void clearPercentage() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get health => $_getIZ(1);
  @$pb.TagNumber(2)
  set health($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHealth() => $_has(1);
  @$pb.TagNumber(2)
  void clearHealth() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get state => $_getIZ(2);
  @$pb.TagNumber(3)
  set state($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasState() => $_has(2);
  @$pb.TagNumber(3)
  void clearState() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get charging => $_getBF(3);
  @$pb.TagNumber(4)
  set charging($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCharging() => $_has(3);
  @$pb.TagNumber(4)
  void clearCharging() => $_clearField(4);
}

class DetectionBox extends $pb.GeneratedMessage {
  factory DetectionBox({
    $core.int? x,
    $core.int? y,
    $core.int? width,
    $core.int? height,
    $core.bool? tracking,
    $core.int? type,
  }) {
    final result = create();
    if (x != null) result.x = x;
    if (y != null) result.y = y;
    if (width != null) result.width = width;
    if (height != null) result.height = height;
    if (tracking != null) result.tracking = tracking;
    if (type != null) result.type = type;
    return result;
  }

  DetectionBox._();

  factory DetectionBox.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DetectionBox.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DetectionBox',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'x')
    ..aI(2, _omitFieldNames ? '' : 'y')
    ..aI(3, _omitFieldNames ? '' : 'width')
    ..aI(4, _omitFieldNames ? '' : 'height')
    ..aOB(5, _omitFieldNames ? '' : 'tracking')
    ..aI(6, _omitFieldNames ? '' : 'type', fieldType: $pb.PbFieldType.OF3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DetectionBox clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DetectionBox copyWith(void Function(DetectionBox) updates) =>
      super.copyWith((message) => updates(message as DetectionBox))
          as DetectionBox;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DetectionBox create() => DetectionBox._();
  @$core.override
  DetectionBox createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static DetectionBox getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DetectionBox>(create);
  static DetectionBox? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get x => $_getIZ(0);
  @$pb.TagNumber(1)
  set x($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasX() => $_has(0);
  @$pb.TagNumber(1)
  void clearX() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get y => $_getIZ(1);
  @$pb.TagNumber(2)
  set y($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasY() => $_has(1);
  @$pb.TagNumber(2)
  void clearY() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get width => $_getIZ(2);
  @$pb.TagNumber(3)
  set width($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWidth() => $_has(2);
  @$pb.TagNumber(3)
  void clearWidth() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get height => $_getIZ(3);
  @$pb.TagNumber(4)
  set height($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasHeight() => $_has(3);
  @$pb.TagNumber(4)
  void clearHeight() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get tracking => $_getBF(4);
  @$pb.TagNumber(5)
  set tracking($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTracking() => $_has(4);
  @$pb.TagNumber(5)
  void clearTracking() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get type => $_getIZ(5);
  @$pb.TagNumber(6)
  set type($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasType() => $_has(5);
  @$pb.TagNumber(6)
  void clearType() => $_clearField(6);
}

class DetectionBoxes extends $pb.GeneratedMessage {
  factory DetectionBoxes({
    $core.String? senderIp,
    Timestamp? stamp,
    $core.Iterable<DetectionBox>? bodyBoxes,
    $core.Iterable<DetectionBox>? faceBoxes,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (stamp != null) result.stamp = stamp;
    if (bodyBoxes != null) result.bodyBoxes.addAll(bodyBoxes);
    if (faceBoxes != null) result.faceBoxes.addAll(faceBoxes);
    return result;
  }

  DetectionBoxes._();

  factory DetectionBoxes.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DetectionBoxes.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DetectionBoxes',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aOM<Timestamp>(2, _omitFieldNames ? '' : 'stamp',
        subBuilder: Timestamp.create)
    ..pPM<DetectionBox>(3, _omitFieldNames ? '' : 'bodyBoxes',
        subBuilder: DetectionBox.create)
    ..pPM<DetectionBox>(4, _omitFieldNames ? '' : 'faceBoxes',
        subBuilder: DetectionBox.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DetectionBoxes clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DetectionBoxes copyWith(void Function(DetectionBoxes) updates) =>
      super.copyWith((message) => updates(message as DetectionBoxes))
          as DetectionBoxes;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DetectionBoxes create() => DetectionBoxes._();
  @$core.override
  DetectionBoxes createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static DetectionBoxes getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DetectionBoxes>(create);
  static DetectionBoxes? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  Timestamp get stamp => $_getN(1);
  @$pb.TagNumber(2)
  set stamp(Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStamp() => $_has(1);
  @$pb.TagNumber(2)
  void clearStamp() => $_clearField(2);
  @$pb.TagNumber(2)
  Timestamp ensureStamp() => $_ensure(1);

  @$pb.TagNumber(3)
  $pb.PbList<DetectionBox> get bodyBoxes => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<DetectionBox> get faceBoxes => $_getList(3);
}

/// 【消息】需要跟踪的图片
class NeedTrackImage extends $pb.GeneratedMessage {
  factory NeedTrackImage({
    $core.String? senderIp,
    Header? header,
    $core.String? format,
    $core.List<$core.int>? bytes,
    $core.int? width,
    $core.int? height,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (header != null) result.header = header;
    if (format != null) result.format = format;
    if (bytes != null) result.bytes = bytes;
    if (width != null) result.width = width;
    if (height != null) result.height = height;
    return result;
  }

  NeedTrackImage._();

  factory NeedTrackImage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NeedTrackImage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NeedTrackImage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aOM<Header>(2, _omitFieldNames ? '' : 'header', subBuilder: Header.create)
    ..aOS(4, _omitFieldNames ? '' : 'format')
    ..a<$core.List<$core.int>>(
        5, _omitFieldNames ? '' : 'bytes', $pb.PbFieldType.OY)
    ..aI(6, _omitFieldNames ? '' : 'width')
    ..aI(7, _omitFieldNames ? '' : 'height')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NeedTrackImage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NeedTrackImage copyWith(void Function(NeedTrackImage) updates) =>
      super.copyWith((message) => updates(message as NeedTrackImage))
          as NeedTrackImage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NeedTrackImage create() => NeedTrackImage._();
  @$core.override
  NeedTrackImage createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static NeedTrackImage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NeedTrackImage>(create);
  static NeedTrackImage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  Header get header => $_getN(1);
  @$pb.TagNumber(2)
  set header(Header value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasHeader() => $_has(1);
  @$pb.TagNumber(2)
  void clearHeader() => $_clearField(2);
  @$pb.TagNumber(2)
  Header ensureHeader() => $_ensure(1);

  @$pb.TagNumber(4)
  $core.String get format => $_getSZ(2);
  @$pb.TagNumber(4)
  set format($core.String value) => $_setString(2, value);
  @$pb.TagNumber(4)
  $core.bool hasFormat() => $_has(2);
  @$pb.TagNumber(4)
  void clearFormat() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.List<$core.int> get bytes => $_getN(3);
  @$pb.TagNumber(5)
  set bytes($core.List<$core.int> value) => $_setBytes(3, value);
  @$pb.TagNumber(5)
  $core.bool hasBytes() => $_has(3);
  @$pb.TagNumber(5)
  void clearBytes() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get width => $_getIZ(4);
  @$pb.TagNumber(6)
  set width($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(6)
  $core.bool hasWidth() => $_has(4);
  @$pb.TagNumber(6)
  void clearWidth() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get height => $_getIZ(5);
  @$pb.TagNumber(7)
  set height($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(7)
  $core.bool hasHeight() => $_has(5);
  @$pb.TagNumber(7)
  void clearHeight() => $_clearField(7);
}

/// 【消息】状态戳
class StatusStamped extends $pb.GeneratedMessage {
  factory StatusStamped({
    $core.String? senderIp,
    Header? header,
    $core.int? mode,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (header != null) result.header = header;
    if (mode != null) result.mode = mode;
    return result;
  }

  StatusStamped._();

  factory StatusStamped.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory StatusStamped.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StatusStamped',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aOM<Header>(2, _omitFieldNames ? '' : 'header', subBuilder: Header.create)
    ..aI(3, _omitFieldNames ? '' : 'mode')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusStamped clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusStamped copyWith(void Function(StatusStamped) updates) =>
      super.copyWith((message) => updates(message as StatusStamped))
          as StatusStamped;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static StatusStamped create() => StatusStamped._();
  @$core.override
  StatusStamped createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static StatusStamped getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StatusStamped>(create);
  static StatusStamped? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  Header get header => $_getN(1);
  @$pb.TagNumber(2)
  set header(Header value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasHeader() => $_has(1);
  @$pb.TagNumber(2)
  void clearHeader() => $_clearField(2);
  @$pb.TagNumber(2)
  Header ensureHeader() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.int get mode => $_getIZ(2);
  @$pb.TagNumber(3)
  set mode($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMode() => $_has(2);
  @$pb.TagNumber(3)
  void clearMode() => $_clearField(3);
}

/// 【消息】消息头
class Header extends $pb.GeneratedMessage {
  factory Header({
    Timestamp? stamp,
    $core.String? frameId,
  }) {
    final result = create();
    if (stamp != null) result.stamp = stamp;
    if (frameId != null) result.frameId = frameId;
    return result;
  }

  Header._();

  factory Header.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Header.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Header',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<Timestamp>(1, _omitFieldNames ? '' : 'stamp',
        subBuilder: Timestamp.create)
    ..aOS(2, _omitFieldNames ? '' : 'frameId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Header clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Header copyWith(void Function(Header) updates) =>
      super.copyWith((message) => updates(message as Header)) as Header;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Header create() => Header._();
  @$core.override
  Header createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Header getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Header>(create);
  static Header? _defaultInstance;

  @$pb.TagNumber(1)
  Timestamp get stamp => $_getN(0);
  @$pb.TagNumber(1)
  set stamp(Timestamp value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStamp() => $_has(0);
  @$pb.TagNumber(1)
  void clearStamp() => $_clearField(1);
  @$pb.TagNumber(1)
  Timestamp ensureStamp() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get frameId => $_getSZ(1);
  @$pb.TagNumber(2)
  set frameId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFrameId() => $_has(1);
  @$pb.TagNumber(2)
  void clearFrameId() => $_clearField(2);
}

/// 【消息】时间戳
class Timestamp extends $pb.GeneratedMessage {
  factory Timestamp({
    $core.int? sec,
    $core.int? nanosec,
  }) {
    final result = create();
    if (sec != null) result.sec = sec;
    if (nanosec != null) result.nanosec = nanosec;
    return result;
  }

  Timestamp._();

  factory Timestamp.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Timestamp.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Timestamp',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'sec', fieldType: $pb.PbFieldType.OSF3)
    ..aI(2, _omitFieldNames ? '' : 'nanosec', fieldType: $pb.PbFieldType.OSF3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Timestamp clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Timestamp copyWith(void Function(Timestamp) updates) =>
      super.copyWith((message) => updates(message as Timestamp)) as Timestamp;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Timestamp create() => Timestamp._();
  @$core.override
  Timestamp createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Timestamp getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Timestamp>(create);
  static Timestamp? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get sec => $_getIZ(0);
  @$pb.TagNumber(1)
  set sec($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSec() => $_has(0);
  @$pb.TagNumber(1)
  void clearSec() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get nanosec => $_getIZ(1);
  @$pb.TagNumber(2)
  set nanosec($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNanosec() => $_has(1);
  @$pb.TagNumber(2)
  void clearNanosec() => $_clearField(2);
}

/// 【消息】ip连接消息
class SessionRequest extends $pb.GeneratedMessage {
  factory SessionRequest({
    $core.String? senderIp,
    $core.String? receiverIp,
    $core.bool? sessionCtrl,
    $core.int? connectionType,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (receiverIp != null) result.receiverIp = receiverIp;
    if (sessionCtrl != null) result.sessionCtrl = sessionCtrl;
    if (connectionType != null) result.connectionType = connectionType;
    return result;
  }

  SessionRequest._();

  factory SessionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SessionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aOS(2, _omitFieldNames ? '' : 'receiverIp')
    ..aOB(3, _omitFieldNames ? '' : 'sessionCtrl')
    ..aI(4, _omitFieldNames ? '' : 'connectionType')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRequest copyWith(void Function(SessionRequest) updates) =>
      super.copyWith((message) => updates(message as SessionRequest))
          as SessionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SessionRequest create() => SessionRequest._();
  @$core.override
  SessionRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SessionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionRequest>(create);
  static SessionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get receiverIp => $_getSZ(1);
  @$pb.TagNumber(2)
  set receiverIp($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReceiverIp() => $_has(1);
  @$pb.TagNumber(2)
  void clearReceiverIp() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get sessionCtrl => $_getBF(2);
  @$pb.TagNumber(3)
  set sessionCtrl($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSessionCtrl() => $_has(2);
  @$pb.TagNumber(3)
  void clearSessionCtrl() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get connectionType => $_getIZ(3);
  @$pb.TagNumber(4)
  set connectionType($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasConnectionType() => $_has(3);
  @$pb.TagNumber(4)
  void clearConnectionType() => $_clearField(4);
}

class CheckConfigsUpdateResponse extends $pb.GeneratedMessage {
  factory CheckConfigsUpdateResponse({
    Result? result,
    $core.String? version,
  }) {
    final result$ = create();
    if (result != null) result$.result = result;
    if (version != null) result$.version = version;
    return result$;
  }

  CheckConfigsUpdateResponse._();

  factory CheckConfigsUpdateResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CheckConfigsUpdateResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CheckConfigsUpdateResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<Result>(1, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..aOS(2, _omitFieldNames ? '' : 'version')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckConfigsUpdateResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckConfigsUpdateResponse copyWith(
          void Function(CheckConfigsUpdateResponse) updates) =>
      super.copyWith(
              (message) => updates(message as CheckConfigsUpdateResponse))
          as CheckConfigsUpdateResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CheckConfigsUpdateResponse create() => CheckConfigsUpdateResponse._();
  @$core.override
  CheckConfigsUpdateResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CheckConfigsUpdateResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CheckConfigsUpdateResponse>(create);
  static CheckConfigsUpdateResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  Result ensureResult() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get version => $_getSZ(1);
  @$pb.TagNumber(2)
  set version($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersion() => $_clearField(2);
}

class CommonConfigsRequest extends $pb.GeneratedMessage {
  factory CommonConfigsRequest({
    Localization? localization,
  }) {
    final result = create();
    if (localization != null) result.localization = localization;
    return result;
  }

  CommonConfigsRequest._();

  factory CommonConfigsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CommonConfigsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommonConfigsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aE<Localization>(1, _omitFieldNames ? '' : 'localization',
        enumValues: Localization.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommonConfigsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommonConfigsRequest copyWith(void Function(CommonConfigsRequest) updates) =>
      super.copyWith((message) => updates(message as CommonConfigsRequest))
          as CommonConfigsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CommonConfigsRequest create() => CommonConfigsRequest._();
  @$core.override
  CommonConfigsRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CommonConfigsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommonConfigsRequest>(create);
  static CommonConfigsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  Localization get localization => $_getN(0);
  @$pb.TagNumber(1)
  set localization(Localization value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasLocalization() => $_has(0);
  @$pb.TagNumber(1)
  void clearLocalization() => $_clearField(1);
}

class CommonConfigsResponse extends $pb.GeneratedMessage {
  factory CommonConfigsResponse({
    Result? result,
    $core.String? version,
    Localization? localization,
    $core.Iterable<CommonConfigItem>? gaits,
    $core.Iterable<CommonConfigItem>? orders,
    $core.Iterable<$core.int>? hideModes,
    $core.Iterable<CommonConfigItem>? gaitsUnwalkable,
  }) {
    final result$ = create();
    if (result != null) result$.result = result;
    if (version != null) result$.version = version;
    if (localization != null) result$.localization = localization;
    if (gaits != null) result$.gaits.addAll(gaits);
    if (orders != null) result$.orders.addAll(orders);
    if (hideModes != null) result$.hideModes.addAll(hideModes);
    if (gaitsUnwalkable != null)
      result$.gaitsUnwalkable.addAll(gaitsUnwalkable);
    return result$;
  }

  CommonConfigsResponse._();

  factory CommonConfigsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CommonConfigsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommonConfigsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<Result>(1, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..aOS(2, _omitFieldNames ? '' : 'version')
    ..aE<Localization>(3, _omitFieldNames ? '' : 'localization',
        enumValues: Localization.values)
    ..pPM<CommonConfigItem>(4, _omitFieldNames ? '' : 'gaits',
        subBuilder: CommonConfigItem.create)
    ..pPM<CommonConfigItem>(5, _omitFieldNames ? '' : 'orders',
        subBuilder: CommonConfigItem.create)
    ..p<$core.int>(6, _omitFieldNames ? '' : 'hideModes', $pb.PbFieldType.K3)
    ..pPM<CommonConfigItem>(7, _omitFieldNames ? '' : 'gaitsUnwalkable',
        subBuilder: CommonConfigItem.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommonConfigsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommonConfigsResponse copyWith(
          void Function(CommonConfigsResponse) updates) =>
      super.copyWith((message) => updates(message as CommonConfigsResponse))
          as CommonConfigsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CommonConfigsResponse create() => CommonConfigsResponse._();
  @$core.override
  CommonConfigsResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CommonConfigsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommonConfigsResponse>(create);
  static CommonConfigsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  Result ensureResult() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get version => $_getSZ(1);
  @$pb.TagNumber(2)
  set version($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  Localization get localization => $_getN(2);
  @$pb.TagNumber(3)
  set localization(Localization value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasLocalization() => $_has(2);
  @$pb.TagNumber(3)
  void clearLocalization() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<CommonConfigItem> get gaits => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbList<CommonConfigItem> get orders => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<$core.int> get hideModes => $_getList(5);

  @$pb.TagNumber(7)
  $pb.PbList<CommonConfigItem> get gaitsUnwalkable => $_getList(6);
}

/// 里面的ActionType可删除
class CommonConfigItem extends $pb.GeneratedMessage {
  factory CommonConfigItem({
    $core.int? id,
    ActionType? actionType,
    $core.String? name,
    $core.String? description,
    $core.String? icon,
    CommonConfigItem_ActionLevel? actionLevel,
    $core.String? extraJson,
    $core.int? group,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (actionType != null) result.actionType = actionType;
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    if (icon != null) result.icon = icon;
    if (actionLevel != null) result.actionLevel = actionLevel;
    if (extraJson != null) result.extraJson = extraJson;
    if (group != null) result.group = group;
    return result;
  }

  CommonConfigItem._();

  factory CommonConfigItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CommonConfigItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommonConfigItem',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OF3)
    ..aE<ActionType>(2, _omitFieldNames ? '' : 'actionType',
        enumValues: ActionType.values)
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'description')
    ..aOS(5, _omitFieldNames ? '' : 'icon')
    ..aE<CommonConfigItem_ActionLevel>(6, _omitFieldNames ? '' : 'actionLevel',
        enumValues: CommonConfigItem_ActionLevel.values)
    ..aOS(7, _omitFieldNames ? '' : 'extraJson')
    ..aI(8, _omitFieldNames ? '' : 'group', fieldType: $pb.PbFieldType.OF3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommonConfigItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommonConfigItem copyWith(void Function(CommonConfigItem) updates) =>
      super.copyWith((message) => updates(message as CommonConfigItem))
          as CommonConfigItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CommonConfigItem create() => CommonConfigItem._();
  @$core.override
  CommonConfigItem createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CommonConfigItem getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommonConfigItem>(create);
  static CommonConfigItem? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  ActionType get actionType => $_getN(1);
  @$pb.TagNumber(2)
  set actionType(ActionType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasActionType() => $_has(1);
  @$pb.TagNumber(2)
  void clearActionType() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(4)
  set description($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(4)
  void clearDescription() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get icon => $_getSZ(4);
  @$pb.TagNumber(5)
  set icon($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIcon() => $_has(4);
  @$pb.TagNumber(5)
  void clearIcon() => $_clearField(5);

  @$pb.TagNumber(6)
  CommonConfigItem_ActionLevel get actionLevel => $_getN(5);
  @$pb.TagNumber(6)
  set actionLevel(CommonConfigItem_ActionLevel value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasActionLevel() => $_has(5);
  @$pb.TagNumber(6)
  void clearActionLevel() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get extraJson => $_getSZ(6);
  @$pb.TagNumber(7)
  set extraJson($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasExtraJson() => $_has(6);
  @$pb.TagNumber(7)
  void clearExtraJson() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get group => $_getIZ(7);
  @$pb.TagNumber(8)
  set group($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasGroup() => $_has(7);
  @$pb.TagNumber(8)
  void clearGroup() => $_clearField(8);
}

/// ActionType只用到了GAIT和ORDER，其他可删除，可将ActionType放到ActionRequest内部
class ActionRequest extends $pb.GeneratedMessage {
  factory ActionRequest({
    $core.int? actionId,
    ActionType? actionType,
    $fixnum.Int64? sendTimestampMs,
  }) {
    final result = create();
    if (actionId != null) result.actionId = actionId;
    if (actionType != null) result.actionType = actionType;
    if (sendTimestampMs != null) result.sendTimestampMs = sendTimestampMs;
    return result;
  }

  ActionRequest._();

  factory ActionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ActionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ActionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'actionId', fieldType: $pb.PbFieldType.OF3)
    ..aE<ActionType>(2, _omitFieldNames ? '' : 'actionType',
        enumValues: ActionType.values)
    ..aInt64(3, _omitFieldNames ? '' : 'sendTimestampMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ActionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ActionRequest copyWith(void Function(ActionRequest) updates) =>
      super.copyWith((message) => updates(message as ActionRequest))
          as ActionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ActionRequest create() => ActionRequest._();
  @$core.override
  ActionRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ActionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ActionRequest>(create);
  static ActionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get actionId => $_getIZ(0);
  @$pb.TagNumber(1)
  set actionId($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasActionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearActionId() => $_clearField(1);

  @$pb.TagNumber(2)
  ActionType get actionType => $_getN(1);
  @$pb.TagNumber(2)
  set actionType(ActionType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasActionType() => $_has(1);
  @$pb.TagNumber(2)
  void clearActionType() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get sendTimestampMs => $_getI64(2);
  @$pb.TagNumber(3)
  set sendTimestampMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSendTimestampMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearSendTimestampMs() => $_clearField(3);
}

class SpecificGaitRequest extends $pb.GeneratedMessage {
  factory SpecificGaitRequest({
    SpecificGaitType? gait,
    $fixnum.Int64? sendTimestampMs,
  }) {
    final result = create();
    if (gait != null) result.gait = gait;
    if (sendTimestampMs != null) result.sendTimestampMs = sendTimestampMs;
    return result;
  }

  SpecificGaitRequest._();

  factory SpecificGaitRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SpecificGaitRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SpecificGaitRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aE<SpecificGaitType>(1, _omitFieldNames ? '' : 'gait',
        enumValues: SpecificGaitType.values)
    ..aInt64(2, _omitFieldNames ? '' : 'sendTimestampMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SpecificGaitRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SpecificGaitRequest copyWith(void Function(SpecificGaitRequest) updates) =>
      super.copyWith((message) => updates(message as SpecificGaitRequest))
          as SpecificGaitRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SpecificGaitRequest create() => SpecificGaitRequest._();
  @$core.override
  SpecificGaitRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SpecificGaitRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SpecificGaitRequest>(create);
  static SpecificGaitRequest? _defaultInstance;

  @$pb.TagNumber(1)
  SpecificGaitType get gait => $_getN(0);
  @$pb.TagNumber(1)
  set gait(SpecificGaitType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasGait() => $_has(0);
  @$pb.TagNumber(1)
  void clearGait() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get sendTimestampMs => $_getI64(1);
  @$pb.TagNumber(2)
  set sendTimestampMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSendTimestampMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearSendTimestampMs() => $_clearField(2);
}

class CurrentGait extends $pb.GeneratedMessage {
  factory CurrentGait({
    $core.int? gaitId,
  }) {
    final result = create();
    if (gaitId != null) result.gaitId = gaitId;
    return result;
  }

  CurrentGait._();

  factory CurrentGait.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CurrentGait.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CurrentGait',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'gaitId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CurrentGait clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CurrentGait copyWith(void Function(CurrentGait) updates) =>
      super.copyWith((message) => updates(message as CurrentGait))
          as CurrentGait;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CurrentGait create() => CurrentGait._();
  @$core.override
  CurrentGait createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CurrentGait getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CurrentGait>(create);
  static CurrentGait? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get gaitId => $_getIZ(0);
  @$pb.TagNumber(1)
  set gaitId($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGaitId() => $_has(0);
  @$pb.TagNumber(1)
  void clearGaitId() => $_clearField(1);
}

class SpecificOrderRequest extends $pb.GeneratedMessage {
  factory SpecificOrderRequest({
    SpecificOrderType? order,
    $fixnum.Int64? sendTimestampMs,
  }) {
    final result = create();
    if (order != null) result.order = order;
    if (sendTimestampMs != null) result.sendTimestampMs = sendTimestampMs;
    return result;
  }

  SpecificOrderRequest._();

  factory SpecificOrderRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SpecificOrderRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SpecificOrderRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aE<SpecificOrderType>(1, _omitFieldNames ? '' : 'order',
        enumValues: SpecificOrderType.values)
    ..aInt64(2, _omitFieldNames ? '' : 'sendTimestampMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SpecificOrderRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SpecificOrderRequest copyWith(void Function(SpecificOrderRequest) updates) =>
      super.copyWith((message) => updates(message as SpecificOrderRequest))
          as SpecificOrderRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SpecificOrderRequest create() => SpecificOrderRequest._();
  @$core.override
  SpecificOrderRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SpecificOrderRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SpecificOrderRequest>(create);
  static SpecificOrderRequest? _defaultInstance;

  @$pb.TagNumber(1)
  SpecificOrderType get order => $_getN(0);
  @$pb.TagNumber(1)
  set order(SpecificOrderType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasOrder() => $_has(0);
  @$pb.TagNumber(1)
  void clearOrder() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get sendTimestampMs => $_getI64(1);
  @$pb.TagNumber(2)
  set sendTimestampMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSendTimestampMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearSendTimestampMs() => $_clearField(2);
}

/// 【消息】切换运动模式响应
class CheckoutMode_respond extends $pb.GeneratedMessage {
  factory CheckoutMode_respond({
    $core.bool? isFeedback,
    $core.int? currentState,
    $core.int? errCode,
    $core.int? errState,
    $core.bool? succeed,
    $core.int? cmdMode,
    $core.int? requestId,
  }) {
    final result = create();
    if (isFeedback != null) result.isFeedback = isFeedback;
    if (currentState != null) result.currentState = currentState;
    if (errCode != null) result.errCode = errCode;
    if (errState != null) result.errState = errState;
    if (succeed != null) result.succeed = succeed;
    if (cmdMode != null) result.cmdMode = cmdMode;
    if (requestId != null) result.requestId = requestId;
    return result;
  }

  CheckoutMode_respond._();

  factory CheckoutMode_respond.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CheckoutMode_respond.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CheckoutMode_respond',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'isFeedback')
    ..aI(3, _omitFieldNames ? '' : 'currentState',
        fieldType: $pb.PbFieldType.OF3)
    ..aI(4, _omitFieldNames ? '' : 'errCode', fieldType: $pb.PbFieldType.OF3)
    ..aI(5, _omitFieldNames ? '' : 'errState', fieldType: $pb.PbFieldType.OF3)
    ..aOB(6, _omitFieldNames ? '' : 'succeed')
    ..aI(7, _omitFieldNames ? '' : 'cmdMode')
    ..aI(8, _omitFieldNames ? '' : 'requestId', fieldType: $pb.PbFieldType.OF3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckoutMode_respond clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckoutMode_respond copyWith(void Function(CheckoutMode_respond) updates) =>
      super.copyWith((message) => updates(message as CheckoutMode_respond))
          as CheckoutMode_respond;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CheckoutMode_respond create() => CheckoutMode_respond._();
  @$core.override
  CheckoutMode_respond createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CheckoutMode_respond getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CheckoutMode_respond>(create);
  static CheckoutMode_respond? _defaultInstance;

  /// respond type
  @$pb.TagNumber(1)
  $core.bool get isFeedback => $_getBF(0);
  @$pb.TagNumber(1)
  set isFeedback($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsFeedback() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsFeedback() => $_clearField(1);

  /// action_feedback
  @$pb.TagNumber(3)
  $core.int get currentState => $_getIZ(1);
  @$pb.TagNumber(3)
  set currentState($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(3)
  $core.bool hasCurrentState() => $_has(1);
  @$pb.TagNumber(3)
  void clearCurrentState() => $_clearField(3);

  /// action_result
  @$pb.TagNumber(4)
  $core.int get errCode => $_getIZ(2);
  @$pb.TagNumber(4)
  set errCode($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(4)
  $core.bool hasErrCode() => $_has(2);
  @$pb.TagNumber(4)
  void clearErrCode() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get errState => $_getIZ(3);
  @$pb.TagNumber(5)
  set errState($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(5)
  $core.bool hasErrState() => $_has(3);
  @$pb.TagNumber(5)
  void clearErrState() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get succeed => $_getBF(4);
  @$pb.TagNumber(6)
  set succeed($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(6)
  $core.bool hasSucceed() => $_has(4);
  @$pb.TagNumber(6)
  void clearSucceed() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get cmdMode => $_getIZ(5);
  @$pb.TagNumber(7)
  set cmdMode($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(7)
  $core.bool hasCmdMode() => $_has(5);
  @$pb.TagNumber(7)
  void clearCmdMode() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get requestId => $_getIZ(6);
  @$pb.TagNumber(8)
  set requestId($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(8)
  $core.bool hasRequestId() => $_has(6);
  @$pb.TagNumber(8)
  void clearRequestId() => $_clearField(8);
}

/// 【消息】建图地图元数据
class MapMetaData extends $pb.GeneratedMessage {
  factory MapMetaData({
    $core.double? resolution,
    $core.int? width,
    $core.int? height,
    Pose2D? origin,
  }) {
    final result = create();
    if (resolution != null) result.resolution = resolution;
    if (width != null) result.width = width;
    if (height != null) result.height = height;
    if (origin != null) result.origin = origin;
    return result;
  }

  MapMetaData._();

  factory MapMetaData.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MapMetaData.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MapMetaData',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aD(1, _omitFieldNames ? '' : 'resolution', fieldType: $pb.PbFieldType.OF)
    ..aI(2, _omitFieldNames ? '' : 'width', fieldType: $pb.PbFieldType.OF3)
    ..aI(3, _omitFieldNames ? '' : 'height', fieldType: $pb.PbFieldType.OF3)
    ..aOM<Pose2D>(4, _omitFieldNames ? '' : 'origin', subBuilder: Pose2D.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MapMetaData clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MapMetaData copyWith(void Function(MapMetaData) updates) =>
      super.copyWith((message) => updates(message as MapMetaData))
          as MapMetaData;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MapMetaData create() => MapMetaData._();
  @$core.override
  MapMetaData createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static MapMetaData getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MapMetaData>(create);
  static MapMetaData? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get resolution => $_getN(0);
  @$pb.TagNumber(1)
  set resolution($core.double value) => $_setFloat(0, value);
  @$pb.TagNumber(1)
  $core.bool hasResolution() => $_has(0);
  @$pb.TagNumber(1)
  void clearResolution() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get width => $_getIZ(1);
  @$pb.TagNumber(2)
  set width($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWidth() => $_has(1);
  @$pb.TagNumber(2)
  void clearWidth() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get height => $_getIZ(2);
  @$pb.TagNumber(3)
  set height($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHeight() => $_has(2);
  @$pb.TagNumber(3)
  void clearHeight() => $_clearField(3);

  @$pb.TagNumber(4)
  Pose2D get origin => $_getN(3);
  @$pb.TagNumber(4)
  set origin(Pose2D value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasOrigin() => $_has(3);
  @$pb.TagNumber(4)
  void clearOrigin() => $_clearField(4);
  @$pb.TagNumber(4)
  Pose2D ensureOrigin() => $_ensure(3);
}

class PointCloud2 extends $pb.GeneratedMessage {
  factory PointCloud2({
    $core.int? height,
    $core.int? width,
    $core.List<$core.int>? data,
  }) {
    final result = create();
    if (height != null) result.height = height;
    if (width != null) result.width = width;
    if (data != null) result.data = data;
    return result;
  }

  PointCloud2._();

  factory PointCloud2.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PointCloud2.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PointCloud2',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'height', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'width', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'data', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PointCloud2 clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PointCloud2 copyWith(void Function(PointCloud2) updates) =>
      super.copyWith((message) => updates(message as PointCloud2))
          as PointCloud2;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PointCloud2 create() => PointCloud2._();
  @$core.override
  PointCloud2 createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static PointCloud2 getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PointCloud2>(create);
  static PointCloud2? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get height => $_getIZ(0);
  @$pb.TagNumber(1)
  set height($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasHeight() => $_has(0);
  @$pb.TagNumber(1)
  void clearHeight() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get width => $_getIZ(1);
  @$pb.TagNumber(2)
  set width($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWidth() => $_has(1);
  @$pb.TagNumber(2)
  void clearWidth() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get data => $_getN(2);
  @$pb.TagNumber(3)
  set data($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasData() => $_has(2);
  @$pb.TagNumber(3)
  void clearData() => $_clearField(3);
}

/// 所有地图信息
class AllMapInfo extends $pb.GeneratedMessage {
  factory AllMapInfo({
    $core.String? currentMapName,
    $core.Iterable<OneMapInfo>? oneMapInfoArray,
  }) {
    final result = create();
    if (currentMapName != null) result.currentMapName = currentMapName;
    if (oneMapInfoArray != null) result.oneMapInfoArray.addAll(oneMapInfoArray);
    return result;
  }

  AllMapInfo._();

  factory AllMapInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AllMapInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AllMapInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(2, _omitFieldNames ? '' : 'currentMapName')
    ..pPM<OneMapInfo>(3, _omitFieldNames ? '' : 'oneMapInfoArray',
        subBuilder: OneMapInfo.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AllMapInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AllMapInfo copyWith(void Function(AllMapInfo) updates) =>
      super.copyWith((message) => updates(message as AllMapInfo)) as AllMapInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AllMapInfo create() => AllMapInfo._();
  @$core.override
  AllMapInfo createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static AllMapInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AllMapInfo>(create);
  static AllMapInfo? _defaultInstance;

  @$pb.TagNumber(2)
  $core.String get currentMapName => $_getSZ(0);
  @$pb.TagNumber(2)
  set currentMapName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(2)
  $core.bool hasCurrentMapName() => $_has(0);
  @$pb.TagNumber(2)
  void clearCurrentMapName() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<OneMapInfo> get oneMapInfoArray => $_getList(1);
}

class OneMapInfo extends $pb.GeneratedMessage {
  factory OneMapInfo({
    $core.String? mapName,
    MapMetaData? metaData,
    $core.List<$core.int>? bytes,
    $core.Iterable<GuideTask>? guideTaskArray,
    $core.Iterable<VirtualWall>? vwArray,
    Pose2D? chargeStationLocation,
    Pose2D? solicitPose,
    $core.Iterable<PolyRegion>? noiseWipeAreas,
    $core.Iterable<PolyRegion>? forbiddenZones,
    $core.Iterable<Obstacle>? obstacles,
  }) {
    final result = create();
    if (mapName != null) result.mapName = mapName;
    if (metaData != null) result.metaData = metaData;
    if (bytes != null) result.bytes = bytes;
    if (guideTaskArray != null) result.guideTaskArray.addAll(guideTaskArray);
    if (vwArray != null) result.vwArray.addAll(vwArray);
    if (chargeStationLocation != null)
      result.chargeStationLocation = chargeStationLocation;
    if (solicitPose != null) result.solicitPose = solicitPose;
    if (noiseWipeAreas != null) result.noiseWipeAreas.addAll(noiseWipeAreas);
    if (forbiddenZones != null) result.forbiddenZones.addAll(forbiddenZones);
    if (obstacles != null) result.obstacles.addAll(obstacles);
    return result;
  }

  OneMapInfo._();

  factory OneMapInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory OneMapInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OneMapInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'mapName')
    ..aOM<MapMetaData>(2, _omitFieldNames ? '' : 'metaData',
        subBuilder: MapMetaData.create)
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'bytes', $pb.PbFieldType.OY)
    ..pPM<GuideTask>(4, _omitFieldNames ? '' : 'guideTaskArray',
        subBuilder: GuideTask.create)
    ..pPM<VirtualWall>(5, _omitFieldNames ? '' : 'vwArray',
        subBuilder: VirtualWall.create)
    ..aOM<Pose2D>(6, _omitFieldNames ? '' : 'chargeStationLocation',
        subBuilder: Pose2D.create)
    ..aOM<Pose2D>(7, _omitFieldNames ? '' : 'solicitPose',
        subBuilder: Pose2D.create)
    ..pPM<PolyRegion>(8, _omitFieldNames ? '' : 'noiseWipeAreas',
        subBuilder: PolyRegion.create)
    ..pPM<PolyRegion>(9, _omitFieldNames ? '' : 'forbiddenZones',
        subBuilder: PolyRegion.create)
    ..pPM<Obstacle>(10, _omitFieldNames ? '' : 'obstacles',
        subBuilder: Obstacle.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OneMapInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OneMapInfo copyWith(void Function(OneMapInfo) updates) =>
      super.copyWith((message) => updates(message as OneMapInfo)) as OneMapInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static OneMapInfo create() => OneMapInfo._();
  @$core.override
  OneMapInfo createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static OneMapInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<OneMapInfo>(create);
  static OneMapInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get mapName => $_getSZ(0);
  @$pb.TagNumber(1)
  set mapName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMapName() => $_has(0);
  @$pb.TagNumber(1)
  void clearMapName() => $_clearField(1);

  @$pb.TagNumber(2)
  MapMetaData get metaData => $_getN(1);
  @$pb.TagNumber(2)
  set metaData(MapMetaData value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMetaData() => $_has(1);
  @$pb.TagNumber(2)
  void clearMetaData() => $_clearField(2);
  @$pb.TagNumber(2)
  MapMetaData ensureMetaData() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.List<$core.int> get bytes => $_getN(2);
  @$pb.TagNumber(3)
  set bytes($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBytes() => $_has(2);
  @$pb.TagNumber(3)
  void clearBytes() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<GuideTask> get guideTaskArray => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbList<VirtualWall> get vwArray => $_getList(4);

  @$pb.TagNumber(6)
  Pose2D get chargeStationLocation => $_getN(5);
  @$pb.TagNumber(6)
  set chargeStationLocation(Pose2D value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasChargeStationLocation() => $_has(5);
  @$pb.TagNumber(6)
  void clearChargeStationLocation() => $_clearField(6);
  @$pb.TagNumber(6)
  Pose2D ensureChargeStationLocation() => $_ensure(5);

  @$pb.TagNumber(7)
  Pose2D get solicitPose => $_getN(6);
  @$pb.TagNumber(7)
  set solicitPose(Pose2D value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasSolicitPose() => $_has(6);
  @$pb.TagNumber(7)
  void clearSolicitPose() => $_clearField(7);
  @$pb.TagNumber(7)
  Pose2D ensureSolicitPose() => $_ensure(6);

  @$pb.TagNumber(8)
  $pb.PbList<PolyRegion> get noiseWipeAreas => $_getList(7);

  @$pb.TagNumber(9)
  $pb.PbList<PolyRegion> get forbiddenZones => $_getList(8);

  @$pb.TagNumber(10)
  $pb.PbList<Obstacle> get obstacles => $_getList(9);
}

class MapNoiseWipeRequest extends $pb.GeneratedMessage {
  factory MapNoiseWipeRequest({
    $core.String? mapName,
    $core.String? mapVersion,
    $core.Iterable<PolyRegion>? noiseWipeAreas,
  }) {
    final result = create();
    if (mapName != null) result.mapName = mapName;
    if (mapVersion != null) result.mapVersion = mapVersion;
    if (noiseWipeAreas != null) result.noiseWipeAreas.addAll(noiseWipeAreas);
    return result;
  }

  MapNoiseWipeRequest._();

  factory MapNoiseWipeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MapNoiseWipeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MapNoiseWipeRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'mapName')
    ..aOS(2, _omitFieldNames ? '' : 'mapVersion')
    ..pPM<PolyRegion>(3, _omitFieldNames ? '' : 'noiseWipeAreas',
        subBuilder: PolyRegion.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MapNoiseWipeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MapNoiseWipeRequest copyWith(void Function(MapNoiseWipeRequest) updates) =>
      super.copyWith((message) => updates(message as MapNoiseWipeRequest))
          as MapNoiseWipeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MapNoiseWipeRequest create() => MapNoiseWipeRequest._();
  @$core.override
  MapNoiseWipeRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static MapNoiseWipeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MapNoiseWipeRequest>(create);
  static MapNoiseWipeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get mapName => $_getSZ(0);
  @$pb.TagNumber(1)
  set mapName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMapName() => $_has(0);
  @$pb.TagNumber(1)
  void clearMapName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get mapVersion => $_getSZ(1);
  @$pb.TagNumber(2)
  set mapVersion($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMapVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearMapVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<PolyRegion> get noiseWipeAreas => $_getList(2);
}

class PolyRegion extends $pb.GeneratedMessage {
  factory PolyRegion({
    $core.Iterable<Point2D>? points,
  }) {
    final result = create();
    if (points != null) result.points.addAll(points);
    return result;
  }

  PolyRegion._();

  factory PolyRegion.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PolyRegion.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PolyRegion',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..pPM<Point2D>(1, _omitFieldNames ? '' : 'points',
        subBuilder: Point2D.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PolyRegion clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PolyRegion copyWith(void Function(PolyRegion) updates) =>
      super.copyWith((message) => updates(message as PolyRegion)) as PolyRegion;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PolyRegion create() => PolyRegion._();
  @$core.override
  PolyRegion createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static PolyRegion getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PolyRegion>(create);
  static PolyRegion? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Point2D> get points => $_getList(0);
}

class OneMapInfoResponse extends $pb.GeneratedMessage {
  factory OneMapInfoResponse({
    Result? result,
    OneMapInfo? oneMapInfo,
  }) {
    final result$ = create();
    if (result != null) result$.result = result;
    if (oneMapInfo != null) result$.oneMapInfo = oneMapInfo;
    return result$;
  }

  OneMapInfoResponse._();

  factory OneMapInfoResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory OneMapInfoResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OneMapInfoResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<Result>(1, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..aOM<OneMapInfo>(2, _omitFieldNames ? '' : 'oneMapInfo',
        subBuilder: OneMapInfo.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OneMapInfoResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OneMapInfoResponse copyWith(void Function(OneMapInfoResponse) updates) =>
      super.copyWith((message) => updates(message as OneMapInfoResponse))
          as OneMapInfoResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static OneMapInfoResponse create() => OneMapInfoResponse._();
  @$core.override
  OneMapInfoResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static OneMapInfoResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<OneMapInfoResponse>(create);
  static OneMapInfoResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  Result ensureResult() => $_ensure(0);

  @$pb.TagNumber(2)
  OneMapInfo get oneMapInfo => $_getN(1);
  @$pb.TagNumber(2)
  set oneMapInfo(OneMapInfo value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasOneMapInfo() => $_has(1);
  @$pb.TagNumber(2)
  void clearOneMapInfo() => $_clearField(2);
  @$pb.TagNumber(2)
  OneMapInfo ensureOneMapInfo() => $_ensure(1);
}

class AllMapInfoResponse extends $pb.GeneratedMessage {
  factory AllMapInfoResponse({
    Result? result,
    AllMapInfo? allMapInfo,
  }) {
    final result$ = create();
    if (result != null) result$.result = result;
    if (allMapInfo != null) result$.allMapInfo = allMapInfo;
    return result$;
  }

  AllMapInfoResponse._();

  factory AllMapInfoResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AllMapInfoResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AllMapInfoResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<Result>(1, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..aOM<AllMapInfo>(2, _omitFieldNames ? '' : 'allMapInfo',
        subBuilder: AllMapInfo.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AllMapInfoResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AllMapInfoResponse copyWith(void Function(AllMapInfoResponse) updates) =>
      super.copyWith((message) => updates(message as AllMapInfoResponse))
          as AllMapInfoResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AllMapInfoResponse create() => AllMapInfoResponse._();
  @$core.override
  AllMapInfoResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static AllMapInfoResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AllMapInfoResponse>(create);
  static AllMapInfoResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  Result ensureResult() => $_ensure(0);

  @$pb.TagNumber(2)
  AllMapInfo get allMapInfo => $_getN(1);
  @$pb.TagNumber(2)
  set allMapInfo(AllMapInfo value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAllMapInfo() => $_has(1);
  @$pb.TagNumber(2)
  void clearAllMapInfo() => $_clearField(2);
  @$pb.TagNumber(2)
  AllMapInfo ensureAllMapInfo() => $_ensure(1);
}

class Point2D extends $pb.GeneratedMessage {
  factory Point2D({
    $core.double? x,
    $core.double? y,
  }) {
    final result = create();
    if (x != null) result.x = x;
    if (y != null) result.y = y;
    return result;
  }

  Point2D._();

  factory Point2D.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Point2D.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Point2D',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aD(1, _omitFieldNames ? '' : 'x', fieldType: $pb.PbFieldType.OF)
    ..aD(2, _omitFieldNames ? '' : 'y', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Point2D clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Point2D copyWith(void Function(Point2D) updates) =>
      super.copyWith((message) => updates(message as Point2D)) as Point2D;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Point2D create() => Point2D._();
  @$core.override
  Point2D createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Point2D getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Point2D>(create);
  static Point2D? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get x => $_getN(0);
  @$pb.TagNumber(1)
  set x($core.double value) => $_setFloat(0, value);
  @$pb.TagNumber(1)
  $core.bool hasX() => $_has(0);
  @$pb.TagNumber(1)
  void clearX() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get y => $_getN(1);
  @$pb.TagNumber(2)
  set y($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasY() => $_has(1);
  @$pb.TagNumber(2)
  void clearY() => $_clearField(2);
}

class Pose2D extends $pb.GeneratedMessage {
  factory Pose2D({
    $core.double? x,
    $core.double? y,
    $core.double? yaw,
  }) {
    final result = create();
    if (x != null) result.x = x;
    if (y != null) result.y = y;
    if (yaw != null) result.yaw = yaw;
    return result;
  }

  Pose2D._();

  factory Pose2D.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Pose2D.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Pose2D',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aD(1, _omitFieldNames ? '' : 'x', fieldType: $pb.PbFieldType.OF)
    ..aD(2, _omitFieldNames ? '' : 'y', fieldType: $pb.PbFieldType.OF)
    ..aD(3, _omitFieldNames ? '' : 'yaw', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Pose2D clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Pose2D copyWith(void Function(Pose2D) updates) =>
      super.copyWith((message) => updates(message as Pose2D)) as Pose2D;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Pose2D create() => Pose2D._();
  @$core.override
  Pose2D createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Pose2D getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Pose2D>(create);
  static Pose2D? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get x => $_getN(0);
  @$pb.TagNumber(1)
  set x($core.double value) => $_setFloat(0, value);
  @$pb.TagNumber(1)
  $core.bool hasX() => $_has(0);
  @$pb.TagNumber(1)
  void clearX() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get y => $_getN(1);
  @$pb.TagNumber(2)
  set y($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasY() => $_has(1);
  @$pb.TagNumber(2)
  void clearY() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get yaw => $_getN(2);
  @$pb.TagNumber(3)
  set yaw($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasYaw() => $_has(2);
  @$pb.TagNumber(3)
  void clearYaw() => $_clearField(3);
}

class Point3D extends $pb.GeneratedMessage {
  factory Point3D({
    $core.double? x,
    $core.double? y,
    $core.double? z,
  }) {
    final result = create();
    if (x != null) result.x = x;
    if (y != null) result.y = y;
    if (z != null) result.z = z;
    return result;
  }

  Point3D._();

  factory Point3D.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Point3D.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Point3D',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aD(1, _omitFieldNames ? '' : 'x', fieldType: $pb.PbFieldType.OF)
    ..aD(2, _omitFieldNames ? '' : 'y', fieldType: $pb.PbFieldType.OF)
    ..aD(3, _omitFieldNames ? '' : 'z', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Point3D clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Point3D copyWith(void Function(Point3D) updates) =>
      super.copyWith((message) => updates(message as Point3D)) as Point3D;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Point3D create() => Point3D._();
  @$core.override
  Point3D createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Point3D getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Point3D>(create);
  static Point3D? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get x => $_getN(0);
  @$pb.TagNumber(1)
  set x($core.double value) => $_setFloat(0, value);
  @$pb.TagNumber(1)
  $core.bool hasX() => $_has(0);
  @$pb.TagNumber(1)
  void clearX() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get y => $_getN(1);
  @$pb.TagNumber(2)
  set y($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasY() => $_has(1);
  @$pb.TagNumber(2)
  void clearY() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get z => $_getN(2);
  @$pb.TagNumber(3)
  set z($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasZ() => $_has(2);
  @$pb.TagNumber(3)
  void clearZ() => $_clearField(3);
}

class Pose3D extends $pb.GeneratedMessage {
  factory Pose3D({
    $core.double? x,
    $core.double? y,
    $core.double? z,
    $core.double? yaw,
  }) {
    final result = create();
    if (x != null) result.x = x;
    if (y != null) result.y = y;
    if (z != null) result.z = z;
    if (yaw != null) result.yaw = yaw;
    return result;
  }

  Pose3D._();

  factory Pose3D.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Pose3D.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Pose3D',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aD(1, _omitFieldNames ? '' : 'x', fieldType: $pb.PbFieldType.OF)
    ..aD(2, _omitFieldNames ? '' : 'y', fieldType: $pb.PbFieldType.OF)
    ..aD(3, _omitFieldNames ? '' : 'z', fieldType: $pb.PbFieldType.OF)
    ..aD(4, _omitFieldNames ? '' : 'yaw', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Pose3D clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Pose3D copyWith(void Function(Pose3D) updates) =>
      super.copyWith((message) => updates(message as Pose3D)) as Pose3D;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Pose3D create() => Pose3D._();
  @$core.override
  Pose3D createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Pose3D getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Pose3D>(create);
  static Pose3D? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get x => $_getN(0);
  @$pb.TagNumber(1)
  set x($core.double value) => $_setFloat(0, value);
  @$pb.TagNumber(1)
  $core.bool hasX() => $_has(0);
  @$pb.TagNumber(1)
  void clearX() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get y => $_getN(1);
  @$pb.TagNumber(2)
  set y($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasY() => $_has(1);
  @$pb.TagNumber(2)
  void clearY() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get z => $_getN(2);
  @$pb.TagNumber(3)
  set z($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasZ() => $_has(2);
  @$pb.TagNumber(3)
  void clearZ() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get yaw => $_getN(3);
  @$pb.TagNumber(4)
  set yaw($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasYaw() => $_has(3);
  @$pb.TagNumber(4)
  void clearYaw() => $_clearField(4);
}

class Line extends $pb.GeneratedMessage {
  factory Line({
    $core.double? x1,
    $core.double? y1,
    $core.double? x2,
    $core.double? y2,
  }) {
    final result = create();
    if (x1 != null) result.x1 = x1;
    if (y1 != null) result.y1 = y1;
    if (x2 != null) result.x2 = x2;
    if (y2 != null) result.y2 = y2;
    return result;
  }

  Line._();

  factory Line.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Line.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Line',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aD(1, _omitFieldNames ? '' : 'x1', fieldType: $pb.PbFieldType.OF)
    ..aD(2, _omitFieldNames ? '' : 'y1', fieldType: $pb.PbFieldType.OF)
    ..aD(3, _omitFieldNames ? '' : 'x2', fieldType: $pb.PbFieldType.OF)
    ..aD(4, _omitFieldNames ? '' : 'y2', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Line clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Line copyWith(void Function(Line) updates) =>
      super.copyWith((message) => updates(message as Line)) as Line;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Line create() => Line._();
  @$core.override
  Line createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Line getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Line>(create);
  static Line? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get x1 => $_getN(0);
  @$pb.TagNumber(1)
  set x1($core.double value) => $_setFloat(0, value);
  @$pb.TagNumber(1)
  $core.bool hasX1() => $_has(0);
  @$pb.TagNumber(1)
  void clearX1() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get y1 => $_getN(1);
  @$pb.TagNumber(2)
  set y1($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasY1() => $_has(1);
  @$pb.TagNumber(2)
  void clearY1() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get x2 => $_getN(2);
  @$pb.TagNumber(3)
  set x2($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasX2() => $_has(2);
  @$pb.TagNumber(3)
  void clearX2() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get y2 => $_getN(3);
  @$pb.TagNumber(4)
  set y2($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasY2() => $_has(3);
  @$pb.TagNumber(4)
  void clearY2() => $_clearField(4);
}

class Rectangle extends $pb.GeneratedMessage {
  factory Rectangle({
    $core.double? x1,
    $core.double? y1,
    $core.double? x2,
    $core.double? y2,
  }) {
    final result = create();
    if (x1 != null) result.x1 = x1;
    if (y1 != null) result.y1 = y1;
    if (x2 != null) result.x2 = x2;
    if (y2 != null) result.y2 = y2;
    return result;
  }

  Rectangle._();

  factory Rectangle.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Rectangle.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Rectangle',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aD(1, _omitFieldNames ? '' : 'x1', fieldType: $pb.PbFieldType.OF)
    ..aD(2, _omitFieldNames ? '' : 'y1', fieldType: $pb.PbFieldType.OF)
    ..aD(3, _omitFieldNames ? '' : 'x2', fieldType: $pb.PbFieldType.OF)
    ..aD(4, _omitFieldNames ? '' : 'y2', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Rectangle clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Rectangle copyWith(void Function(Rectangle) updates) =>
      super.copyWith((message) => updates(message as Rectangle)) as Rectangle;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Rectangle create() => Rectangle._();
  @$core.override
  Rectangle createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Rectangle getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Rectangle>(create);
  static Rectangle? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get x1 => $_getN(0);
  @$pb.TagNumber(1)
  set x1($core.double value) => $_setFloat(0, value);
  @$pb.TagNumber(1)
  $core.bool hasX1() => $_has(0);
  @$pb.TagNumber(1)
  void clearX1() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get y1 => $_getN(1);
  @$pb.TagNumber(2)
  set y1($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasY1() => $_has(1);
  @$pb.TagNumber(2)
  void clearY1() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get x2 => $_getN(2);
  @$pb.TagNumber(3)
  set x2($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasX2() => $_has(2);
  @$pb.TagNumber(3)
  void clearX2() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get y2 => $_getN(3);
  @$pb.TagNumber(4)
  set y2($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasY2() => $_has(3);
  @$pb.TagNumber(4)
  void clearY2() => $_clearField(4);
}

class VirtualWall extends $pb.GeneratedMessage {
  factory VirtualWall({
    $core.int? id,
    Point3D? start,
    Point3D? end,
    $core.double? width,
    $core.double? height,
    $core.String? attribute,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (start != null) result.start = start;
    if (end != null) result.end = end;
    if (width != null) result.width = width;
    if (height != null) result.height = height;
    if (attribute != null) result.attribute = attribute;
    return result;
  }

  VirtualWall._();

  factory VirtualWall.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory VirtualWall.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VirtualWall',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'id')
    ..aOM<Point3D>(2, _omitFieldNames ? '' : 'start',
        subBuilder: Point3D.create)
    ..aOM<Point3D>(3, _omitFieldNames ? '' : 'end', subBuilder: Point3D.create)
    ..aD(4, _omitFieldNames ? '' : 'width', fieldType: $pb.PbFieldType.OF)
    ..aD(5, _omitFieldNames ? '' : 'height', fieldType: $pb.PbFieldType.OF)
    ..aOS(6, _omitFieldNames ? '' : 'attribute')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VirtualWall clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VirtualWall copyWith(void Function(VirtualWall) updates) =>
      super.copyWith((message) => updates(message as VirtualWall))
          as VirtualWall;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VirtualWall create() => VirtualWall._();
  @$core.override
  VirtualWall createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static VirtualWall getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<VirtualWall>(create);
  static VirtualWall? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  Point3D get start => $_getN(1);
  @$pb.TagNumber(2)
  set start(Point3D value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStart() => $_has(1);
  @$pb.TagNumber(2)
  void clearStart() => $_clearField(2);
  @$pb.TagNumber(2)
  Point3D ensureStart() => $_ensure(1);

  @$pb.TagNumber(3)
  Point3D get end => $_getN(2);
  @$pb.TagNumber(3)
  set end(Point3D value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasEnd() => $_has(2);
  @$pb.TagNumber(3)
  void clearEnd() => $_clearField(3);
  @$pb.TagNumber(3)
  Point3D ensureEnd() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.double get width => $_getN(3);
  @$pb.TagNumber(4)
  set width($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasWidth() => $_has(3);
  @$pb.TagNumber(4)
  void clearWidth() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get height => $_getN(4);
  @$pb.TagNumber(5)
  set height($core.double value) => $_setFloat(4, value);
  @$pb.TagNumber(5)
  $core.bool hasHeight() => $_has(4);
  @$pb.TagNumber(5)
  void clearHeight() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get attribute => $_getSZ(5);
  @$pb.TagNumber(6)
  set attribute($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAttribute() => $_has(5);
  @$pb.TagNumber(6)
  void clearAttribute() => $_clearField(6);
}

class SetVirtualWallRequest extends $pb.GeneratedMessage {
  factory SetVirtualWallRequest({
    $core.String? senderIp,
    $core.String? mapName,
    $core.Iterable<VirtualWall>? vwArray,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (mapName != null) result.mapName = mapName;
    if (vwArray != null) result.vwArray.addAll(vwArray);
    return result;
  }

  SetVirtualWallRequest._();

  factory SetVirtualWallRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetVirtualWallRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetVirtualWallRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aOS(2, _omitFieldNames ? '' : 'mapName')
    ..pPM<VirtualWall>(3, _omitFieldNames ? '' : 'vwArray',
        subBuilder: VirtualWall.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetVirtualWallRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetVirtualWallRequest copyWith(
          void Function(SetVirtualWallRequest) updates) =>
      super.copyWith((message) => updates(message as SetVirtualWallRequest))
          as SetVirtualWallRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetVirtualWallRequest create() => SetVirtualWallRequest._();
  @$core.override
  SetVirtualWallRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SetVirtualWallRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetVirtualWallRequest>(create);
  static SetVirtualWallRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get mapName => $_getSZ(1);
  @$pb.TagNumber(2)
  set mapName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMapName() => $_has(1);
  @$pb.TagNumber(2)
  void clearMapName() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<VirtualWall> get vwArray => $_getList(2);
}

class ForbiddenZoneRequest extends $pb.GeneratedMessage {
  factory ForbiddenZoneRequest({
    $core.String? mapName,
    $core.String? mapVersion,
    $core.Iterable<PolyRegion>? forbiddenZones,
  }) {
    final result = create();
    if (mapName != null) result.mapName = mapName;
    if (mapVersion != null) result.mapVersion = mapVersion;
    if (forbiddenZones != null) result.forbiddenZones.addAll(forbiddenZones);
    return result;
  }

  ForbiddenZoneRequest._();

  factory ForbiddenZoneRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ForbiddenZoneRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ForbiddenZoneRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'mapName')
    ..aOS(2, _omitFieldNames ? '' : 'mapVersion')
    ..pPM<PolyRegion>(3, _omitFieldNames ? '' : 'forbiddenZones',
        subBuilder: PolyRegion.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ForbiddenZoneRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ForbiddenZoneRequest copyWith(void Function(ForbiddenZoneRequest) updates) =>
      super.copyWith((message) => updates(message as ForbiddenZoneRequest))
          as ForbiddenZoneRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ForbiddenZoneRequest create() => ForbiddenZoneRequest._();
  @$core.override
  ForbiddenZoneRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ForbiddenZoneRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ForbiddenZoneRequest>(create);
  static ForbiddenZoneRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get mapName => $_getSZ(0);
  @$pb.TagNumber(1)
  set mapName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMapName() => $_has(0);
  @$pb.TagNumber(1)
  void clearMapName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get mapVersion => $_getSZ(1);
  @$pb.TagNumber(2)
  set mapVersion($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMapVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearMapVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<PolyRegion> get forbiddenZones => $_getList(2);
}

class Obstacle extends $pb.GeneratedMessage {
  factory Obstacle({
    $core.int? id,
    $core.Iterable<Point2D>? points,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (points != null) result.points.addAll(points);
    return result;
  }

  Obstacle._();

  factory Obstacle.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Obstacle.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Obstacle',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'id')
    ..pPM<Point2D>(2, _omitFieldNames ? '' : 'points',
        subBuilder: Point2D.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Obstacle clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Obstacle copyWith(void Function(Obstacle) updates) =>
      super.copyWith((message) => updates(message as Obstacle)) as Obstacle;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Obstacle create() => Obstacle._();
  @$core.override
  Obstacle createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Obstacle getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Obstacle>(create);
  static Obstacle? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<Point2D> get points => $_getList(1);
}

class ObstacleRequest extends $pb.GeneratedMessage {
  factory ObstacleRequest({
    $core.String? mapName,
    $core.String? mapVersion,
    $core.Iterable<Obstacle>? obstacles,
  }) {
    final result = create();
    if (mapName != null) result.mapName = mapName;
    if (mapVersion != null) result.mapVersion = mapVersion;
    if (obstacles != null) result.obstacles.addAll(obstacles);
    return result;
  }

  ObstacleRequest._();

  factory ObstacleRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ObstacleRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ObstacleRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'mapName')
    ..aOS(2, _omitFieldNames ? '' : 'mapVersion')
    ..pPM<Obstacle>(3, _omitFieldNames ? '' : 'obstacles',
        subBuilder: Obstacle.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ObstacleRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ObstacleRequest copyWith(void Function(ObstacleRequest) updates) =>
      super.copyWith((message) => updates(message as ObstacleRequest))
          as ObstacleRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ObstacleRequest create() => ObstacleRequest._();
  @$core.override
  ObstacleRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ObstacleRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ObstacleRequest>(create);
  static ObstacleRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get mapName => $_getSZ(0);
  @$pb.TagNumber(1)
  set mapName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMapName() => $_has(0);
  @$pb.TagNumber(1)
  void clearMapName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get mapVersion => $_getSZ(1);
  @$pb.TagNumber(2)
  set mapVersion($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMapVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearMapVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<Obstacle> get obstacles => $_getList(2);
}

class GuideTaskCmd extends $pb.GeneratedMessage {
  factory GuideTaskCmd({
    $core.String? senderIp,
    GuideTaskCmd_CMD? cmd,
    $core.String? routeName,
    $core.int? startPointIndex,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (cmd != null) result.cmd = cmd;
    if (routeName != null) result.routeName = routeName;
    if (startPointIndex != null) result.startPointIndex = startPointIndex;
    return result;
  }

  GuideTaskCmd._();

  factory GuideTaskCmd.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GuideTaskCmd.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GuideTaskCmd',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aE<GuideTaskCmd_CMD>(2, _omitFieldNames ? '' : 'cmd',
        enumValues: GuideTaskCmd_CMD.values)
    ..aOS(3, _omitFieldNames ? '' : 'routeName')
    ..aI(4, _omitFieldNames ? '' : 'startPointIndex')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuideTaskCmd clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuideTaskCmd copyWith(void Function(GuideTaskCmd) updates) =>
      super.copyWith((message) => updates(message as GuideTaskCmd))
          as GuideTaskCmd;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GuideTaskCmd create() => GuideTaskCmd._();
  @$core.override
  GuideTaskCmd createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GuideTaskCmd getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GuideTaskCmd>(create);
  static GuideTaskCmd? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  GuideTaskCmd_CMD get cmd => $_getN(1);
  @$pb.TagNumber(2)
  set cmd(GuideTaskCmd_CMD value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCmd() => $_has(1);
  @$pb.TagNumber(2)
  void clearCmd() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get routeName => $_getSZ(2);
  @$pb.TagNumber(3)
  set routeName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRouteName() => $_has(2);
  @$pb.TagNumber(3)
  void clearRouteName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get startPointIndex => $_getIZ(3);
  @$pb.TagNumber(4)
  set startPointIndex($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStartPointIndex() => $_has(3);
  @$pb.TagNumber(4)
  void clearStartPointIndex() => $_clearField(4);
}

class GuideTaskState extends $pb.GeneratedMessage {
  factory GuideTaskState({
    $core.int? targetId,
    GuideTaskState_GUIDE_TASK_STATE? state,
    $core.String? describe,
  }) {
    final result = create();
    if (targetId != null) result.targetId = targetId;
    if (state != null) result.state = state;
    if (describe != null) result.describe = describe;
    return result;
  }

  GuideTaskState._();

  factory GuideTaskState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GuideTaskState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GuideTaskState',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'targetId')
    ..aE<GuideTaskState_GUIDE_TASK_STATE>(2, _omitFieldNames ? '' : 'state',
        enumValues: GuideTaskState_GUIDE_TASK_STATE.values)
    ..aOS(3, _omitFieldNames ? '' : 'describe')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuideTaskState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuideTaskState copyWith(void Function(GuideTaskState) updates) =>
      super.copyWith((message) => updates(message as GuideTaskState))
          as GuideTaskState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GuideTaskState create() => GuideTaskState._();
  @$core.override
  GuideTaskState createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GuideTaskState getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GuideTaskState>(create);
  static GuideTaskState? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get targetId => $_getIZ(0);
  @$pb.TagNumber(1)
  set targetId($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTargetId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTargetId() => $_clearField(1);

  @$pb.TagNumber(2)
  GuideTaskState_GUIDE_TASK_STATE get state => $_getN(1);
  @$pb.TagNumber(2)
  set state(GuideTaskState_GUIDE_TASK_STATE value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasState() => $_has(1);
  @$pb.TagNumber(2)
  void clearState() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get describe => $_getSZ(2);
  @$pb.TagNumber(3)
  set describe($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDescribe() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescribe() => $_clearField(3);
}

class InitialPose extends $pb.GeneratedMessage {
  factory InitialPose({
    $core.String? senderIp,
    Pose2D? pose,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (pose != null) result.pose = pose;
    return result;
  }

  InitialPose._();

  factory InitialPose.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory InitialPose.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InitialPose',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aOM<Pose2D>(2, _omitFieldNames ? '' : 'pose', subBuilder: Pose2D.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InitialPose clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InitialPose copyWith(void Function(InitialPose) updates) =>
      super.copyWith((message) => updates(message as InitialPose))
          as InitialPose;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static InitialPose create() => InitialPose._();
  @$core.override
  InitialPose createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static InitialPose getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InitialPose>(create);
  static InitialPose? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  Pose2D get pose => $_getN(1);
  @$pb.TagNumber(2)
  set pose(Pose2D value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPose() => $_has(1);
  @$pb.TagNumber(2)
  void clearPose() => $_clearField(2);
  @$pb.TagNumber(2)
  Pose2D ensurePose() => $_ensure(1);
}

class MappingCmd extends $pb.GeneratedMessage {
  factory MappingCmd({
    $core.String? senderIp,
    $core.int? cmd,
    $core.String? cmdParam,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (cmd != null) result.cmd = cmd;
    if (cmdParam != null) result.cmdParam = cmdParam;
    return result;
  }

  MappingCmd._();

  factory MappingCmd.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MappingCmd.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MappingCmd',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aI(2, _omitFieldNames ? '' : 'cmd')
    ..aOS(3, _omitFieldNames ? '' : 'cmdParam')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MappingCmd clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MappingCmd copyWith(void Function(MappingCmd) updates) =>
      super.copyWith((message) => updates(message as MappingCmd)) as MappingCmd;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MappingCmd create() => MappingCmd._();
  @$core.override
  MappingCmd createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static MappingCmd getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MappingCmd>(create);
  static MappingCmd? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get cmd => $_getIZ(1);
  @$pb.TagNumber(2)
  set cmd($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCmd() => $_has(1);
  @$pb.TagNumber(2)
  void clearCmd() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get cmdParam => $_getSZ(2);
  @$pb.TagNumber(3)
  set cmdParam($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCmdParam() => $_has(2);
  @$pb.TagNumber(3)
  void clearCmdParam() => $_clearField(3);
}

class MapManagerL1 extends $pb.GeneratedMessage {
  factory MapManagerL1({
    $core.String? senderIp,
    $core.int? cmd,
    $core.String? cmdParam1,
    $core.String? cmdParam2,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (cmd != null) result.cmd = cmd;
    if (cmdParam1 != null) result.cmdParam1 = cmdParam1;
    if (cmdParam2 != null) result.cmdParam2 = cmdParam2;
    return result;
  }

  MapManagerL1._();

  factory MapManagerL1.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MapManagerL1.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MapManagerL1',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aI(2, _omitFieldNames ? '' : 'cmd')
    ..aOS(3, _omitFieldNames ? '' : 'cmdParam1')
    ..aOS(4, _omitFieldNames ? '' : 'cmdParam2')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MapManagerL1 clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MapManagerL1 copyWith(void Function(MapManagerL1) updates) =>
      super.copyWith((message) => updates(message as MapManagerL1))
          as MapManagerL1;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MapManagerL1 create() => MapManagerL1._();
  @$core.override
  MapManagerL1 createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static MapManagerL1 getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MapManagerL1>(create);
  static MapManagerL1? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get cmd => $_getIZ(1);
  @$pb.TagNumber(2)
  set cmd($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCmd() => $_has(1);
  @$pb.TagNumber(2)
  void clearCmd() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get cmdParam1 => $_getSZ(2);
  @$pb.TagNumber(3)
  set cmdParam1($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCmdParam1() => $_has(2);
  @$pb.TagNumber(3)
  void clearCmdParam1() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get cmdParam2 => $_getSZ(3);
  @$pb.TagNumber(4)
  set cmdParam2($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCmdParam2() => $_has(3);
  @$pb.TagNumber(4)
  void clearCmdParam2() => $_clearField(4);
}

class MapManagerL2 extends $pb.GeneratedMessage {
  factory MapManagerL2({
    $core.String? senderIp,
    $core.int? cmd,
    $core.String? folderL1,
    $core.String? folderL2,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (cmd != null) result.cmd = cmd;
    if (folderL1 != null) result.folderL1 = folderL1;
    if (folderL2 != null) result.folderL2 = folderL2;
    return result;
  }

  MapManagerL2._();

  factory MapManagerL2.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MapManagerL2.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MapManagerL2',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aI(2, _omitFieldNames ? '' : 'cmd')
    ..aOS(3, _omitFieldNames ? '' : 'folderL1')
    ..aOS(4, _omitFieldNames ? '' : 'folderL2')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MapManagerL2 clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MapManagerL2 copyWith(void Function(MapManagerL2) updates) =>
      super.copyWith((message) => updates(message as MapManagerL2))
          as MapManagerL2;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MapManagerL2 create() => MapManagerL2._();
  @$core.override
  MapManagerL2 createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static MapManagerL2 getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MapManagerL2>(create);
  static MapManagerL2? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get cmd => $_getIZ(1);
  @$pb.TagNumber(2)
  set cmd($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCmd() => $_has(1);
  @$pb.TagNumber(2)
  void clearCmd() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get folderL1 => $_getSZ(2);
  @$pb.TagNumber(3)
  set folderL1($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFolderL1() => $_has(2);
  @$pb.TagNumber(3)
  void clearFolderL1() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get folderL2 => $_getSZ(3);
  @$pb.TagNumber(4)
  set folderL2($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasFolderL2() => $_has(3);
  @$pb.TagNumber(4)
  void clearFolderL2() => $_clearField(4);
}

class MapManagerL2Result extends $pb.GeneratedMessage {
  factory MapManagerL2Result({
    $core.int? code,
    $core.String? message,
    $core.String? enableMap,
    $core.Iterable<$core.String>? mapList,
  }) {
    final result = create();
    if (code != null) result.code = code;
    if (message != null) result.message = message;
    if (enableMap != null) result.enableMap = enableMap;
    if (mapList != null) result.mapList.addAll(mapList);
    return result;
  }

  MapManagerL2Result._();

  factory MapManagerL2Result.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MapManagerL2Result.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MapManagerL2Result',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'code', fieldType: $pb.PbFieldType.OF3)
    ..aOS(2, _omitFieldNames ? '' : 'message')
    ..aOS(3, _omitFieldNames ? '' : 'enableMap')
    ..pPS(4, _omitFieldNames ? '' : 'mapList')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MapManagerL2Result clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MapManagerL2Result copyWith(void Function(MapManagerL2Result) updates) =>
      super.copyWith((message) => updates(message as MapManagerL2Result))
          as MapManagerL2Result;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MapManagerL2Result create() => MapManagerL2Result._();
  @$core.override
  MapManagerL2Result createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static MapManagerL2Result getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MapManagerL2Result>(create);
  static MapManagerL2Result? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get code => $_getIZ(0);
  @$pb.TagNumber(1)
  set code($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get message => $_getSZ(1);
  @$pb.TagNumber(2)
  set message($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMessage() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessage() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get enableMap => $_getSZ(2);
  @$pb.TagNumber(3)
  set enableMap($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEnableMap() => $_has(2);
  @$pb.TagNumber(3)
  void clearEnableMap() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get mapList => $_getList(3);
}

class BaseMsgBool extends $pb.GeneratedMessage {
  factory BaseMsgBool({
    $core.String? senderIp,
    $core.bool? data,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (data != null) result.data = data;
    return result;
  }

  BaseMsgBool._();

  factory BaseMsgBool.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BaseMsgBool.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BaseMsgBool',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aOB(2, _omitFieldNames ? '' : 'data')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BaseMsgBool clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BaseMsgBool copyWith(void Function(BaseMsgBool) updates) =>
      super.copyWith((message) => updates(message as BaseMsgBool))
          as BaseMsgBool;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BaseMsgBool create() => BaseMsgBool._();
  @$core.override
  BaseMsgBool createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static BaseMsgBool getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BaseMsgBool>(create);
  static BaseMsgBool? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get data => $_getBF(1);
  @$pb.TagNumber(2)
  set data($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasData() => $_has(1);
  @$pb.TagNumber(2)
  void clearData() => $_clearField(2);
}

class BaseMsgString extends $pb.GeneratedMessage {
  factory BaseMsgString({
    $core.String? senderIp,
    $core.String? data,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (data != null) result.data = data;
    return result;
  }

  BaseMsgString._();

  factory BaseMsgString.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BaseMsgString.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BaseMsgString',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aOS(2, _omitFieldNames ? '' : 'data')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BaseMsgString clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BaseMsgString copyWith(void Function(BaseMsgString) updates) =>
      super.copyWith((message) => updates(message as BaseMsgString))
          as BaseMsgString;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BaseMsgString create() => BaseMsgString._();
  @$core.override
  BaseMsgString createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static BaseMsgString getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BaseMsgString>(create);
  static BaseMsgString? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get data => $_getSZ(1);
  @$pb.TagNumber(2)
  set data($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasData() => $_has(1);
  @$pb.TagNumber(2)
  void clearData() => $_clearField(2);
}

class FaceRegisterStatus extends $pb.GeneratedMessage {
  factory FaceRegisterStatus({
    $core.String? senderIp,
    $core.bool? success,
    $core.String? suggest,
    $core.List<$core.int>? imageData,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (success != null) result.success = success;
    if (suggest != null) result.suggest = suggest;
    if (imageData != null) result.imageData = imageData;
    return result;
  }

  FaceRegisterStatus._();

  factory FaceRegisterStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory FaceRegisterStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FaceRegisterStatus',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aOB(2, _omitFieldNames ? '' : 'success')
    ..aOS(3, _omitFieldNames ? '' : 'suggest')
    ..a<$core.List<$core.int>>(
        4, _omitFieldNames ? '' : 'imageData', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FaceRegisterStatus clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FaceRegisterStatus copyWith(void Function(FaceRegisterStatus) updates) =>
      super.copyWith((message) => updates(message as FaceRegisterStatus))
          as FaceRegisterStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static FaceRegisterStatus create() => FaceRegisterStatus._();
  @$core.override
  FaceRegisterStatus createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static FaceRegisterStatus getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FaceRegisterStatus>(create);
  static FaceRegisterStatus? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get success => $_getBF(1);
  @$pb.TagNumber(2)
  set success($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSuccess() => $_has(1);
  @$pb.TagNumber(2)
  void clearSuccess() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get suggest => $_getSZ(2);
  @$pb.TagNumber(3)
  set suggest($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSuggest() => $_has(2);
  @$pb.TagNumber(3)
  void clearSuggest() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.int> get imageData => $_getN(3);
  @$pb.TagNumber(4)
  set imageData($core.List<$core.int> value) => $_setBytes(3, value);
  @$pb.TagNumber(4)
  $core.bool hasImageData() => $_has(3);
  @$pb.TagNumber(4)
  void clearImageData() => $_clearField(4);
}

class FaceRegisterCmd extends $pb.GeneratedMessage {
  factory FaceRegisterCmd({
    $core.String? senderIp,
    $core.int? cmd,
    $core.String? userName,
    $core.String? renameUserName,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (cmd != null) result.cmd = cmd;
    if (userName != null) result.userName = userName;
    if (renameUserName != null) result.renameUserName = renameUserName;
    return result;
  }

  FaceRegisterCmd._();

  factory FaceRegisterCmd.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory FaceRegisterCmd.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FaceRegisterCmd',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aI(2, _omitFieldNames ? '' : 'cmd')
    ..aOS(3, _omitFieldNames ? '' : 'userName')
    ..aOS(4, _omitFieldNames ? '' : 'renameUserName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FaceRegisterCmd clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FaceRegisterCmd copyWith(void Function(FaceRegisterCmd) updates) =>
      super.copyWith((message) => updates(message as FaceRegisterCmd))
          as FaceRegisterCmd;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static FaceRegisterCmd create() => FaceRegisterCmd._();
  @$core.override
  FaceRegisterCmd createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static FaceRegisterCmd getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FaceRegisterCmd>(create);
  static FaceRegisterCmd? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get cmd => $_getIZ(1);
  @$pb.TagNumber(2)
  set cmd($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCmd() => $_has(1);
  @$pb.TagNumber(2)
  void clearCmd() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get userName => $_getSZ(2);
  @$pb.TagNumber(3)
  set userName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUserName() => $_has(2);
  @$pb.TagNumber(3)
  void clearUserName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get renameUserName => $_getSZ(3);
  @$pb.TagNumber(4)
  set renameUserName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRenameUserName() => $_has(3);
  @$pb.TagNumber(4)
  void clearRenameUserName() => $_clearField(4);
}

class UserList extends $pb.GeneratedMessage {
  factory UserList({
    $core.Iterable<User>? whiteList,
    $core.Iterable<User>? blackList,
  }) {
    final result = create();
    if (whiteList != null) result.whiteList.addAll(whiteList);
    if (blackList != null) result.blackList.addAll(blackList);
    return result;
  }

  UserList._();

  factory UserList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UserList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UserList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..pPM<User>(1, _omitFieldNames ? '' : 'whiteList', subBuilder: User.create)
    ..pPM<User>(2, _omitFieldNames ? '' : 'blackList', subBuilder: User.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserList copyWith(void Function(UserList) updates) =>
      super.copyWith((message) => updates(message as UserList)) as UserList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UserList create() => UserList._();
  @$core.override
  UserList createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static UserList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UserList>(create);
  static UserList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<User> get whiteList => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<User> get blackList => $_getList(1);
}

class User extends $pb.GeneratedMessage {
  factory User({
    $core.String? name,
    $core.List<$core.int>? faceImage,
  }) {
    final result = create();
    if (name != null) result.name = name;
    if (faceImage != null) result.faceImage = faceImage;
    return result;
  }

  User._();

  factory User.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory User.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'User',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'faceImage', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  User clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  User copyWith(void Function(User) updates) =>
      super.copyWith((message) => updates(message as User)) as User;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static User create() => User._();
  @$core.override
  User createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static User getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<User>(create);
  static User? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get faceImage => $_getN(1);
  @$pb.TagNumber(2)
  set faceImage($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFaceImage() => $_has(1);
  @$pb.TagNumber(2)
  void clearFaceImage() => $_clearField(2);
}

class DeviceSN extends $pb.GeneratedMessage {
  factory DeviceSN({
    $core.String? sn,
  }) {
    final result = create();
    if (sn != null) result.sn = sn;
    return result;
  }

  DeviceSN._();

  factory DeviceSN.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeviceSN.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceSN',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'sn')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceSN clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceSN copyWith(void Function(DeviceSN) updates) =>
      super.copyWith((message) => updates(message as DeviceSN)) as DeviceSN;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeviceSN create() => DeviceSN._();
  @$core.override
  DeviceSN createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static DeviceSN getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeviceSN>(create);
  static DeviceSN? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sn => $_getSZ(0);
  @$pb.TagNumber(1)
  set sn($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSn() => $_has(0);
  @$pb.TagNumber(1)
  void clearSn() => $_clearField(1);
}

class SetTimeZone extends $pb.GeneratedMessage {
  factory SetTimeZone({
    $core.String? senderIp,
    $core.String? timeZone,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (timeZone != null) result.timeZone = timeZone;
    return result;
  }

  SetTimeZone._();

  factory SetTimeZone.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetTimeZone.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetTimeZone',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aOS(2, _omitFieldNames ? '' : 'timeZone')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetTimeZone clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetTimeZone copyWith(void Function(SetTimeZone) updates) =>
      super.copyWith((message) => updates(message as SetTimeZone))
          as SetTimeZone;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetTimeZone create() => SetTimeZone._();
  @$core.override
  SetTimeZone createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SetTimeZone getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetTimeZone>(create);
  static SetTimeZone? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get timeZone => $_getSZ(1);
  @$pb.TagNumber(2)
  set timeZone($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTimeZone() => $_has(1);
  @$pb.TagNumber(2)
  void clearTimeZone() => $_clearField(2);
}

class SavedWifiList extends $pb.GeneratedMessage {
  factory SavedWifiList({
    $core.Iterable<$core.String>? ssid,
  }) {
    final result = create();
    if (ssid != null) result.ssid.addAll(ssid);
    return result;
  }

  SavedWifiList._();

  factory SavedWifiList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SavedWifiList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SavedWifiList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'ssid')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SavedWifiList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SavedWifiList copyWith(void Function(SavedWifiList) updates) =>
      super.copyWith((message) => updates(message as SavedWifiList))
          as SavedWifiList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SavedWifiList create() => SavedWifiList._();
  @$core.override
  SavedWifiList createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SavedWifiList getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SavedWifiList>(create);
  static SavedWifiList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get ssid => $_getList(0);
}

class AbnormalInfo extends $pb.GeneratedMessage {
  factory AbnormalInfo({
    $core.int? code,
    $core.String? describe,
  }) {
    final result = create();
    if (code != null) result.code = code;
    if (describe != null) result.describe = describe;
    return result;
  }

  AbnormalInfo._();

  factory AbnormalInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AbnormalInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AbnormalInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'code')
    ..aOS(2, _omitFieldNames ? '' : 'describe')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AbnormalInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AbnormalInfo copyWith(void Function(AbnormalInfo) updates) =>
      super.copyWith((message) => updates(message as AbnormalInfo))
          as AbnormalInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AbnormalInfo create() => AbnormalInfo._();
  @$core.override
  AbnormalInfo createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static AbnormalInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AbnormalInfo>(create);
  static AbnormalInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get code => $_getIZ(0);
  @$pb.TagNumber(1)
  set code($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get describe => $_getSZ(1);
  @$pb.TagNumber(2)
  set describe($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDescribe() => $_has(1);
  @$pb.TagNumber(2)
  void clearDescribe() => $_clearField(2);
}

class MajorAlarm extends $pb.GeneratedMessage {
  factory MajorAlarm({
    $core.int? code,
    $core.String? name,
    $core.String? describe,
  }) {
    final result = create();
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    if (describe != null) result.describe = describe;
    return result;
  }

  MajorAlarm._();

  factory MajorAlarm.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MajorAlarm.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MajorAlarm',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'code')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'describe')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MajorAlarm clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MajorAlarm copyWith(void Function(MajorAlarm) updates) =>
      super.copyWith((message) => updates(message as MajorAlarm)) as MajorAlarm;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MajorAlarm create() => MajorAlarm._();
  @$core.override
  MajorAlarm createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static MajorAlarm getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MajorAlarm>(create);
  static MajorAlarm? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get code => $_getIZ(0);
  @$pb.TagNumber(1)
  set code($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get describe => $_getSZ(2);
  @$pb.TagNumber(3)
  set describe($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDescribe() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescribe() => $_clearField(3);
}

class TTSState extends $pb.GeneratedMessage {
  factory TTSState({
    $core.String? ttsId,
    TTSState_Status? ttsStatus,
    $core.bool? hasDuration,
  }) {
    final result = create();
    if (ttsId != null) result.ttsId = ttsId;
    if (ttsStatus != null) result.ttsStatus = ttsStatus;
    if (hasDuration != null) result.hasDuration = hasDuration;
    return result;
  }

  TTSState._();

  factory TTSState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TTSState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TTSState',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'ttsId')
    ..aE<TTSState_Status>(2, _omitFieldNames ? '' : 'ttsStatus',
        enumValues: TTSState_Status.values)
    ..aOB(3, _omitFieldNames ? '' : 'hasDuration')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TTSState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TTSState copyWith(void Function(TTSState) updates) =>
      super.copyWith((message) => updates(message as TTSState)) as TTSState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TTSState create() => TTSState._();
  @$core.override
  TTSState createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TTSState getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TTSState>(create);
  static TTSState? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get ttsId => $_getSZ(0);
  @$pb.TagNumber(1)
  set ttsId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTtsId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTtsId() => $_clearField(1);

  @$pb.TagNumber(2)
  TTSState_Status get ttsStatus => $_getN(1);
  @$pb.TagNumber(2)
  set ttsStatus(TTSState_Status value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTtsStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearTtsStatus() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get hasDuration => $_getBF(2);
  @$pb.TagNumber(3)
  set hasDuration($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHasDuration() => $_has(2);
  @$pb.TagNumber(3)
  void clearHasDuration() => $_clearField(3);
}

class RobotState extends $pb.GeneratedMessage {
  factory RobotState({
    $core.String? senderIp,
    $core.int? wifiSignalStrength,
    BatteryState? batteryState,
    Pose2D? robotPose,
    CheckoutMode_request_Mode? robotMode,
    $core.bool? avoidanceObstacleOn,
    $core.Iterable<AbnormalInfo>? abnormalInfo,
    $core.bool? otaUpgrading,
    $core.bool? localizationSucceed,
    $core.bool? robotSelftestFinish,
    $core.int? orderId,
    $core.int? gaitId,
    MajorAlarm? majorAlarm,
    $core.bool? isMapping,
    TTSState? ttsState,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (wifiSignalStrength != null)
      result.wifiSignalStrength = wifiSignalStrength;
    if (batteryState != null) result.batteryState = batteryState;
    if (robotPose != null) result.robotPose = robotPose;
    if (robotMode != null) result.robotMode = robotMode;
    if (avoidanceObstacleOn != null)
      result.avoidanceObstacleOn = avoidanceObstacleOn;
    if (abnormalInfo != null) result.abnormalInfo.addAll(abnormalInfo);
    if (otaUpgrading != null) result.otaUpgrading = otaUpgrading;
    if (localizationSucceed != null)
      result.localizationSucceed = localizationSucceed;
    if (robotSelftestFinish != null)
      result.robotSelftestFinish = robotSelftestFinish;
    if (orderId != null) result.orderId = orderId;
    if (gaitId != null) result.gaitId = gaitId;
    if (majorAlarm != null) result.majorAlarm = majorAlarm;
    if (isMapping != null) result.isMapping = isMapping;
    if (ttsState != null) result.ttsState = ttsState;
    return result;
  }

  RobotState._();

  factory RobotState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RobotState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RobotState',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aI(2, _omitFieldNames ? '' : 'wifiSignalStrength')
    ..aOM<BatteryState>(3, _omitFieldNames ? '' : 'batteryState',
        subBuilder: BatteryState.create)
    ..aOM<Pose2D>(4, _omitFieldNames ? '' : 'robotPose',
        subBuilder: Pose2D.create)
    ..aE<CheckoutMode_request_Mode>(5, _omitFieldNames ? '' : 'robotMode',
        enumValues: CheckoutMode_request_Mode.values)
    ..aOB(6, _omitFieldNames ? '' : 'avoidanceObstacleOn')
    ..pPM<AbnormalInfo>(7, _omitFieldNames ? '' : 'abnormalInfo',
        subBuilder: AbnormalInfo.create)
    ..aOB(10, _omitFieldNames ? '' : 'otaUpgrading')
    ..aOB(11, _omitFieldNames ? '' : 'localizationSucceed')
    ..aOB(12, _omitFieldNames ? '' : 'robotSelftestFinish')
    ..aI(13, _omitFieldNames ? '' : 'orderId', fieldType: $pb.PbFieldType.OF3)
    ..aI(14, _omitFieldNames ? '' : 'gaitId', fieldType: $pb.PbFieldType.OF3)
    ..aOM<MajorAlarm>(15, _omitFieldNames ? '' : 'majorAlarm',
        subBuilder: MajorAlarm.create)
    ..aOB(16, _omitFieldNames ? '' : 'isMapping')
    ..aOM<TTSState>(18, _omitFieldNames ? '' : 'ttsState',
        subBuilder: TTSState.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RobotState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RobotState copyWith(void Function(RobotState) updates) =>
      super.copyWith((message) => updates(message as RobotState)) as RobotState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RobotState create() => RobotState._();
  @$core.override
  RobotState createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static RobotState getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RobotState>(create);
  static RobotState? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get wifiSignalStrength => $_getIZ(1);
  @$pb.TagNumber(2)
  set wifiSignalStrength($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWifiSignalStrength() => $_has(1);
  @$pb.TagNumber(2)
  void clearWifiSignalStrength() => $_clearField(2);

  @$pb.TagNumber(3)
  BatteryState get batteryState => $_getN(2);
  @$pb.TagNumber(3)
  set batteryState(BatteryState value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasBatteryState() => $_has(2);
  @$pb.TagNumber(3)
  void clearBatteryState() => $_clearField(3);
  @$pb.TagNumber(3)
  BatteryState ensureBatteryState() => $_ensure(2);

  @$pb.TagNumber(4)
  Pose2D get robotPose => $_getN(3);
  @$pb.TagNumber(4)
  set robotPose(Pose2D value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasRobotPose() => $_has(3);
  @$pb.TagNumber(4)
  void clearRobotPose() => $_clearField(4);
  @$pb.TagNumber(4)
  Pose2D ensureRobotPose() => $_ensure(3);

  @$pb.TagNumber(5)
  CheckoutMode_request_Mode get robotMode => $_getN(4);
  @$pb.TagNumber(5)
  set robotMode(CheckoutMode_request_Mode value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasRobotMode() => $_has(4);
  @$pb.TagNumber(5)
  void clearRobotMode() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get avoidanceObstacleOn => $_getBF(5);
  @$pb.TagNumber(6)
  set avoidanceObstacleOn($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAvoidanceObstacleOn() => $_has(5);
  @$pb.TagNumber(6)
  void clearAvoidanceObstacleOn() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<AbnormalInfo> get abnormalInfo => $_getList(6);

  @$pb.TagNumber(10)
  $core.bool get otaUpgrading => $_getBF(7);
  @$pb.TagNumber(10)
  set otaUpgrading($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(10)
  $core.bool hasOtaUpgrading() => $_has(7);
  @$pb.TagNumber(10)
  void clearOtaUpgrading() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.bool get localizationSucceed => $_getBF(8);
  @$pb.TagNumber(11)
  set localizationSucceed($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(11)
  $core.bool hasLocalizationSucceed() => $_has(8);
  @$pb.TagNumber(11)
  void clearLocalizationSucceed() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.bool get robotSelftestFinish => $_getBF(9);
  @$pb.TagNumber(12)
  set robotSelftestFinish($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(12)
  $core.bool hasRobotSelftestFinish() => $_has(9);
  @$pb.TagNumber(12)
  void clearRobotSelftestFinish() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.int get orderId => $_getIZ(10);
  @$pb.TagNumber(13)
  set orderId($core.int value) => $_setUnsignedInt32(10, value);
  @$pb.TagNumber(13)
  $core.bool hasOrderId() => $_has(10);
  @$pb.TagNumber(13)
  void clearOrderId() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.int get gaitId => $_getIZ(11);
  @$pb.TagNumber(14)
  set gaitId($core.int value) => $_setUnsignedInt32(11, value);
  @$pb.TagNumber(14)
  $core.bool hasGaitId() => $_has(11);
  @$pb.TagNumber(14)
  void clearGaitId() => $_clearField(14);

  @$pb.TagNumber(15)
  MajorAlarm get majorAlarm => $_getN(12);
  @$pb.TagNumber(15)
  set majorAlarm(MajorAlarm value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasMajorAlarm() => $_has(12);
  @$pb.TagNumber(15)
  void clearMajorAlarm() => $_clearField(15);
  @$pb.TagNumber(15)
  MajorAlarm ensureMajorAlarm() => $_ensure(12);

  @$pb.TagNumber(16)
  $core.bool get isMapping => $_getBF(13);
  @$pb.TagNumber(16)
  set isMapping($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(16)
  $core.bool hasIsMapping() => $_has(13);
  @$pb.TagNumber(16)
  void clearIsMapping() => $_clearField(16);

  @$pb.TagNumber(18)
  TTSState get ttsState => $_getN(14);
  @$pb.TagNumber(18)
  set ttsState(TTSState value) => $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasTtsState() => $_has(14);
  @$pb.TagNumber(18)
  void clearTtsState() => $_clearField(18);
  @$pb.TagNumber(18)
  TTSState ensureTtsState() => $_ensure(14);
}

class OneSavedWifi extends $pb.GeneratedMessage {
  factory OneSavedWifi({
    $core.String? senderIp,
    $core.String? ssid,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (ssid != null) result.ssid = ssid;
    return result;
  }

  OneSavedWifi._();

  factory OneSavedWifi.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory OneSavedWifi.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OneSavedWifi',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aOS(2, _omitFieldNames ? '' : 'ssid')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OneSavedWifi clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OneSavedWifi copyWith(void Function(OneSavedWifi) updates) =>
      super.copyWith((message) => updates(message as OneSavedWifi))
          as OneSavedWifi;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static OneSavedWifi create() => OneSavedWifi._();
  @$core.override
  OneSavedWifi createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static OneSavedWifi getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<OneSavedWifi>(create);
  static OneSavedWifi? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get ssid => $_getSZ(1);
  @$pb.TagNumber(2)
  set ssid($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSsid() => $_has(1);
  @$pb.TagNumber(2)
  void clearSsid() => $_clearField(2);
}

class OtaType extends $pb.GeneratedMessage {
  factory OtaType({
    $core.int? otaType,
  }) {
    final result = create();
    if (otaType != null) result.otaType = otaType;
    return result;
  }

  OtaType._();

  factory OtaType.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory OtaType.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OtaType',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'otaType')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OtaType clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OtaType copyWith(void Function(OtaType) updates) =>
      super.copyWith((message) => updates(message as OtaType)) as OtaType;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static OtaType create() => OtaType._();
  @$core.override
  OtaType createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static OtaType getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<OtaType>(create);
  static OtaType? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get otaType => $_getIZ(0);
  @$pb.TagNumber(1)
  set otaType($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOtaType() => $_has(0);
  @$pb.TagNumber(1)
  void clearOtaType() => $_clearField(1);
}

class AdAudioItem extends $pb.GeneratedMessage {
  factory AdAudioItem({
    $core.String? id,
    $core.String? value,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (value != null) result.value = value;
    return result;
  }

  AdAudioItem._();

  factory AdAudioItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AdAudioItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AdAudioItem',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'value')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AdAudioItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AdAudioItem copyWith(void Function(AdAudioItem) updates) =>
      super.copyWith((message) => updates(message as AdAudioItem))
          as AdAudioItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AdAudioItem create() => AdAudioItem._();
  @$core.override
  AdAudioItem createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static AdAudioItem getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AdAudioItem>(create);
  static AdAudioItem? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get value => $_getSZ(1);
  @$pb.TagNumber(2)
  set value($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => $_clearField(2);
}

class SkillAudioItem extends $pb.GeneratedMessage {
  factory SkillAudioItem({
    $core.String? id,
    $core.String? value,
    $core.int? orderId,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (value != null) result.value = value;
    if (orderId != null) result.orderId = orderId;
    return result;
  }

  SkillAudioItem._();

  factory SkillAudioItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SkillAudioItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SkillAudioItem',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'value')
    ..aI(3, _omitFieldNames ? '' : 'orderId', fieldType: $pb.PbFieldType.OF3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SkillAudioItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SkillAudioItem copyWith(void Function(SkillAudioItem) updates) =>
      super.copyWith((message) => updates(message as SkillAudioItem))
          as SkillAudioItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SkillAudioItem create() => SkillAudioItem._();
  @$core.override
  SkillAudioItem createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SkillAudioItem getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SkillAudioItem>(create);
  static SkillAudioItem? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get value => $_getSZ(1);
  @$pb.TagNumber(2)
  set value($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get orderId => $_getIZ(2);
  @$pb.TagNumber(3)
  set orderId($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOrderId() => $_has(2);
  @$pb.TagNumber(3)
  void clearOrderId() => $_clearField(3);
}

class CustomAudio extends $pb.GeneratedMessage {
  factory CustomAudio({
    $core.int? opType,
    $core.Iterable<AdAudioItem>? adContents,
    $core.Iterable<SkillAudioItem>? skillContents,
  }) {
    final result = create();
    if (opType != null) result.opType = opType;
    if (adContents != null) result.adContents.addAll(adContents);
    if (skillContents != null) result.skillContents.addAll(skillContents);
    return result;
  }

  CustomAudio._();

  factory CustomAudio.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CustomAudio.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CustomAudio',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'opType')
    ..pPM<AdAudioItem>(2, _omitFieldNames ? '' : 'adContents',
        protoName: 'adContents', subBuilder: AdAudioItem.create)
    ..pPM<SkillAudioItem>(3, _omitFieldNames ? '' : 'skillContents',
        protoName: 'skillContents', subBuilder: SkillAudioItem.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CustomAudio clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CustomAudio copyWith(void Function(CustomAudio) updates) =>
      super.copyWith((message) => updates(message as CustomAudio))
          as CustomAudio;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CustomAudio create() => CustomAudio._();
  @$core.override
  CustomAudio createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CustomAudio getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CustomAudio>(create);
  static CustomAudio? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get opType => $_getIZ(0);
  @$pb.TagNumber(1)
  set opType($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOpType() => $_has(0);
  @$pb.TagNumber(1)
  void clearOpType() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<AdAudioItem> get adContents => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<SkillAudioItem> get skillContents => $_getList(2);
}

class SetOtaTypeReq extends $pb.GeneratedMessage {
  factory SetOtaTypeReq({
    $core.String? senderIp,
    OtaType? otaType,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (otaType != null) result.otaType = otaType;
    return result;
  }

  SetOtaTypeReq._();

  factory SetOtaTypeReq.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetOtaTypeReq.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetOtaTypeReq',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aOM<OtaType>(2, _omitFieldNames ? '' : 'otaType',
        subBuilder: OtaType.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetOtaTypeReq clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetOtaTypeReq copyWith(void Function(SetOtaTypeReq) updates) =>
      super.copyWith((message) => updates(message as SetOtaTypeReq))
          as SetOtaTypeReq;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetOtaTypeReq create() => SetOtaTypeReq._();
  @$core.override
  SetOtaTypeReq createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SetOtaTypeReq getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetOtaTypeReq>(create);
  static SetOtaTypeReq? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  OtaType get otaType => $_getN(1);
  @$pb.TagNumber(2)
  set otaType(OtaType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasOtaType() => $_has(1);
  @$pb.TagNumber(2)
  void clearOtaType() => $_clearField(2);
  @$pb.TagNumber(2)
  OtaType ensureOtaType() => $_ensure(1);
}

class GetOtaTypeRes extends $pb.GeneratedMessage {
  factory GetOtaTypeRes({
    OtaType? otaType,
    Result? result,
  }) {
    final result$ = create();
    if (otaType != null) result$.otaType = otaType;
    if (result != null) result$.result = result;
    return result$;
  }

  GetOtaTypeRes._();

  factory GetOtaTypeRes.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetOtaTypeRes.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetOtaTypeRes',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<OtaType>(1, _omitFieldNames ? '' : 'otaType',
        subBuilder: OtaType.create)
    ..aOM<Result>(2, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetOtaTypeRes clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetOtaTypeRes copyWith(void Function(GetOtaTypeRes) updates) =>
      super.copyWith((message) => updates(message as GetOtaTypeRes))
          as GetOtaTypeRes;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetOtaTypeRes create() => GetOtaTypeRes._();
  @$core.override
  GetOtaTypeRes createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetOtaTypeRes getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetOtaTypeRes>(create);
  static GetOtaTypeRes? _defaultInstance;

  @$pb.TagNumber(1)
  OtaType get otaType => $_getN(0);
  @$pb.TagNumber(1)
  set otaType(OtaType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasOtaType() => $_has(0);
  @$pb.TagNumber(1)
  void clearOtaType() => $_clearField(1);
  @$pb.TagNumber(1)
  OtaType ensureOtaType() => $_ensure(0);

  @$pb.TagNumber(2)
  Result get result => $_getN(1);
  @$pb.TagNumber(2)
  set result(Result value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasResult() => $_has(1);
  @$pb.TagNumber(2)
  void clearResult() => $_clearField(2);
  @$pb.TagNumber(2)
  Result ensureResult() => $_ensure(1);
}

class CheckUpdate extends $pb.GeneratedMessage {
  factory CheckUpdate({
    $core.String? devSn,
    $core.String? currentVersion,
    Result? result,
  }) {
    final result$ = create();
    if (devSn != null) result$.devSn = devSn;
    if (currentVersion != null) result$.currentVersion = currentVersion;
    if (result != null) result$.result = result;
    return result$;
  }

  CheckUpdate._();

  factory CheckUpdate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CheckUpdate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CheckUpdate',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'devSn')
    ..aOS(2, _omitFieldNames ? '' : 'currentVersion')
    ..aOM<Result>(3, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckUpdate clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CheckUpdate copyWith(void Function(CheckUpdate) updates) =>
      super.copyWith((message) => updates(message as CheckUpdate))
          as CheckUpdate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CheckUpdate create() => CheckUpdate._();
  @$core.override
  CheckUpdate createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CheckUpdate getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CheckUpdate>(create);
  static CheckUpdate? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get devSn => $_getSZ(0);
  @$pb.TagNumber(1)
  set devSn($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDevSn() => $_has(0);
  @$pb.TagNumber(1)
  void clearDevSn() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get currentVersion => $_getSZ(1);
  @$pb.TagNumber(2)
  set currentVersion($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCurrentVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearCurrentVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  Result get result => $_getN(2);
  @$pb.TagNumber(3)
  set result(Result value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasResult() => $_has(2);
  @$pb.TagNumber(3)
  void clearResult() => $_clearField(3);
  @$pb.TagNumber(3)
  Result ensureResult() => $_ensure(2);
}

class OtaRequest extends $pb.GeneratedMessage {
  factory OtaRequest({
    $core.String? senderIp,
    $core.String? url,
    $core.String? newVersion,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (url != null) result.url = url;
    if (newVersion != null) result.newVersion = newVersion;
    return result;
  }

  OtaRequest._();

  factory OtaRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory OtaRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OtaRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aOS(2, _omitFieldNames ? '' : 'url')
    ..aOS(3, _omitFieldNames ? '' : 'newVersion')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OtaRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OtaRequest copyWith(void Function(OtaRequest) updates) =>
      super.copyWith((message) => updates(message as OtaRequest)) as OtaRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static OtaRequest create() => OtaRequest._();
  @$core.override
  OtaRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static OtaRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<OtaRequest>(create);
  static OtaRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get url => $_getSZ(1);
  @$pb.TagNumber(2)
  set url($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUrl() => $_has(1);
  @$pb.TagNumber(2)
  void clearUrl() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get newVersion => $_getSZ(2);
  @$pb.TagNumber(3)
  set newVersion($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasNewVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearNewVersion() => $_clearField(3);
}

class UpdateState extends $pb.GeneratedMessage {
  factory UpdateState({
    $core.String? senderIp,
    $core.int? pkgTotal,
    $core.int? pkgCurrent,
    $core.int? otaState,
    $core.int? downloadProgress,
    $core.String? otaStateDetails,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (pkgTotal != null) result.pkgTotal = pkgTotal;
    if (pkgCurrent != null) result.pkgCurrent = pkgCurrent;
    if (otaState != null) result.otaState = otaState;
    if (downloadProgress != null) result.downloadProgress = downloadProgress;
    if (otaStateDetails != null) result.otaStateDetails = otaStateDetails;
    return result;
  }

  UpdateState._();

  factory UpdateState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateState',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aI(2, _omitFieldNames ? '' : 'pkgTotal')
    ..aI(3, _omitFieldNames ? '' : 'pkgCurrent')
    ..aI(4, _omitFieldNames ? '' : 'otaState')
    ..aI(5, _omitFieldNames ? '' : 'downloadProgress')
    ..aOS(6, _omitFieldNames ? '' : 'otaStateDetails')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateState copyWith(void Function(UpdateState) updates) =>
      super.copyWith((message) => updates(message as UpdateState))
          as UpdateState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateState create() => UpdateState._();
  @$core.override
  UpdateState createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static UpdateState getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateState>(create);
  static UpdateState? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get pkgTotal => $_getIZ(1);
  @$pb.TagNumber(2)
  set pkgTotal($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPkgTotal() => $_has(1);
  @$pb.TagNumber(2)
  void clearPkgTotal() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get pkgCurrent => $_getIZ(2);
  @$pb.TagNumber(3)
  set pkgCurrent($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPkgCurrent() => $_has(2);
  @$pb.TagNumber(3)
  void clearPkgCurrent() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get otaState => $_getIZ(3);
  @$pb.TagNumber(4)
  set otaState($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOtaState() => $_has(3);
  @$pb.TagNumber(4)
  void clearOtaState() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get downloadProgress => $_getIZ(4);
  @$pb.TagNumber(5)
  set downloadProgress($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDownloadProgress() => $_has(4);
  @$pb.TagNumber(5)
  void clearDownloadProgress() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get otaStateDetails => $_getSZ(5);
  @$pb.TagNumber(6)
  set otaStateDetails($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasOtaStateDetails() => $_has(5);
  @$pb.TagNumber(6)
  void clearOtaStateDetails() => $_clearField(6);
}

class ScratchCode extends $pb.GeneratedMessage {
  factory ScratchCode({
    $core.String? vpTaskId,
    $core.String? code,
    $core.String? name,
  }) {
    final result = create();
    if (vpTaskId != null) result.vpTaskId = vpTaskId;
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    return result;
  }

  ScratchCode._();

  factory ScratchCode.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ScratchCode.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ScratchCode',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'vpTaskId')
    ..aOS(2, _omitFieldNames ? '' : 'code')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ScratchCode clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ScratchCode copyWith(void Function(ScratchCode) updates) =>
      super.copyWith((message) => updates(message as ScratchCode))
          as ScratchCode;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ScratchCode create() => ScratchCode._();
  @$core.override
  ScratchCode createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ScratchCode getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ScratchCode>(create);
  static ScratchCode? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get vpTaskId => $_getSZ(0);
  @$pb.TagNumber(1)
  set vpTaskId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVpTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearVpTaskId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get code => $_getSZ(1);
  @$pb.TagNumber(2)
  set code($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearCode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);
}

class ScracthStopReuqest extends $pb.GeneratedMessage {
  factory ScracthStopReuqest({
    $core.String? vpTaskId,
  }) {
    final result = create();
    if (vpTaskId != null) result.vpTaskId = vpTaskId;
    return result;
  }

  ScracthStopReuqest._();

  factory ScracthStopReuqest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ScracthStopReuqest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ScracthStopReuqest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'vpTaskId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ScracthStopReuqest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ScracthStopReuqest copyWith(void Function(ScracthStopReuqest) updates) =>
      super.copyWith((message) => updates(message as ScracthStopReuqest))
          as ScracthStopReuqest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ScracthStopReuqest create() => ScracthStopReuqest._();
  @$core.override
  ScracthStopReuqest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ScracthStopReuqest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ScracthStopReuqest>(create);
  static ScracthStopReuqest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get vpTaskId => $_getSZ(0);
  @$pb.TagNumber(1)
  set vpTaskId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVpTaskId() => $_has(0);
  @$pb.TagNumber(1)
  void clearVpTaskId() => $_clearField(1);
}

class ScratchRunRequest extends $pb.GeneratedMessage {
  factory ScratchRunRequest({
    $core.String? senderIp,
    ScratchCode? code,
    $core.String? schduleTime,
    ScratchRunRequest_ScratchRunScheudleType? schduleType,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (code != null) result.code = code;
    if (schduleTime != null) result.schduleTime = schduleTime;
    if (schduleType != null) result.schduleType = schduleType;
    return result;
  }

  ScratchRunRequest._();

  factory ScratchRunRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ScratchRunRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ScratchRunRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aOM<ScratchCode>(2, _omitFieldNames ? '' : 'code',
        subBuilder: ScratchCode.create)
    ..aOS(3, _omitFieldNames ? '' : 'schduleTime')
    ..aE<ScratchRunRequest_ScratchRunScheudleType>(
        4, _omitFieldNames ? '' : 'schduleType',
        enumValues: ScratchRunRequest_ScratchRunScheudleType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ScratchRunRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ScratchRunRequest copyWith(void Function(ScratchRunRequest) updates) =>
      super.copyWith((message) => updates(message as ScratchRunRequest))
          as ScratchRunRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ScratchRunRequest create() => ScratchRunRequest._();
  @$core.override
  ScratchRunRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ScratchRunRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ScratchRunRequest>(create);
  static ScratchRunRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  ScratchCode get code => $_getN(1);
  @$pb.TagNumber(2)
  set code(ScratchCode value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearCode() => $_clearField(2);
  @$pb.TagNumber(2)
  ScratchCode ensureCode() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.String get schduleTime => $_getSZ(2);
  @$pb.TagNumber(3)
  set schduleTime($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSchduleTime() => $_has(2);
  @$pb.TagNumber(3)
  void clearSchduleTime() => $_clearField(3);

  @$pb.TagNumber(4)
  ScratchRunRequest_ScratchRunScheudleType get schduleType => $_getN(3);
  @$pb.TagNumber(4)
  set schduleType(ScratchRunRequest_ScratchRunScheudleType value) =>
      $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasSchduleType() => $_has(3);
  @$pb.TagNumber(4)
  void clearSchduleType() => $_clearField(4);
}

class ScratchRuningStatus extends $pb.GeneratedMessage {
  factory ScratchRuningStatus({
    ScratchRuningStatus_ScratchRunStatus? status,
    ScratchCode? code,
  }) {
    final result = create();
    if (status != null) result.status = status;
    if (code != null) result.code = code;
    return result;
  }

  ScratchRuningStatus._();

  factory ScratchRuningStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ScratchRuningStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ScratchRuningStatus',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aE<ScratchRuningStatus_ScratchRunStatus>(
        1, _omitFieldNames ? '' : 'status',
        enumValues: ScratchRuningStatus_ScratchRunStatus.values)
    ..aOM<ScratchCode>(2, _omitFieldNames ? '' : 'code',
        subBuilder: ScratchCode.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ScratchRuningStatus clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ScratchRuningStatus copyWith(void Function(ScratchRuningStatus) updates) =>
      super.copyWith((message) => updates(message as ScratchRuningStatus))
          as ScratchRuningStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ScratchRuningStatus create() => ScratchRuningStatus._();
  @$core.override
  ScratchRuningStatus createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ScratchRuningStatus getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ScratchRuningStatus>(create);
  static ScratchRuningStatus? _defaultInstance;

  @$pb.TagNumber(1)
  ScratchRuningStatus_ScratchRunStatus get status => $_getN(0);
  @$pb.TagNumber(1)
  set status(ScratchRuningStatus_ScratchRunStatus value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => $_clearField(1);

  @$pb.TagNumber(2)
  ScratchCode get code => $_getN(1);
  @$pb.TagNumber(2)
  set code(ScratchCode value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearCode() => $_clearField(2);
  @$pb.TagNumber(2)
  ScratchCode ensureCode() => $_ensure(1);
}

class DeleteMediaFile extends $pb.GeneratedMessage {
  factory DeleteMediaFile({
    $core.String? senderIp,
    $core.int? mediaFileType,
    $core.Iterable<$core.String>? mediaFileName,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (mediaFileType != null) result.mediaFileType = mediaFileType;
    if (mediaFileName != null) result.mediaFileName.addAll(mediaFileName);
    return result;
  }

  DeleteMediaFile._();

  factory DeleteMediaFile.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteMediaFile.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteMediaFile',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aI(2, _omitFieldNames ? '' : 'mediaFileType')
    ..pPS(3, _omitFieldNames ? '' : 'mediaFileName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteMediaFile clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteMediaFile copyWith(void Function(DeleteMediaFile) updates) =>
      super.copyWith((message) => updates(message as DeleteMediaFile))
          as DeleteMediaFile;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteMediaFile create() => DeleteMediaFile._();
  @$core.override
  DeleteMediaFile createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static DeleteMediaFile getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteMediaFile>(create);
  static DeleteMediaFile? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get mediaFileType => $_getIZ(1);
  @$pb.TagNumber(2)
  set mediaFileType($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMediaFileType() => $_has(1);
  @$pb.TagNumber(2)
  void clearMediaFileType() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get mediaFileName => $_getList(2);
}

class CalibrationState extends $pb.GeneratedMessage {
  factory CalibrationState({
    $core.String? senderIp,
    CalibrationState_State? state,
    $core.String? message,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (state != null) result.state = state;
    if (message != null) result.message = message;
    return result;
  }

  CalibrationState._();

  factory CalibrationState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CalibrationState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CalibrationState',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aE<CalibrationState_State>(2, _omitFieldNames ? '' : 'state',
        enumValues: CalibrationState_State.values)
    ..aOS(3, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CalibrationState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CalibrationState copyWith(void Function(CalibrationState) updates) =>
      super.copyWith((message) => updates(message as CalibrationState))
          as CalibrationState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CalibrationState create() => CalibrationState._();
  @$core.override
  CalibrationState createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CalibrationState getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CalibrationState>(create);
  static CalibrationState? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  CalibrationState_State get state => $_getN(1);
  @$pb.TagNumber(2)
  set state(CalibrationState_State value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasState() => $_has(1);
  @$pb.TagNumber(2)
  void clearState() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get message => $_getSZ(2);
  @$pb.TagNumber(3)
  set message($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMessage() => $_has(2);
  @$pb.TagNumber(3)
  void clearMessage() => $_clearField(3);
}

class MocapCmd extends $pb.GeneratedMessage {
  factory MocapCmd({
    MocapCmd_MOCAP_CMD? mocapCmd,
    $core.String? mocapIp,
  }) {
    final result = create();
    if (mocapCmd != null) result.mocapCmd = mocapCmd;
    if (mocapIp != null) result.mocapIp = mocapIp;
    return result;
  }

  MocapCmd._();

  factory MocapCmd.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MocapCmd.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MocapCmd',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aE<MocapCmd_MOCAP_CMD>(1, _omitFieldNames ? '' : 'mocapCmd',
        enumValues: MocapCmd_MOCAP_CMD.values)
    ..aOS(2, _omitFieldNames ? '' : 'mocapIp')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MocapCmd clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MocapCmd copyWith(void Function(MocapCmd) updates) =>
      super.copyWith((message) => updates(message as MocapCmd)) as MocapCmd;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MocapCmd create() => MocapCmd._();
  @$core.override
  MocapCmd createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static MocapCmd getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MocapCmd>(create);
  static MocapCmd? _defaultInstance;

  @$pb.TagNumber(1)
  MocapCmd_MOCAP_CMD get mocapCmd => $_getN(0);
  @$pb.TagNumber(1)
  set mocapCmd(MocapCmd_MOCAP_CMD value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMocapCmd() => $_has(0);
  @$pb.TagNumber(1)
  void clearMocapCmd() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get mocapIp => $_getSZ(1);
  @$pb.TagNumber(2)
  set mocapIp($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMocapIp() => $_has(1);
  @$pb.TagNumber(2)
  void clearMocapIp() => $_clearField(2);
}

class MocapState extends $pb.GeneratedMessage {
  factory MocapState({
    $core.int? state,
    $core.String? describe,
  }) {
    final result = create();
    if (state != null) result.state = state;
    if (describe != null) result.describe = describe;
    return result;
  }

  MocapState._();

  factory MocapState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MocapState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MocapState',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'state')
    ..aOS(2, _omitFieldNames ? '' : 'describe')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MocapState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MocapState copyWith(void Function(MocapState) updates) =>
      super.copyWith((message) => updates(message as MocapState)) as MocapState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MocapState create() => MocapState._();
  @$core.override
  MocapState createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static MocapState getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MocapState>(create);
  static MocapState? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get state => $_getIZ(0);
  @$pb.TagNumber(1)
  set state($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasState() => $_has(0);
  @$pb.TagNumber(1)
  void clearState() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get describe => $_getSZ(1);
  @$pb.TagNumber(2)
  set describe($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDescribe() => $_has(1);
  @$pb.TagNumber(2)
  void clearDescribe() => $_clearField(2);
}

class VersionNum extends $pb.GeneratedMessage {
  factory VersionNum({
    Result? result,
    $core.int? num,
  }) {
    final result$ = create();
    if (result != null) result$.result = result;
    if (num != null) result$.num = num;
    return result$;
  }

  VersionNum._();

  factory VersionNum.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory VersionNum.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VersionNum',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<Result>(1, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..aI(2, _omitFieldNames ? '' : 'num')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VersionNum clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VersionNum copyWith(void Function(VersionNum) updates) =>
      super.copyWith((message) => updates(message as VersionNum)) as VersionNum;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VersionNum create() => VersionNum._();
  @$core.override
  VersionNum createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static VersionNum getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<VersionNum>(create);
  static VersionNum? _defaultInstance;

  @$pb.TagNumber(1)
  Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  Result ensureResult() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.int get num => $_getIZ(1);
  @$pb.TagNumber(2)
  set num($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNum() => $_has(1);
  @$pb.TagNumber(2)
  void clearNum() => $_clearField(2);
}

class GuideActionEntity extends $pb.GeneratedMessage {
  factory GuideActionEntity({
    $core.int? id,
    $core.String? name,
    $core.int? playDuration,
    $core.String? playUrl,
    $core.String? coverImage,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (playDuration != null) result.playDuration = playDuration;
    if (playUrl != null) result.playUrl = playUrl;
    if (coverImage != null) result.coverImage = coverImage;
    return result;
  }

  GuideActionEntity._();

  factory GuideActionEntity.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GuideActionEntity.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GuideActionEntity',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OF3)
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aI(3, _omitFieldNames ? '' : 'playDuration')
    ..aOS(4, _omitFieldNames ? '' : 'playUrl')
    ..aOS(5, _omitFieldNames ? '' : 'coverImage')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuideActionEntity clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuideActionEntity copyWith(void Function(GuideActionEntity) updates) =>
      super.copyWith((message) => updates(message as GuideActionEntity))
          as GuideActionEntity;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GuideActionEntity create() => GuideActionEntity._();
  @$core.override
  GuideActionEntity createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GuideActionEntity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GuideActionEntity>(create);
  static GuideActionEntity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get playDuration => $_getIZ(2);
  @$pb.TagNumber(3)
  set playDuration($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPlayDuration() => $_has(2);
  @$pb.TagNumber(3)
  void clearPlayDuration() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get playUrl => $_getSZ(3);
  @$pb.TagNumber(4)
  set playUrl($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPlayUrl() => $_has(3);
  @$pb.TagNumber(4)
  void clearPlayUrl() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get coverImage => $_getSZ(4);
  @$pb.TagNumber(5)
  set coverImage($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCoverImage() => $_has(4);
  @$pb.TagNumber(5)
  void clearCoverImage() => $_clearField(5);
}

class GuideExpressionEntity extends $pb.GeneratedMessage {
  factory GuideExpressionEntity({
    $core.int? id,
    $core.String? name,
    $core.int? playDuration,
    $core.String? playUrl,
    $core.String? coverImage,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (playDuration != null) result.playDuration = playDuration;
    if (playUrl != null) result.playUrl = playUrl;
    if (coverImage != null) result.coverImage = coverImage;
    return result;
  }

  GuideExpressionEntity._();

  factory GuideExpressionEntity.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GuideExpressionEntity.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GuideExpressionEntity',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OF3)
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aI(3, _omitFieldNames ? '' : 'playDuration')
    ..aOS(4, _omitFieldNames ? '' : 'playUrl')
    ..aOS(5, _omitFieldNames ? '' : 'coverImage')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuideExpressionEntity clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuideExpressionEntity copyWith(
          void Function(GuideExpressionEntity) updates) =>
      super.copyWith((message) => updates(message as GuideExpressionEntity))
          as GuideExpressionEntity;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GuideExpressionEntity create() => GuideExpressionEntity._();
  @$core.override
  GuideExpressionEntity createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GuideExpressionEntity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GuideExpressionEntity>(create);
  static GuideExpressionEntity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get playDuration => $_getIZ(2);
  @$pb.TagNumber(3)
  set playDuration($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPlayDuration() => $_has(2);
  @$pb.TagNumber(3)
  void clearPlayDuration() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get playUrl => $_getSZ(3);
  @$pb.TagNumber(4)
  set playUrl($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPlayUrl() => $_has(3);
  @$pb.TagNumber(4)
  void clearPlayUrl() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get coverImage => $_getSZ(4);
  @$pb.TagNumber(5)
  set coverImage($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCoverImage() => $_has(4);
  @$pb.TagNumber(5)
  void clearCoverImage() => $_clearField(5);
}

class GuideActionsResponse extends $pb.GeneratedMessage {
  factory GuideActionsResponse({
    Result? result,
    $core.Iterable<GuideActionEntity>? guideActions,
  }) {
    final result$ = create();
    if (result != null) result$.result = result;
    if (guideActions != null) result$.guideActions.addAll(guideActions);
    return result$;
  }

  GuideActionsResponse._();

  factory GuideActionsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GuideActionsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GuideActionsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<Result>(1, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..pPM<GuideActionEntity>(2, _omitFieldNames ? '' : 'guideActions',
        subBuilder: GuideActionEntity.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuideActionsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuideActionsResponse copyWith(void Function(GuideActionsResponse) updates) =>
      super.copyWith((message) => updates(message as GuideActionsResponse))
          as GuideActionsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GuideActionsResponse create() => GuideActionsResponse._();
  @$core.override
  GuideActionsResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GuideActionsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GuideActionsResponse>(create);
  static GuideActionsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  Result ensureResult() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<GuideActionEntity> get guideActions => $_getList(1);
}

class GuideExpressionsResponse extends $pb.GeneratedMessage {
  factory GuideExpressionsResponse({
    Result? result,
    $core.Iterable<GuideExpressionEntity>? expressions,
  }) {
    final result$ = create();
    if (result != null) result$.result = result;
    if (expressions != null) result$.expressions.addAll(expressions);
    return result$;
  }

  GuideExpressionsResponse._();

  factory GuideExpressionsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GuideExpressionsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GuideExpressionsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<Result>(1, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..pPM<GuideExpressionEntity>(2, _omitFieldNames ? '' : 'expressions',
        subBuilder: GuideExpressionEntity.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuideExpressionsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuideExpressionsResponse copyWith(
          void Function(GuideExpressionsResponse) updates) =>
      super.copyWith((message) => updates(message as GuideExpressionsResponse))
          as GuideExpressionsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GuideExpressionsResponse create() => GuideExpressionsResponse._();
  @$core.override
  GuideExpressionsResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GuideExpressionsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GuideExpressionsResponse>(create);
  static GuideExpressionsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  Result ensureResult() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<GuideExpressionEntity> get expressions => $_getList(1);
}

/// 智能大屏Entity
class SmartScreenEntity extends $pb.GeneratedMessage {
  factory SmartScreenEntity({
    $core.String? id,
    $core.String? screenIp,
    $core.Iterable<SmartScreenVideoEntity>? videoList,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (screenIp != null) result.screenIp = screenIp;
    if (videoList != null) result.videoList.addAll(videoList);
    return result;
  }

  SmartScreenEntity._();

  factory SmartScreenEntity.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SmartScreenEntity.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SmartScreenEntity',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'screenIp')
    ..pPM<SmartScreenVideoEntity>(3, _omitFieldNames ? '' : 'videoList',
        subBuilder: SmartScreenVideoEntity.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SmartScreenEntity clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SmartScreenEntity copyWith(void Function(SmartScreenEntity) updates) =>
      super.copyWith((message) => updates(message as SmartScreenEntity))
          as SmartScreenEntity;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SmartScreenEntity create() => SmartScreenEntity._();
  @$core.override
  SmartScreenEntity createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SmartScreenEntity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SmartScreenEntity>(create);
  static SmartScreenEntity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get screenIp => $_getSZ(1);
  @$pb.TagNumber(2)
  set screenIp($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasScreenIp() => $_has(1);
  @$pb.TagNumber(2)
  void clearScreenIp() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<SmartScreenVideoEntity> get videoList => $_getList(2);
}

class SmartScreenVideoEntity extends $pb.GeneratedMessage {
  factory SmartScreenVideoEntity({
    $core.String? id,
    $core.bool? enable,
    $core.int? port,
    $fixnum.Int64? playDuration,
    $core.Iterable<$core.String>? cmdList,
    PlayLocationEntity? location,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (enable != null) result.enable = enable;
    if (port != null) result.port = port;
    if (playDuration != null) result.playDuration = playDuration;
    if (cmdList != null) result.cmdList.addAll(cmdList);
    if (location != null) result.location = location;
    return result;
  }

  SmartScreenVideoEntity._();

  factory SmartScreenVideoEntity.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SmartScreenVideoEntity.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SmartScreenVideoEntity',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOB(2, _omitFieldNames ? '' : 'enable')
    ..aI(3, _omitFieldNames ? '' : 'port')
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'playDuration', $pb.PbFieldType.OF6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..pPS(5, _omitFieldNames ? '' : 'cmdList')
    ..aOM<PlayLocationEntity>(6, _omitFieldNames ? '' : 'location',
        subBuilder: PlayLocationEntity.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SmartScreenVideoEntity clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SmartScreenVideoEntity copyWith(
          void Function(SmartScreenVideoEntity) updates) =>
      super.copyWith((message) => updates(message as SmartScreenVideoEntity))
          as SmartScreenVideoEntity;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SmartScreenVideoEntity create() => SmartScreenVideoEntity._();
  @$core.override
  SmartScreenVideoEntity createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SmartScreenVideoEntity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SmartScreenVideoEntity>(create);
  static SmartScreenVideoEntity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get enable => $_getBF(1);
  @$pb.TagNumber(2)
  set enable($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEnable() => $_has(1);
  @$pb.TagNumber(2)
  void clearEnable() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get port => $_getIZ(2);
  @$pb.TagNumber(3)
  set port($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPort() => $_has(2);
  @$pb.TagNumber(3)
  void clearPort() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get playDuration => $_getI64(3);
  @$pb.TagNumber(4)
  set playDuration($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPlayDuration() => $_has(3);
  @$pb.TagNumber(4)
  void clearPlayDuration() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get cmdList => $_getList(4);

  @$pb.TagNumber(6)
  PlayLocationEntity get location => $_getN(5);
  @$pb.TagNumber(6)
  set location(PlayLocationEntity value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasLocation() => $_has(5);
  @$pb.TagNumber(6)
  void clearLocation() => $_clearField(6);
  @$pb.TagNumber(6)
  PlayLocationEntity ensureLocation() => $_ensure(5);
}

/// 视频或者接待的位置，在某段语音前或后进行
class PlayLocationEntity extends $pb.GeneratedMessage {
  factory PlayLocationEntity({
    $core.String? audioId,
    PlayLocationEntity_Type? locationType,
  }) {
    final result = create();
    if (audioId != null) result.audioId = audioId;
    if (locationType != null) result.locationType = locationType;
    return result;
  }

  PlayLocationEntity._();

  factory PlayLocationEntity.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PlayLocationEntity.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PlayLocationEntity',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'audioId')
    ..aE<PlayLocationEntity_Type>(2, _omitFieldNames ? '' : 'locationType',
        enumValues: PlayLocationEntity_Type.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PlayLocationEntity clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PlayLocationEntity copyWith(void Function(PlayLocationEntity) updates) =>
      super.copyWith((message) => updates(message as PlayLocationEntity))
          as PlayLocationEntity;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PlayLocationEntity create() => PlayLocationEntity._();
  @$core.override
  PlayLocationEntity createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static PlayLocationEntity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PlayLocationEntity>(create);
  static PlayLocationEntity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get audioId => $_getSZ(0);
  @$pb.TagNumber(1)
  set audioId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAudioId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAudioId() => $_clearField(1);

  @$pb.TagNumber(2)
  PlayLocationEntity_Type get locationType => $_getN(1);
  @$pb.TagNumber(2)
  set locationType(PlayLocationEntity_Type value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasLocationType() => $_has(1);
  @$pb.TagNumber(2)
  void clearLocationType() => $_clearField(2);
}

class GuideVipEntity extends $pb.GeneratedMessage {
  factory GuideVipEntity({
    $core.String? id,
    $core.int? playDuration,
    $core.Iterable<$core.String>? vipPeople,
    PlayLocationEntity? location,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (playDuration != null) result.playDuration = playDuration;
    if (vipPeople != null) result.vipPeople.addAll(vipPeople);
    if (location != null) result.location = location;
    return result;
  }

  GuideVipEntity._();

  factory GuideVipEntity.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GuideVipEntity.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GuideVipEntity',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aI(2, _omitFieldNames ? '' : 'playDuration',
        fieldType: $pb.PbFieldType.OU3)
    ..pPS(3, _omitFieldNames ? '' : 'vipPeople')
    ..aOM<PlayLocationEntity>(4, _omitFieldNames ? '' : 'location',
        subBuilder: PlayLocationEntity.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuideVipEntity clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuideVipEntity copyWith(void Function(GuideVipEntity) updates) =>
      super.copyWith((message) => updates(message as GuideVipEntity))
          as GuideVipEntity;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GuideVipEntity create() => GuideVipEntity._();
  @$core.override
  GuideVipEntity createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GuideVipEntity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GuideVipEntity>(create);
  static GuideVipEntity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get playDuration => $_getIZ(1);
  @$pb.TagNumber(2)
  set playDuration($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPlayDuration() => $_has(1);
  @$pb.TagNumber(2)
  void clearPlayDuration() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get vipPeople => $_getList(2);

  @$pb.TagNumber(4)
  PlayLocationEntity get location => $_getN(3);
  @$pb.TagNumber(4)
  set location(PlayLocationEntity value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasLocation() => $_has(3);
  @$pb.TagNumber(4)
  void clearLocation() => $_clearField(4);
  @$pb.TagNumber(4)
  PlayLocationEntity ensureLocation() => $_ensure(3);
}

/// 获取Vip管理库全部内容
class VipLibResponse extends $pb.GeneratedMessage {
  factory VipLibResponse({
    Result? result,
    $core.Iterable<VipLibResponseEntity>? vips,
  }) {
    final result$ = create();
    if (result != null) result$.result = result;
    if (vips != null) result$.vips.addAll(vips);
    return result$;
  }

  VipLibResponse._();

  factory VipLibResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory VipLibResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VipLibResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<Result>(1, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..pPM<VipLibResponseEntity>(2, _omitFieldNames ? '' : 'vips',
        subBuilder: VipLibResponseEntity.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VipLibResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VipLibResponse copyWith(void Function(VipLibResponse) updates) =>
      super.copyWith((message) => updates(message as VipLibResponse))
          as VipLibResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VipLibResponse create() => VipLibResponse._();
  @$core.override
  VipLibResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static VipLibResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<VipLibResponse>(create);
  static VipLibResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  Result ensureResult() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<VipLibResponseEntity> get vips => $_getList(1);
}

class ImageData extends $pb.GeneratedMessage {
  factory ImageData({
    $core.List<$core.int>? data,
    $core.String? fmt,
    $core.int? imgW,
    $core.int? imgH,
    $core.int? chann,
  }) {
    final result = create();
    if (data != null) result.data = data;
    if (fmt != null) result.fmt = fmt;
    if (imgW != null) result.imgW = imgW;
    if (imgH != null) result.imgH = imgH;
    if (chann != null) result.chann = chann;
    return result;
  }

  ImageData._();

  factory ImageData.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ImageData.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ImageData',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'data', $pb.PbFieldType.OY)
    ..aOS(2, _omitFieldNames ? '' : 'fmt')
    ..aI(3, _omitFieldNames ? '' : 'imgW')
    ..aI(4, _omitFieldNames ? '' : 'imgH')
    ..aI(5, _omitFieldNames ? '' : 'chann')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImageData clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImageData copyWith(void Function(ImageData) updates) =>
      super.copyWith((message) => updates(message as ImageData)) as ImageData;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ImageData create() => ImageData._();
  @$core.override
  ImageData createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ImageData getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ImageData>(create);
  static ImageData? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get data => $_getN(0);
  @$pb.TagNumber(1)
  set data($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasData() => $_has(0);
  @$pb.TagNumber(1)
  void clearData() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get fmt => $_getSZ(1);
  @$pb.TagNumber(2)
  set fmt($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFmt() => $_has(1);
  @$pb.TagNumber(2)
  void clearFmt() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get imgW => $_getIZ(2);
  @$pb.TagNumber(3)
  set imgW($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasImgW() => $_has(2);
  @$pb.TagNumber(3)
  void clearImgW() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get imgH => $_getIZ(3);
  @$pb.TagNumber(4)
  set imgH($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasImgH() => $_has(3);
  @$pb.TagNumber(4)
  void clearImgH() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get chann => $_getIZ(4);
  @$pb.TagNumber(5)
  set chann($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasChann() => $_has(4);
  @$pb.TagNumber(5)
  void clearChann() => $_clearField(5);
}

class VipFaceImgs extends $pb.GeneratedMessage {
  factory VipFaceImgs({
    Result? result,
    $core.Iterable<ImageData>? faceImages,
  }) {
    final result$ = create();
    if (result != null) result$.result = result;
    if (faceImages != null) result$.faceImages.addAll(faceImages);
    return result$;
  }

  VipFaceImgs._();

  factory VipFaceImgs.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory VipFaceImgs.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VipFaceImgs',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<Result>(1, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..pPM<ImageData>(2, _omitFieldNames ? '' : 'faceImages',
        subBuilder: ImageData.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VipFaceImgs clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VipFaceImgs copyWith(void Function(VipFaceImgs) updates) =>
      super.copyWith((message) => updates(message as VipFaceImgs))
          as VipFaceImgs;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VipFaceImgs create() => VipFaceImgs._();
  @$core.override
  VipFaceImgs createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static VipFaceImgs getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<VipFaceImgs>(create);
  static VipFaceImgs? _defaultInstance;

  @$pb.TagNumber(1)
  Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  Result ensureResult() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<ImageData> get faceImages => $_getList(1);
}

/// 新建Vip客户的request
class VipClientCreateRequest extends $pb.GeneratedMessage {
  factory VipClientCreateRequest({
    $core.String? id,
    $core.String? name,
    $core.int? interactiveTimes,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (interactiveTimes != null) result.interactiveTimes = interactiveTimes;
    return result;
  }

  VipClientCreateRequest._();

  factory VipClientCreateRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory VipClientCreateRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VipClientCreateRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aI(3, _omitFieldNames ? '' : 'interactiveTimes')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VipClientCreateRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VipClientCreateRequest copyWith(
          void Function(VipClientCreateRequest) updates) =>
      super.copyWith((message) => updates(message as VipClientCreateRequest))
          as VipClientCreateRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VipClientCreateRequest create() => VipClientCreateRequest._();
  @$core.override
  VipClientCreateRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static VipClientCreateRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<VipClientCreateRequest>(create);
  static VipClientCreateRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get interactiveTimes => $_getIZ(2);
  @$pb.TagNumber(3)
  set interactiveTimes($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasInteractiveTimes() => $_has(2);
  @$pb.TagNumber(3)
  void clearInteractiveTimes() => $_clearField(3);
}

/// 编辑Vip客户的Request
class VipClientEditRequest extends $pb.GeneratedMessage {
  factory VipClientEditRequest({
    $core.String? id,
    VipClientEditRequest_EditType? editType,
    $core.String? content,
    $core.int? times,
    $core.List<$core.int>? faceImage,
    $core.String? facePictureUrl,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (editType != null) result.editType = editType;
    if (content != null) result.content = content;
    if (times != null) result.times = times;
    if (faceImage != null) result.faceImage = faceImage;
    if (facePictureUrl != null) result.facePictureUrl = facePictureUrl;
    return result;
  }

  VipClientEditRequest._();

  factory VipClientEditRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory VipClientEditRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VipClientEditRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aE<VipClientEditRequest_EditType>(2, _omitFieldNames ? '' : 'editType',
        enumValues: VipClientEditRequest_EditType.values)
    ..aOS(3, _omitFieldNames ? '' : 'content')
    ..aI(4, _omitFieldNames ? '' : 'times')
    ..a<$core.List<$core.int>>(
        5, _omitFieldNames ? '' : 'faceImage', $pb.PbFieldType.OY)
    ..aOS(6, _omitFieldNames ? '' : 'facePictureUrl')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VipClientEditRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VipClientEditRequest copyWith(void Function(VipClientEditRequest) updates) =>
      super.copyWith((message) => updates(message as VipClientEditRequest))
          as VipClientEditRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VipClientEditRequest create() => VipClientEditRequest._();
  @$core.override
  VipClientEditRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static VipClientEditRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<VipClientEditRequest>(create);
  static VipClientEditRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  VipClientEditRequest_EditType get editType => $_getN(1);
  @$pb.TagNumber(2)
  set editType(VipClientEditRequest_EditType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasEditType() => $_has(1);
  @$pb.TagNumber(2)
  void clearEditType() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get content => $_getSZ(2);
  @$pb.TagNumber(3)
  set content($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasContent() => $_has(2);
  @$pb.TagNumber(3)
  void clearContent() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get times => $_getIZ(3);
  @$pb.TagNumber(4)
  set times($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTimes() => $_has(3);
  @$pb.TagNumber(4)
  void clearTimes() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.List<$core.int> get faceImage => $_getN(4);
  @$pb.TagNumber(5)
  set faceImage($core.List<$core.int> value) => $_setBytes(4, value);
  @$pb.TagNumber(5)
  $core.bool hasFaceImage() => $_has(4);
  @$pb.TagNumber(5)
  void clearFaceImage() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get facePictureUrl => $_getSZ(5);
  @$pb.TagNumber(6)
  set facePictureUrl($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasFacePictureUrl() => $_has(5);
  @$pb.TagNumber(6)
  void clearFacePictureUrl() => $_clearField(6);
}

class VipLibResponseEntity extends $pb.GeneratedMessage {
  factory VipLibResponseEntity({
    $core.String? id,
    $core.String? name,
    $core.Iterable<$core.String>? imageUrlArray,
    $core.String? interactiveContent,
    $core.int? interactiveTimes,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (imageUrlArray != null) result.imageUrlArray.addAll(imageUrlArray);
    if (interactiveContent != null)
      result.interactiveContent = interactiveContent;
    if (interactiveTimes != null) result.interactiveTimes = interactiveTimes;
    return result;
  }

  VipLibResponseEntity._();

  factory VipLibResponseEntity.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory VipLibResponseEntity.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VipLibResponseEntity',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..pPS(3, _omitFieldNames ? '' : 'imageUrlArray')
    ..aOS(4, _omitFieldNames ? '' : 'interactiveContent')
    ..aI(5, _omitFieldNames ? '' : 'interactiveTimes')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VipLibResponseEntity clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VipLibResponseEntity copyWith(void Function(VipLibResponseEntity) updates) =>
      super.copyWith((message) => updates(message as VipLibResponseEntity))
          as VipLibResponseEntity;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VipLibResponseEntity create() => VipLibResponseEntity._();
  @$core.override
  VipLibResponseEntity createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static VipLibResponseEntity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<VipLibResponseEntity>(create);
  static VipLibResponseEntity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get imageUrlArray => $_getList(2);

  @$pb.TagNumber(4)
  $core.String get interactiveContent => $_getSZ(3);
  @$pb.TagNumber(4)
  set interactiveContent($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasInteractiveContent() => $_has(3);
  @$pb.TagNumber(4)
  void clearInteractiveContent() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get interactiveTimes => $_getIZ(4);
  @$pb.TagNumber(5)
  set interactiveTimes($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasInteractiveTimes() => $_has(4);
  @$pb.TagNumber(5)
  void clearInteractiveTimes() => $_clearField(5);
}

/// 导览航点航线线编辑
class GuidePointLineBehaviour extends $pb.GeneratedMessage {
  factory GuidePointLineBehaviour({
    $core.int? headLagTime,
    $core.int? tailLagTime,
    $core.Iterable<GuideAudioActionEntity>? audioActions,
    $core.bool? smartScreenEnabled,
    SmartScreenEntity? smartScreenEntity,
    $core.bool? interruptAudio,
    $core.bool? vipReceptionEnabled,
    GuideVipEntity? vipEntity,
  }) {
    final result = create();
    if (headLagTime != null) result.headLagTime = headLagTime;
    if (tailLagTime != null) result.tailLagTime = tailLagTime;
    if (audioActions != null) result.audioActions.addAll(audioActions);
    if (smartScreenEnabled != null)
      result.smartScreenEnabled = smartScreenEnabled;
    if (smartScreenEntity != null) result.smartScreenEntity = smartScreenEntity;
    if (interruptAudio != null) result.interruptAudio = interruptAudio;
    if (vipReceptionEnabled != null)
      result.vipReceptionEnabled = vipReceptionEnabled;
    if (vipEntity != null) result.vipEntity = vipEntity;
    return result;
  }

  GuidePointLineBehaviour._();

  factory GuidePointLineBehaviour.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GuidePointLineBehaviour.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GuidePointLineBehaviour',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'headLagTime')
    ..aI(2, _omitFieldNames ? '' : 'tailLagTime')
    ..pPM<GuideAudioActionEntity>(3, _omitFieldNames ? '' : 'audioActions',
        subBuilder: GuideAudioActionEntity.create)
    ..aOB(4, _omitFieldNames ? '' : 'smartScreenEnabled')
    ..aOM<SmartScreenEntity>(5, _omitFieldNames ? '' : 'smartScreenEntity',
        subBuilder: SmartScreenEntity.create)
    ..aOB(6, _omitFieldNames ? '' : 'interruptAudio')
    ..aOB(7, _omitFieldNames ? '' : 'vipReceptionEnabled')
    ..aOM<GuideVipEntity>(8, _omitFieldNames ? '' : 'vipEntity',
        subBuilder: GuideVipEntity.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuidePointLineBehaviour clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuidePointLineBehaviour copyWith(
          void Function(GuidePointLineBehaviour) updates) =>
      super.copyWith((message) => updates(message as GuidePointLineBehaviour))
          as GuidePointLineBehaviour;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GuidePointLineBehaviour create() => GuidePointLineBehaviour._();
  @$core.override
  GuidePointLineBehaviour createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GuidePointLineBehaviour getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GuidePointLineBehaviour>(create);
  static GuidePointLineBehaviour? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get headLagTime => $_getIZ(0);
  @$pb.TagNumber(1)
  set headLagTime($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasHeadLagTime() => $_has(0);
  @$pb.TagNumber(1)
  void clearHeadLagTime() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get tailLagTime => $_getIZ(1);
  @$pb.TagNumber(2)
  set tailLagTime($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTailLagTime() => $_has(1);
  @$pb.TagNumber(2)
  void clearTailLagTime() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<GuideAudioActionEntity> get audioActions => $_getList(2);

  @$pb.TagNumber(4)
  $core.bool get smartScreenEnabled => $_getBF(3);
  @$pb.TagNumber(4)
  set smartScreenEnabled($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSmartScreenEnabled() => $_has(3);
  @$pb.TagNumber(4)
  void clearSmartScreenEnabled() => $_clearField(4);

  @$pb.TagNumber(5)
  SmartScreenEntity get smartScreenEntity => $_getN(4);
  @$pb.TagNumber(5)
  set smartScreenEntity(SmartScreenEntity value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasSmartScreenEntity() => $_has(4);
  @$pb.TagNumber(5)
  void clearSmartScreenEntity() => $_clearField(5);
  @$pb.TagNumber(5)
  SmartScreenEntity ensureSmartScreenEntity() => $_ensure(4);

  @$pb.TagNumber(6)
  $core.bool get interruptAudio => $_getBF(5);
  @$pb.TagNumber(6)
  set interruptAudio($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasInterruptAudio() => $_has(5);
  @$pb.TagNumber(6)
  void clearInterruptAudio() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get vipReceptionEnabled => $_getBF(6);
  @$pb.TagNumber(7)
  set vipReceptionEnabled($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasVipReceptionEnabled() => $_has(6);
  @$pb.TagNumber(7)
  void clearVipReceptionEnabled() => $_clearField(7);

  @$pb.TagNumber(8)
  GuideVipEntity get vipEntity => $_getN(7);
  @$pb.TagNumber(8)
  set vipEntity(GuideVipEntity value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasVipEntity() => $_has(7);
  @$pb.TagNumber(8)
  void clearVipEntity() => $_clearField(8);
  @$pb.TagNumber(8)
  GuideVipEntity ensureVipEntity() => $_ensure(7);
}

class GuideAudioActionEntity extends $pb.GeneratedMessage {
  factory GuideAudioActionEntity({
    $core.String? id,
    $core.String? audioId,
    $core.String? audioContent,
    $fixnum.Int64? playDuration,
    $core.Iterable<GuideActionBehaviour>? guideActions,
    $core.int? faceId,
    $core.bool? autoGenAction,
    GuideActionBehaviour? autoGenPreAction,
    GuideActionBehaviour? autoGenPostAction,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (audioId != null) result.audioId = audioId;
    if (audioContent != null) result.audioContent = audioContent;
    if (playDuration != null) result.playDuration = playDuration;
    if (guideActions != null) result.guideActions.addAll(guideActions);
    if (faceId != null) result.faceId = faceId;
    if (autoGenAction != null) result.autoGenAction = autoGenAction;
    if (autoGenPreAction != null) result.autoGenPreAction = autoGenPreAction;
    if (autoGenPostAction != null) result.autoGenPostAction = autoGenPostAction;
    return result;
  }

  GuideAudioActionEntity._();

  factory GuideAudioActionEntity.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GuideAudioActionEntity.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GuideAudioActionEntity',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'audioId')
    ..aOS(3, _omitFieldNames ? '' : 'audioContent')
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'playDuration', $pb.PbFieldType.OF6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..pPM<GuideActionBehaviour>(5, _omitFieldNames ? '' : 'guideActions',
        subBuilder: GuideActionBehaviour.create)
    ..aI(6, _omitFieldNames ? '' : 'faceId')
    ..aOB(7, _omitFieldNames ? '' : 'autoGenAction')
    ..aOM<GuideActionBehaviour>(8, _omitFieldNames ? '' : 'autoGenPreAction',
        subBuilder: GuideActionBehaviour.create)
    ..aOM<GuideActionBehaviour>(9, _omitFieldNames ? '' : 'autoGenPostAction',
        subBuilder: GuideActionBehaviour.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuideAudioActionEntity clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuideAudioActionEntity copyWith(
          void Function(GuideAudioActionEntity) updates) =>
      super.copyWith((message) => updates(message as GuideAudioActionEntity))
          as GuideAudioActionEntity;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GuideAudioActionEntity create() => GuideAudioActionEntity._();
  @$core.override
  GuideAudioActionEntity createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GuideAudioActionEntity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GuideAudioActionEntity>(create);
  static GuideAudioActionEntity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get audioId => $_getSZ(1);
  @$pb.TagNumber(2)
  set audioId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAudioId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAudioId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get audioContent => $_getSZ(2);
  @$pb.TagNumber(3)
  set audioContent($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAudioContent() => $_has(2);
  @$pb.TagNumber(3)
  void clearAudioContent() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get playDuration => $_getI64(3);
  @$pb.TagNumber(4)
  set playDuration($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPlayDuration() => $_has(3);
  @$pb.TagNumber(4)
  void clearPlayDuration() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<GuideActionBehaviour> get guideActions => $_getList(4);

  @$pb.TagNumber(6)
  $core.int get faceId => $_getIZ(5);
  @$pb.TagNumber(6)
  set faceId($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasFaceId() => $_has(5);
  @$pb.TagNumber(6)
  void clearFaceId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get autoGenAction => $_getBF(6);
  @$pb.TagNumber(7)
  set autoGenAction($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAutoGenAction() => $_has(6);
  @$pb.TagNumber(7)
  void clearAutoGenAction() => $_clearField(7);

  @$pb.TagNumber(8)
  GuideActionBehaviour get autoGenPreAction => $_getN(7);
  @$pb.TagNumber(8)
  set autoGenPreAction(GuideActionBehaviour value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasAutoGenPreAction() => $_has(7);
  @$pb.TagNumber(8)
  void clearAutoGenPreAction() => $_clearField(8);
  @$pb.TagNumber(8)
  GuideActionBehaviour ensureAutoGenPreAction() => $_ensure(7);

  @$pb.TagNumber(9)
  GuideActionBehaviour get autoGenPostAction => $_getN(8);
  @$pb.TagNumber(9)
  set autoGenPostAction(GuideActionBehaviour value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasAutoGenPostAction() => $_has(8);
  @$pb.TagNumber(9)
  void clearAutoGenPostAction() => $_clearField(9);
  @$pb.TagNumber(9)
  GuideActionBehaviour ensureAutoGenPostAction() => $_ensure(8);
}

class GuideActionBehaviour extends $pb.GeneratedMessage {
  factory GuideActionBehaviour({
    $core.String? id,
    $core.int? actionId,
    $core.int? actionInterval,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (actionId != null) result.actionId = actionId;
    if (actionInterval != null) result.actionInterval = actionInterval;
    return result;
  }

  GuideActionBehaviour._();

  factory GuideActionBehaviour.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GuideActionBehaviour.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GuideActionBehaviour',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aI(2, _omitFieldNames ? '' : 'actionId', fieldType: $pb.PbFieldType.OF3)
    ..aI(3, _omitFieldNames ? '' : 'actionInterval')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuideActionBehaviour clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuideActionBehaviour copyWith(void Function(GuideActionBehaviour) updates) =>
      super.copyWith((message) => updates(message as GuideActionBehaviour))
          as GuideActionBehaviour;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GuideActionBehaviour create() => GuideActionBehaviour._();
  @$core.override
  GuideActionBehaviour createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GuideActionBehaviour getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GuideActionBehaviour>(create);
  static GuideActionBehaviour? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get actionId => $_getIZ(1);
  @$pb.TagNumber(2)
  set actionId($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasActionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearActionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get actionInterval => $_getIZ(2);
  @$pb.TagNumber(3)
  set actionInterval($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasActionInterval() => $_has(2);
  @$pb.TagNumber(3)
  void clearActionInterval() => $_clearField(3);
}

class PointTask extends $pb.GeneratedMessage {
  factory PointTask({
    $core.int? id,
    $core.String? name,
    Pose2D? pose,
    GuidePointLineBehaviour? pointBehav,
    GuidePointLineBehaviour? lineBehav,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (pose != null) result.pose = pose;
    if (pointBehav != null) result.pointBehav = pointBehav;
    if (lineBehav != null) result.lineBehav = lineBehav;
    return result;
  }

  PointTask._();

  factory PointTask.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PointTask.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PointTask',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOM<Pose2D>(3, _omitFieldNames ? '' : 'pose', subBuilder: Pose2D.create)
    ..aOM<GuidePointLineBehaviour>(4, _omitFieldNames ? '' : 'pointBehav',
        subBuilder: GuidePointLineBehaviour.create)
    ..aOM<GuidePointLineBehaviour>(5, _omitFieldNames ? '' : 'lineBehav',
        subBuilder: GuidePointLineBehaviour.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PointTask clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PointTask copyWith(void Function(PointTask) updates) =>
      super.copyWith((message) => updates(message as PointTask)) as PointTask;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PointTask create() => PointTask._();
  @$core.override
  PointTask createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static PointTask getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PointTask>(create);
  static PointTask? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  Pose2D get pose => $_getN(2);
  @$pb.TagNumber(3)
  set pose(Pose2D value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasPose() => $_has(2);
  @$pb.TagNumber(3)
  void clearPose() => $_clearField(3);
  @$pb.TagNumber(3)
  Pose2D ensurePose() => $_ensure(2);

  @$pb.TagNumber(4)
  GuidePointLineBehaviour get pointBehav => $_getN(3);
  @$pb.TagNumber(4)
  set pointBehav(GuidePointLineBehaviour value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasPointBehav() => $_has(3);
  @$pb.TagNumber(4)
  void clearPointBehav() => $_clearField(4);
  @$pb.TagNumber(4)
  GuidePointLineBehaviour ensurePointBehav() => $_ensure(3);

  @$pb.TagNumber(5)
  GuidePointLineBehaviour get lineBehav => $_getN(4);
  @$pb.TagNumber(5)
  set lineBehav(GuidePointLineBehaviour value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasLineBehav() => $_has(4);
  @$pb.TagNumber(5)
  void clearLineBehav() => $_clearField(5);
  @$pb.TagNumber(5)
  GuidePointLineBehaviour ensureLineBehav() => $_ensure(4);
}

class GuideTask extends $pb.GeneratedMessage {
  factory GuideTask({
    $core.String? id,
    $core.String? name,
    $core.Iterable<PointTask>? points,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (points != null) result.points.addAll(points);
    return result;
  }

  GuideTask._();

  factory GuideTask.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GuideTask.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GuideTask',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..pPM<PointTask>(3, _omitFieldNames ? '' : 'points',
        subBuilder: PointTask.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuideTask clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuideTask copyWith(void Function(GuideTask) updates) =>
      super.copyWith((message) => updates(message as GuideTask)) as GuideTask;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GuideTask create() => GuideTask._();
  @$core.override
  GuideTask createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GuideTask getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GuideTask>(create);
  static GuideTask? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<PointTask> get points => $_getList(2);
}

class UpdateGuideTask extends $pb.GeneratedMessage {
  factory UpdateGuideTask({
    $core.String? mapName,
    $core.Iterable<GuideTask>? tasks,
  }) {
    final result = create();
    if (mapName != null) result.mapName = mapName;
    if (tasks != null) result.tasks.addAll(tasks);
    return result;
  }

  UpdateGuideTask._();

  factory UpdateGuideTask.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateGuideTask.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateGuideTask',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'mapName')
    ..pPM<GuideTask>(2, _omitFieldNames ? '' : 'tasks',
        subBuilder: GuideTask.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateGuideTask clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateGuideTask copyWith(void Function(UpdateGuideTask) updates) =>
      super.copyWith((message) => updates(message as UpdateGuideTask))
          as UpdateGuideTask;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateGuideTask create() => UpdateGuideTask._();
  @$core.override
  UpdateGuideTask createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static UpdateGuideTask getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateGuideTask>(create);
  static UpdateGuideTask? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get mapName => $_getSZ(0);
  @$pb.TagNumber(1)
  set mapName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMapName() => $_has(0);
  @$pb.TagNumber(1)
  void clearMapName() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<GuideTask> get tasks => $_getList(1);
}

class UpdateGuideTaskResponse extends $pb.GeneratedMessage {
  factory UpdateGuideTaskResponse({
    Result? result,
  }) {
    final result$ = create();
    if (result != null) result$.result = result;
    return result$;
  }

  UpdateGuideTaskResponse._();

  factory UpdateGuideTaskResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateGuideTaskResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateGuideTaskResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<Result>(1, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateGuideTaskResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateGuideTaskResponse copyWith(
          void Function(UpdateGuideTaskResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateGuideTaskResponse))
          as UpdateGuideTaskResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateGuideTaskResponse create() => UpdateGuideTaskResponse._();
  @$core.override
  UpdateGuideTaskResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static UpdateGuideTaskResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateGuideTaskResponse>(create);
  static UpdateGuideTaskResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  Result ensureResult() => $_ensure(0);
}

class UpdateTts extends $pb.GeneratedMessage {
  factory UpdateTts({
    $core.String? id,
    $core.String? content,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (content != null) result.content = content;
    return result;
  }

  UpdateTts._();

  factory UpdateTts.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateTts.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateTts',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'content')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTts clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTts copyWith(void Function(UpdateTts) updates) =>
      super.copyWith((message) => updates(message as UpdateTts)) as UpdateTts;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateTts create() => UpdateTts._();
  @$core.override
  UpdateTts createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static UpdateTts getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpdateTts>(create);
  static UpdateTts? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get content => $_getSZ(1);
  @$pb.TagNumber(2)
  set content($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasContent() => $_has(1);
  @$pb.TagNumber(2)
  void clearContent() => $_clearField(2);
}

class TtsActionEntity extends $pb.GeneratedMessage {
  factory TtsActionEntity({
    $core.String? id,
    TtsActionEntity_Action? action,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (action != null) result.action = action;
    return result;
  }

  TtsActionEntity._();

  factory TtsActionEntity.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TtsActionEntity.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TtsActionEntity',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aE<TtsActionEntity_Action>(2, _omitFieldNames ? '' : 'action',
        enumValues: TtsActionEntity_Action.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TtsActionEntity clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TtsActionEntity copyWith(void Function(TtsActionEntity) updates) =>
      super.copyWith((message) => updates(message as TtsActionEntity))
          as TtsActionEntity;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TtsActionEntity create() => TtsActionEntity._();
  @$core.override
  TtsActionEntity createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TtsActionEntity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TtsActionEntity>(create);
  static TtsActionEntity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  TtsActionEntity_Action get action => $_getN(1);
  @$pb.TagNumber(2)
  set action(TtsActionEntity_Action value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAction() => $_has(1);
  @$pb.TagNumber(2)
  void clearAction() => $_clearField(2);
}

class CtrlTtsResponse extends $pb.GeneratedMessage {
  factory CtrlTtsResponse({
    Result? result,
    CtrlTtsResponse_State? state,
    $core.bool? hasExactDuration,
  }) {
    final result$ = create();
    if (result != null) result$.result = result;
    if (state != null) result$.state = state;
    if (hasExactDuration != null) result$.hasExactDuration = hasExactDuration;
    return result$;
  }

  CtrlTtsResponse._();

  factory CtrlTtsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CtrlTtsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CtrlTtsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<Result>(1, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..aE<CtrlTtsResponse_State>(2, _omitFieldNames ? '' : 'state',
        enumValues: CtrlTtsResponse_State.values)
    ..aOB(3, _omitFieldNames ? '' : 'hasExactDuration',
        protoName: 'hasExactDuration')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CtrlTtsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CtrlTtsResponse copyWith(void Function(CtrlTtsResponse) updates) =>
      super.copyWith((message) => updates(message as CtrlTtsResponse))
          as CtrlTtsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CtrlTtsResponse create() => CtrlTtsResponse._();
  @$core.override
  CtrlTtsResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CtrlTtsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CtrlTtsResponse>(create);
  static CtrlTtsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  Result ensureResult() => $_ensure(0);

  @$pb.TagNumber(2)
  CtrlTtsResponse_State get state => $_getN(1);
  @$pb.TagNumber(2)
  set state(CtrlTtsResponse_State value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasState() => $_has(1);
  @$pb.TagNumber(2)
  void clearState() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get hasExactDuration => $_getBF(2);
  @$pb.TagNumber(3)
  set hasExactDuration($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHasExactDuration() => $_has(2);
  @$pb.TagNumber(3)
  void clearHasExactDuration() => $_clearField(3);
}

class TtsDurationResponse extends $pb.GeneratedMessage {
  factory TtsDurationResponse({
    Result? result,
    $fixnum.Int64? playDuration,
  }) {
    final result$ = create();
    if (result != null) result$.result = result;
    if (playDuration != null) result$.playDuration = playDuration;
    return result$;
  }

  TtsDurationResponse._();

  factory TtsDurationResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TtsDurationResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TtsDurationResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<Result>(1, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'playDuration', $pb.PbFieldType.OF6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TtsDurationResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TtsDurationResponse copyWith(void Function(TtsDurationResponse) updates) =>
      super.copyWith((message) => updates(message as TtsDurationResponse))
          as TtsDurationResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TtsDurationResponse create() => TtsDurationResponse._();
  @$core.override
  TtsDurationResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TtsDurationResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TtsDurationResponse>(create);
  static TtsDurationResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  Result ensureResult() => $_ensure(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get playDuration => $_getI64(1);
  @$pb.TagNumber(2)
  set playDuration($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPlayDuration() => $_has(1);
  @$pb.TagNumber(2)
  void clearPlayDuration() => $_clearField(2);
}

class BridgeSwitchStatus extends $pb.GeneratedMessage {
  factory BridgeSwitchStatus({
    BridgeSwitchType? type,
    $core.bool? isActive,
  }) {
    final result = create();
    if (type != null) result.type = type;
    if (isActive != null) result.isActive = isActive;
    return result;
  }

  BridgeSwitchStatus._();

  factory BridgeSwitchStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BridgeSwitchStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BridgeSwitchStatus',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aE<BridgeSwitchType>(1, _omitFieldNames ? '' : 'type',
        enumValues: BridgeSwitchType.values)
    ..aOB(2, _omitFieldNames ? '' : 'isActive')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BridgeSwitchStatus clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BridgeSwitchStatus copyWith(void Function(BridgeSwitchStatus) updates) =>
      super.copyWith((message) => updates(message as BridgeSwitchStatus))
          as BridgeSwitchStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BridgeSwitchStatus create() => BridgeSwitchStatus._();
  @$core.override
  BridgeSwitchStatus createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static BridgeSwitchStatus getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BridgeSwitchStatus>(create);
  static BridgeSwitchStatus? _defaultInstance;

  @$pb.TagNumber(1)
  BridgeSwitchType get type => $_getN(0);
  @$pb.TagNumber(1)
  set type(BridgeSwitchType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get isActive => $_getBF(1);
  @$pb.TagNumber(2)
  set isActive($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIsActive() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsActive() => $_clearField(2);
}

class BridgeSwitchRequest extends $pb.GeneratedMessage {
  factory BridgeSwitchRequest({
    $core.String? senderIp,
    $core.Iterable<BridgeSwitchStatus>? status,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (status != null) result.status.addAll(status);
    return result;
  }

  BridgeSwitchRequest._();

  factory BridgeSwitchRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BridgeSwitchRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BridgeSwitchRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..pPM<BridgeSwitchStatus>(2, _omitFieldNames ? '' : 'status',
        subBuilder: BridgeSwitchStatus.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BridgeSwitchRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BridgeSwitchRequest copyWith(void Function(BridgeSwitchRequest) updates) =>
      super.copyWith((message) => updates(message as BridgeSwitchRequest))
          as BridgeSwitchRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BridgeSwitchRequest create() => BridgeSwitchRequest._();
  @$core.override
  BridgeSwitchRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static BridgeSwitchRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BridgeSwitchRequest>(create);
  static BridgeSwitchRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<BridgeSwitchStatus> get status => $_getList(1);
}

class BridgeSwitchResponse extends $pb.GeneratedMessage {
  factory BridgeSwitchResponse({
    $core.Iterable<BridgeSwitchStatus>? status,
  }) {
    final result = create();
    if (status != null) result.status.addAll(status);
    return result;
  }

  BridgeSwitchResponse._();

  factory BridgeSwitchResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BridgeSwitchResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BridgeSwitchResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..pPM<BridgeSwitchStatus>(1, _omitFieldNames ? '' : 'status',
        subBuilder: BridgeSwitchStatus.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BridgeSwitchResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BridgeSwitchResponse copyWith(void Function(BridgeSwitchResponse) updates) =>
      super.copyWith((message) => updates(message as BridgeSwitchResponse))
          as BridgeSwitchResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BridgeSwitchResponse create() => BridgeSwitchResponse._();
  @$core.override
  BridgeSwitchResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static BridgeSwitchResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BridgeSwitchResponse>(create);
  static BridgeSwitchResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BridgeSwitchStatus> get status => $_getList(0);
}

class HeadMoveRequest extends $pb.GeneratedMessage {
  factory HeadMoveRequest({
    $core.String? senderIp,
    $core.double? shakeAngle,
    $core.double? nodAngle,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (shakeAngle != null) result.shakeAngle = shakeAngle;
    if (nodAngle != null) result.nodAngle = nodAngle;
    return result;
  }

  HeadMoveRequest._();

  factory HeadMoveRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory HeadMoveRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HeadMoveRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aD(2, _omitFieldNames ? '' : 'shakeAngle', fieldType: $pb.PbFieldType.OF)
    ..aD(3, _omitFieldNames ? '' : 'nodAngle', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HeadMoveRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HeadMoveRequest copyWith(void Function(HeadMoveRequest) updates) =>
      super.copyWith((message) => updates(message as HeadMoveRequest))
          as HeadMoveRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static HeadMoveRequest create() => HeadMoveRequest._();
  @$core.override
  HeadMoveRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static HeadMoveRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HeadMoveRequest>(create);
  static HeadMoveRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get shakeAngle => $_getN(1);
  @$pb.TagNumber(2)
  set shakeAngle($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasShakeAngle() => $_has(1);
  @$pb.TagNumber(2)
  void clearShakeAngle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get nodAngle => $_getN(2);
  @$pb.TagNumber(3)
  set nodAngle($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasNodAngle() => $_has(2);
  @$pb.TagNumber(3)
  void clearNodAngle() => $_clearField(3);
}

/// 欧拉角 (roll, pitch, yaw)
class Quaternion extends $pb.GeneratedMessage {
  factory Quaternion({
    $core.double? roll,
    $core.double? pitch,
    $core.double? yaw,
  }) {
    final result = create();
    if (roll != null) result.roll = roll;
    if (pitch != null) result.pitch = pitch;
    if (yaw != null) result.yaw = yaw;
    return result;
  }

  Quaternion._();

  factory Quaternion.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Quaternion.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Quaternion',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aD(1, _omitFieldNames ? '' : 'roll', fieldType: $pb.PbFieldType.OF)
    ..aD(2, _omitFieldNames ? '' : 'pitch', fieldType: $pb.PbFieldType.OF)
    ..aD(3, _omitFieldNames ? '' : 'yaw', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Quaternion clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Quaternion copyWith(void Function(Quaternion) updates) =>
      super.copyWith((message) => updates(message as Quaternion)) as Quaternion;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Quaternion create() => Quaternion._();
  @$core.override
  Quaternion createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Quaternion getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Quaternion>(create);
  static Quaternion? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get roll => $_getN(0);
  @$pb.TagNumber(1)
  set roll($core.double value) => $_setFloat(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRoll() => $_has(0);
  @$pb.TagNumber(1)
  void clearRoll() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get pitch => $_getN(1);
  @$pb.TagNumber(2)
  set pitch($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPitch() => $_has(1);
  @$pb.TagNumber(2)
  void clearPitch() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get yaw => $_getN(2);
  @$pb.TagNumber(3)
  set yaw($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasYaw() => $_has(2);
  @$pb.TagNumber(3)
  void clearYaw() => $_clearField(3);
}

/// 三维向量 (x, y, z)
class Vector3 extends $pb.GeneratedMessage {
  factory Vector3({
    $core.double? x,
    $core.double? y,
    $core.double? z,
  }) {
    final result = create();
    if (x != null) result.x = x;
    if (y != null) result.y = y;
    if (z != null) result.z = z;
    return result;
  }

  Vector3._();

  factory Vector3.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Vector3.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Vector3',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aD(1, _omitFieldNames ? '' : 'x')
    ..aD(2, _omitFieldNames ? '' : 'y')
    ..aD(3, _omitFieldNames ? '' : 'z')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Vector3 clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Vector3 copyWith(void Function(Vector3) updates) =>
      super.copyWith((message) => updates(message as Vector3)) as Vector3;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Vector3 create() => Vector3._();
  @$core.override
  Vector3 createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Vector3 getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Vector3>(create);
  static Vector3? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get x => $_getN(0);
  @$pb.TagNumber(1)
  set x($core.double value) => $_setDouble(0, value);
  @$pb.TagNumber(1)
  $core.bool hasX() => $_has(0);
  @$pb.TagNumber(1)
  void clearX() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get y => $_getN(1);
  @$pb.TagNumber(2)
  set y($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasY() => $_has(1);
  @$pb.TagNumber(2)
  void clearY() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get z => $_getN(2);
  @$pb.TagNumber(3)
  set z($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasZ() => $_has(2);
  @$pb.TagNumber(3)
  void clearZ() => $_clearField(3);
}

/// 运行配置：选择模式 +（在定位模式下）复用地图路径
class SetSlamModeRequest extends $pb.GeneratedMessage {
  factory SetSlamModeRequest({
    $core.String? senderIp,
    SlamMode? mode,
    $core.String? reusedMapPath,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (mode != null) result.mode = mode;
    if (reusedMapPath != null) result.reusedMapPath = reusedMapPath;
    return result;
  }

  SetSlamModeRequest._();

  factory SetSlamModeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetSlamModeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetSlamModeRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aE<SlamMode>(2, _omitFieldNames ? '' : 'mode',
        enumValues: SlamMode.values)
    ..aOS(3, _omitFieldNames ? '' : 'reusedMapPath')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetSlamModeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetSlamModeRequest copyWith(void Function(SetSlamModeRequest) updates) =>
      super.copyWith((message) => updates(message as SetSlamModeRequest))
          as SetSlamModeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetSlamModeRequest create() => SetSlamModeRequest._();
  @$core.override
  SetSlamModeRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SetSlamModeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetSlamModeRequest>(create);
  static SetSlamModeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  SlamMode get mode => $_getN(1);
  @$pb.TagNumber(2)
  set mode(SlamMode value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMode() => $_has(1);
  @$pb.TagNumber(2)
  void clearMode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get reusedMapPath => $_getSZ(2);
  @$pb.TagNumber(3)
  set reusedMapPath($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReusedMapPath() => $_has(2);
  @$pb.TagNumber(3)
  void clearReusedMapPath() => $_clearField(3);
}

/// 设置导航模式请求
class SetNavModeRequest extends $pb.GeneratedMessage {
  factory SetNavModeRequest({
    $core.String? senderIp,
    NavMode? mode,
    $core.String? dir,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (mode != null) result.mode = mode;
    if (dir != null) result.dir = dir;
    return result;
  }

  SetNavModeRequest._();

  factory SetNavModeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetNavModeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetNavModeRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aE<NavMode>(2, _omitFieldNames ? '' : 'mode', enumValues: NavMode.values)
    ..aOS(3, _omitFieldNames ? '' : 'dir')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetNavModeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetNavModeRequest copyWith(void Function(SetNavModeRequest) updates) =>
      super.copyWith((message) => updates(message as SetNavModeRequest))
          as SetNavModeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetNavModeRequest create() => SetNavModeRequest._();
  @$core.override
  SetNavModeRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SetNavModeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetNavModeRequest>(create);
  static SetNavModeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  NavMode get mode => $_getN(1);
  @$pb.TagNumber(2)
  set mode(NavMode value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMode() => $_has(1);
  @$pb.TagNumber(2)
  void clearMode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get dir => $_getSZ(2);
  @$pb.TagNumber(3)
  set dir($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDir() => $_has(2);
  @$pb.TagNumber(3)
  void clearDir() => $_clearField(3);
}

/// 设置目标点并开始导航请求
class SetTargetGoalRequest extends $pb.GeneratedMessage {
  factory SetTargetGoalRequest({
    $core.String? senderIp,
    $core.int? goalId,
    $core.String? frameId,
    Vector3? position,
    Quaternion? orientation,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (goalId != null) result.goalId = goalId;
    if (frameId != null) result.frameId = frameId;
    if (position != null) result.position = position;
    if (orientation != null) result.orientation = orientation;
    return result;
  }

  SetTargetGoalRequest._();

  factory SetTargetGoalRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetTargetGoalRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetTargetGoalRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aI(2, _omitFieldNames ? '' : 'goalId')
    ..aOS(3, _omitFieldNames ? '' : 'frameId')
    ..aOM<Vector3>(4, _omitFieldNames ? '' : 'position',
        subBuilder: Vector3.create)
    ..aOM<Quaternion>(5, _omitFieldNames ? '' : 'orientation',
        subBuilder: Quaternion.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetTargetGoalRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetTargetGoalRequest copyWith(void Function(SetTargetGoalRequest) updates) =>
      super.copyWith((message) => updates(message as SetTargetGoalRequest))
          as SetTargetGoalRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetTargetGoalRequest create() => SetTargetGoalRequest._();
  @$core.override
  SetTargetGoalRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SetTargetGoalRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetTargetGoalRequest>(create);
  static SetTargetGoalRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get goalId => $_getIZ(1);
  @$pb.TagNumber(2)
  set goalId($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasGoalId() => $_has(1);
  @$pb.TagNumber(2)
  void clearGoalId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get frameId => $_getSZ(2);
  @$pb.TagNumber(3)
  set frameId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFrameId() => $_has(2);
  @$pb.TagNumber(3)
  void clearFrameId() => $_clearField(3);

  @$pb.TagNumber(4)
  Vector3 get position => $_getN(3);
  @$pb.TagNumber(4)
  set position(Vector3 value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasPosition() => $_has(3);
  @$pb.TagNumber(4)
  void clearPosition() => $_clearField(4);
  @$pb.TagNumber(4)
  Vector3 ensurePosition() => $_ensure(3);

  @$pb.TagNumber(5)
  Quaternion get orientation => $_getN(4);
  @$pb.TagNumber(5)
  set orientation(Quaternion value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasOrientation() => $_has(4);
  @$pb.TagNumber(5)
  void clearOrientation() => $_clearField(5);
  @$pb.TagNumber(5)
  Quaternion ensureOrientation() => $_ensure(4);
}

/// 导航任务控制请求
class SendNavTaskCmdRequest extends $pb.GeneratedMessage {
  factory SendNavTaskCmdRequest({
    $core.String? senderIp,
    TaskCmd? cmd,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (cmd != null) result.cmd = cmd;
    return result;
  }

  SendNavTaskCmdRequest._();

  factory SendNavTaskCmdRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SendNavTaskCmdRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SendNavTaskCmdRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aE<TaskCmd>(2, _omitFieldNames ? '' : 'cmd', enumValues: TaskCmd.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendNavTaskCmdRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendNavTaskCmdRequest copyWith(
          void Function(SendNavTaskCmdRequest) updates) =>
      super.copyWith((message) => updates(message as SendNavTaskCmdRequest))
          as SendNavTaskCmdRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SendNavTaskCmdRequest create() => SendNavTaskCmdRequest._();
  @$core.override
  SendNavTaskCmdRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SendNavTaskCmdRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SendNavTaskCmdRequest>(create);
  static SendNavTaskCmdRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  TaskCmd get cmd => $_getN(1);
  @$pb.TagNumber(2)
  set cmd(TaskCmd value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCmd() => $_has(1);
  @$pb.TagNumber(2)
  void clearCmd() => $_clearField(2);
}

/// 全量点云地图数据
class getPointCloudMapResponse extends $pb.GeneratedMessage {
  factory getPointCloudMapResponse({
    Result? result,
    PointCloud2? data,
  }) {
    final result$ = create();
    if (result != null) result$.result = result;
    if (data != null) result$.data = data;
    return result$;
  }

  getPointCloudMapResponse._();

  factory getPointCloudMapResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory getPointCloudMapResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'getPointCloudMapResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<Result>(1, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..aOM<PointCloud2>(2, _omitFieldNames ? '' : 'data',
        subBuilder: PointCloud2.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  getPointCloudMapResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  getPointCloudMapResponse copyWith(
          void Function(getPointCloudMapResponse) updates) =>
      super.copyWith((message) => updates(message as getPointCloudMapResponse))
          as getPointCloudMapResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static getPointCloudMapResponse create() => getPointCloudMapResponse._();
  @$core.override
  getPointCloudMapResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static getPointCloudMapResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<getPointCloudMapResponse>(create);
  static getPointCloudMapResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  Result ensureResult() => $_ensure(0);

  @$pb.TagNumber(2)
  PointCloud2 get data => $_getN(1);
  @$pb.TagNumber(2)
  set data(PointCloud2 value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasData() => $_has(1);
  @$pb.TagNumber(2)
  void clearData() => $_clearField(2);
  @$pb.TagNumber(2)
  PointCloud2 ensureData() => $_ensure(1);
}

/// 感知开关请求
class enablePerceptionRequest extends $pb.GeneratedMessage {
  factory enablePerceptionRequest({
    $core.String? senderIp,
    $core.bool? isActive,
  }) {
    final result = create();
    if (senderIp != null) result.senderIp = senderIp;
    if (isActive != null) result.isActive = isActive;
    return result;
  }

  enablePerceptionRequest._();

  factory enablePerceptionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory enablePerceptionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'enablePerceptionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'senderIp')
    ..aOB(2, _omitFieldNames ? '' : 'isActive')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  enablePerceptionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  enablePerceptionRequest copyWith(
          void Function(enablePerceptionRequest) updates) =>
      super.copyWith((message) => updates(message as enablePerceptionRequest))
          as enablePerceptionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static enablePerceptionRequest create() => enablePerceptionRequest._();
  @$core.override
  enablePerceptionRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static enablePerceptionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<enablePerceptionRequest>(create);
  static enablePerceptionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get senderIp => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderIp($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSenderIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderIp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get isActive => $_getBF(1);
  @$pb.TagNumber(2)
  set isActive($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIsActive() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsActive() => $_clearField(2);
}

class TrajUnit extends $pb.GeneratedMessage {
  factory TrajUnit({
    $core.String? filename,
    $core.int? trajDuration,
    $core.String? lastModifyTime,
    $core.String? coverImage,
  }) {
    final result = create();
    if (filename != null) result.filename = filename;
    if (trajDuration != null) result.trajDuration = trajDuration;
    if (lastModifyTime != null) result.lastModifyTime = lastModifyTime;
    if (coverImage != null) result.coverImage = coverImage;
    return result;
  }

  TrajUnit._();

  factory TrajUnit.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TrajUnit.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrajUnit',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'filename')
    ..aI(2, _omitFieldNames ? '' : 'trajDuration')
    ..aOS(3, _omitFieldNames ? '' : 'lastModifyTime')
    ..aOS(4, _omitFieldNames ? '' : 'coverImage')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajUnit clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajUnit copyWith(void Function(TrajUnit) updates) =>
      super.copyWith((message) => updates(message as TrajUnit)) as TrajUnit;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TrajUnit create() => TrajUnit._();
  @$core.override
  TrajUnit createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TrajUnit getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TrajUnit>(create);
  static TrajUnit? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get filename => $_getSZ(0);
  @$pb.TagNumber(1)
  set filename($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFilename() => $_has(0);
  @$pb.TagNumber(1)
  void clearFilename() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get trajDuration => $_getIZ(1);
  @$pb.TagNumber(2)
  set trajDuration($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTrajDuration() => $_has(1);
  @$pb.TagNumber(2)
  void clearTrajDuration() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get lastModifyTime => $_getSZ(2);
  @$pb.TagNumber(3)
  set lastModifyTime($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLastModifyTime() => $_has(2);
  @$pb.TagNumber(3)
  void clearLastModifyTime() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get coverImage => $_getSZ(3);
  @$pb.TagNumber(4)
  set coverImage($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCoverImage() => $_has(3);
  @$pb.TagNumber(4)
  void clearCoverImage() => $_clearField(4);
}

class TrajListResponse extends $pb.GeneratedMessage {
  factory TrajListResponse({
    Result? result,
    $core.Iterable<TrajUnit>? oemTraj,
    $core.Iterable<TrajUnit>? userTraj,
  }) {
    final result$ = create();
    if (result != null) result$.result = result;
    if (oemTraj != null) result$.oemTraj.addAll(oemTraj);
    if (userTraj != null) result$.userTraj.addAll(userTraj);
    return result$;
  }

  TrajListResponse._();

  factory TrajListResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TrajListResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrajListResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<Result>(1, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..pPM<TrajUnit>(2, _omitFieldNames ? '' : 'oemTraj',
        subBuilder: TrajUnit.create)
    ..pPM<TrajUnit>(3, _omitFieldNames ? '' : 'userTraj',
        subBuilder: TrajUnit.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajListResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajListResponse copyWith(void Function(TrajListResponse) updates) =>
      super.copyWith((message) => updates(message as TrajListResponse))
          as TrajListResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TrajListResponse create() => TrajListResponse._();
  @$core.override
  TrajListResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TrajListResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TrajListResponse>(create);
  static TrajListResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  Result ensureResult() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<TrajUnit> get oemTraj => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<TrajUnit> get userTraj => $_getList(2);
}

class TrajDeleteRequest extends $pb.GeneratedMessage {
  factory TrajDeleteRequest({
    $core.Iterable<$core.String>? trajFilename,
  }) {
    final result = create();
    if (trajFilename != null) result.trajFilename.addAll(trajFilename);
    return result;
  }

  TrajDeleteRequest._();

  factory TrajDeleteRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TrajDeleteRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrajDeleteRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'trajFilename')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajDeleteRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajDeleteRequest copyWith(void Function(TrajDeleteRequest) updates) =>
      super.copyWith((message) => updates(message as TrajDeleteRequest))
          as TrajDeleteRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TrajDeleteRequest create() => TrajDeleteRequest._();
  @$core.override
  TrajDeleteRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TrajDeleteRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TrajDeleteRequest>(create);
  static TrajDeleteRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get trajFilename => $_getList(0);
}

class TrajDetailRequest extends $pb.GeneratedMessage {
  factory TrajDetailRequest({
    $core.String? trajFilename,
  }) {
    final result = create();
    if (trajFilename != null) result.trajFilename = trajFilename;
    return result;
  }

  TrajDetailRequest._();

  factory TrajDetailRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TrajDetailRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrajDetailRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'trajFilename')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajDetailRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajDetailRequest copyWith(void Function(TrajDetailRequest) updates) =>
      super.copyWith((message) => updates(message as TrajDetailRequest))
          as TrajDetailRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TrajDetailRequest create() => TrajDetailRequest._();
  @$core.override
  TrajDetailRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TrajDetailRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TrajDetailRequest>(create);
  static TrajDetailRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get trajFilename => $_getSZ(0);
  @$pb.TagNumber(1)
  set trajFilename($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTrajFilename() => $_has(0);
  @$pb.TagNumber(1)
  void clearTrajFilename() => $_clearField(1);
}

class TrajDetailResponse extends $pb.GeneratedMessage {
  factory TrajDetailResponse({
    Result? result,
    $core.String? trajFilename,
    $core.double? speed,
    $core.int? smoothLevel,
    $core.int? trajDuration,
    $core.String? audioContent,
    $core.int? audioDuration,
    $core.String? audioId,
    $core.Iterable<TRAJ_DISPLAY_MODE>? displayMode,
  }) {
    final result$ = create();
    if (result != null) result$.result = result;
    if (trajFilename != null) result$.trajFilename = trajFilename;
    if (speed != null) result$.speed = speed;
    if (smoothLevel != null) result$.smoothLevel = smoothLevel;
    if (trajDuration != null) result$.trajDuration = trajDuration;
    if (audioContent != null) result$.audioContent = audioContent;
    if (audioDuration != null) result$.audioDuration = audioDuration;
    if (audioId != null) result$.audioId = audioId;
    if (displayMode != null) result$.displayMode.addAll(displayMode);
    return result$;
  }

  TrajDetailResponse._();

  factory TrajDetailResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TrajDetailResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrajDetailResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<Result>(1, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..aOS(2, _omitFieldNames ? '' : 'trajFilename')
    ..aD(3, _omitFieldNames ? '' : 'speed', fieldType: $pb.PbFieldType.OF)
    ..aI(4, _omitFieldNames ? '' : 'smoothLevel')
    ..aI(6, _omitFieldNames ? '' : 'trajDuration',
        fieldType: $pb.PbFieldType.OF3)
    ..aOS(7, _omitFieldNames ? '' : 'audioContent')
    ..aI(8, _omitFieldNames ? '' : 'audioDuration',
        fieldType: $pb.PbFieldType.OF3)
    ..aOS(9, _omitFieldNames ? '' : 'audioId')
    ..pc<TRAJ_DISPLAY_MODE>(
        10, _omitFieldNames ? '' : 'displayMode', $pb.PbFieldType.KE,
        valueOf: TRAJ_DISPLAY_MODE.valueOf,
        enumValues: TRAJ_DISPLAY_MODE.values,
        defaultEnumValue: TRAJ_DISPLAY_MODE.DISPLAY_MODE_UNKNOWN)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajDetailResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajDetailResponse copyWith(void Function(TrajDetailResponse) updates) =>
      super.copyWith((message) => updates(message as TrajDetailResponse))
          as TrajDetailResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TrajDetailResponse create() => TrajDetailResponse._();
  @$core.override
  TrajDetailResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TrajDetailResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TrajDetailResponse>(create);
  static TrajDetailResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  Result ensureResult() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get trajFilename => $_getSZ(1);
  @$pb.TagNumber(2)
  set trajFilename($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTrajFilename() => $_has(1);
  @$pb.TagNumber(2)
  void clearTrajFilename() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get speed => $_getN(2);
  @$pb.TagNumber(3)
  set speed($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSpeed() => $_has(2);
  @$pb.TagNumber(3)
  void clearSpeed() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get smoothLevel => $_getIZ(3);
  @$pb.TagNumber(4)
  set smoothLevel($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSmoothLevel() => $_has(3);
  @$pb.TagNumber(4)
  void clearSmoothLevel() => $_clearField(4);

  @$pb.TagNumber(6)
  $core.int get trajDuration => $_getIZ(4);
  @$pb.TagNumber(6)
  set trajDuration($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(6)
  $core.bool hasTrajDuration() => $_has(4);
  @$pb.TagNumber(6)
  void clearTrajDuration() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get audioContent => $_getSZ(5);
  @$pb.TagNumber(7)
  set audioContent($core.String value) => $_setString(5, value);
  @$pb.TagNumber(7)
  $core.bool hasAudioContent() => $_has(5);
  @$pb.TagNumber(7)
  void clearAudioContent() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get audioDuration => $_getIZ(6);
  @$pb.TagNumber(8)
  set audioDuration($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(8)
  $core.bool hasAudioDuration() => $_has(6);
  @$pb.TagNumber(8)
  void clearAudioDuration() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get audioId => $_getSZ(7);
  @$pb.TagNumber(9)
  set audioId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(9)
  $core.bool hasAudioId() => $_has(7);
  @$pb.TagNumber(9)
  void clearAudioId() => $_clearField(9);

  @$pb.TagNumber(10)
  $pb.PbList<TRAJ_DISPLAY_MODE> get displayMode => $_getList(8);
}

class TrajGenRequest extends $pb.GeneratedMessage {
  factory TrajGenRequest({
    $core.int? cmd,
    $core.Iterable<$core.bool>? dragParts,
  }) {
    final result = create();
    if (cmd != null) result.cmd = cmd;
    if (dragParts != null) result.dragParts.addAll(dragParts);
    return result;
  }

  TrajGenRequest._();

  factory TrajGenRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TrajGenRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrajGenRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'cmd')
    ..p<$core.bool>(3, _omitFieldNames ? '' : 'dragParts', $pb.PbFieldType.KB)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajGenRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajGenRequest copyWith(void Function(TrajGenRequest) updates) =>
      super.copyWith((message) => updates(message as TrajGenRequest))
          as TrajGenRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TrajGenRequest create() => TrajGenRequest._();
  @$core.override
  TrajGenRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TrajGenRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TrajGenRequest>(create);
  static TrajGenRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get cmd => $_getIZ(0);
  @$pb.TagNumber(1)
  set cmd($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCmd() => $_has(0);
  @$pb.TagNumber(1)
  void clearCmd() => $_clearField(1);

  @$pb.TagNumber(3)
  $pb.PbList<$core.bool> get dragParts => $_getList(1);
}

class TrajGenResponse extends $pb.GeneratedMessage {
  factory TrajGenResponse({
    $core.int? cmdAck,
    Result? result,
    $core.double? elapsedTime,
    $core.double? duration,
    $core.bool? finished,
  }) {
    final result$ = create();
    if (cmdAck != null) result$.cmdAck = cmdAck;
    if (result != null) result$.result = result;
    if (elapsedTime != null) result$.elapsedTime = elapsedTime;
    if (duration != null) result$.duration = duration;
    if (finished != null) result$.finished = finished;
    return result$;
  }

  TrajGenResponse._();

  factory TrajGenResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TrajGenResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrajGenResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'cmdAck')
    ..aOM<Result>(2, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..aD(3, _omitFieldNames ? '' : 'elapsedTime', fieldType: $pb.PbFieldType.OF)
    ..aD(4, _omitFieldNames ? '' : 'duration', fieldType: $pb.PbFieldType.OF)
    ..aOB(5, _omitFieldNames ? '' : 'finished')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajGenResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajGenResponse copyWith(void Function(TrajGenResponse) updates) =>
      super.copyWith((message) => updates(message as TrajGenResponse))
          as TrajGenResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TrajGenResponse create() => TrajGenResponse._();
  @$core.override
  TrajGenResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TrajGenResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TrajGenResponse>(create);
  static TrajGenResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get cmdAck => $_getIZ(0);
  @$pb.TagNumber(1)
  set cmdAck($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCmdAck() => $_has(0);
  @$pb.TagNumber(1)
  void clearCmdAck() => $_clearField(1);

  @$pb.TagNumber(2)
  Result get result => $_getN(1);
  @$pb.TagNumber(2)
  set result(Result value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasResult() => $_has(1);
  @$pb.TagNumber(2)
  void clearResult() => $_clearField(2);
  @$pb.TagNumber(2)
  Result ensureResult() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.double get elapsedTime => $_getN(2);
  @$pb.TagNumber(3)
  set elapsedTime($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasElapsedTime() => $_has(2);
  @$pb.TagNumber(3)
  void clearElapsedTime() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get duration => $_getN(3);
  @$pb.TagNumber(4)
  set duration($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDuration() => $_has(3);
  @$pb.TagNumber(4)
  void clearDuration() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get finished => $_getBF(4);
  @$pb.TagNumber(5)
  set finished($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasFinished() => $_has(4);
  @$pb.TagNumber(5)
  void clearFinished() => $_clearField(5);
}

class TrajGenCmdRequest extends $pb.GeneratedMessage {
  factory TrajGenCmdRequest({
    $core.int? cmd,
    $core.String? fileName,
  }) {
    final result = create();
    if (cmd != null) result.cmd = cmd;
    if (fileName != null) result.fileName = fileName;
    return result;
  }

  TrajGenCmdRequest._();

  factory TrajGenCmdRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TrajGenCmdRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrajGenCmdRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'cmd')
    ..aOS(2, _omitFieldNames ? '' : 'fileName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajGenCmdRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajGenCmdRequest copyWith(void Function(TrajGenCmdRequest) updates) =>
      super.copyWith((message) => updates(message as TrajGenCmdRequest))
          as TrajGenCmdRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TrajGenCmdRequest create() => TrajGenCmdRequest._();
  @$core.override
  TrajGenCmdRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TrajGenCmdRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TrajGenCmdRequest>(create);
  static TrajGenCmdRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get cmd => $_getIZ(0);
  @$pb.TagNumber(1)
  set cmd($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCmd() => $_has(0);
  @$pb.TagNumber(1)
  void clearCmd() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get fileName => $_getSZ(1);
  @$pb.TagNumber(2)
  set fileName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFileName() => $_has(1);
  @$pb.TagNumber(2)
  void clearFileName() => $_clearField(2);
}

class TrajGenCmdResponse extends $pb.GeneratedMessage {
  factory TrajGenCmdResponse({
    Result? result,
    $core.double? duration,
  }) {
    final result$ = create();
    if (result != null) result$.result = result;
    if (duration != null) result$.duration = duration;
    return result$;
  }

  TrajGenCmdResponse._();

  factory TrajGenCmdResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TrajGenCmdResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrajGenCmdResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<Result>(1, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..aD(2, _omitFieldNames ? '' : 'duration', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajGenCmdResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajGenCmdResponse copyWith(void Function(TrajGenCmdResponse) updates) =>
      super.copyWith((message) => updates(message as TrajGenCmdResponse))
          as TrajGenCmdResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TrajGenCmdResponse create() => TrajGenCmdResponse._();
  @$core.override
  TrajGenCmdResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TrajGenCmdResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TrajGenCmdResponse>(create);
  static TrajGenCmdResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  Result ensureResult() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.double get duration => $_getN(1);
  @$pb.TagNumber(2)
  set duration($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDuration() => $_has(1);
  @$pb.TagNumber(2)
  void clearDuration() => $_clearField(2);
}

/// app点击“保存设置”-调用轨迹优化-操作直接保存优化后轨迹
class TrajOptRequest extends $pb.GeneratedMessage {
  factory TrajOptRequest({
    $core.String? oldTrajFilename,
    $core.String? newTrajFilename,
    $core.int? mode,
    $core.double? speed,
    $core.int? smoothLevel,
    $core.int? trajDuration,
    $core.String? audioContent,
    $core.int? audioDuration,
    $core.String? audioId,
    $core.Iterable<TRAJ_DISPLAY_MODE>? displayMode,
    TrajOptRequest_SAVE_MODE? saveMode,
  }) {
    final result = create();
    if (oldTrajFilename != null) result.oldTrajFilename = oldTrajFilename;
    if (newTrajFilename != null) result.newTrajFilename = newTrajFilename;
    if (mode != null) result.mode = mode;
    if (speed != null) result.speed = speed;
    if (smoothLevel != null) result.smoothLevel = smoothLevel;
    if (trajDuration != null) result.trajDuration = trajDuration;
    if (audioContent != null) result.audioContent = audioContent;
    if (audioDuration != null) result.audioDuration = audioDuration;
    if (audioId != null) result.audioId = audioId;
    if (displayMode != null) result.displayMode.addAll(displayMode);
    if (saveMode != null) result.saveMode = saveMode;
    return result;
  }

  TrajOptRequest._();

  factory TrajOptRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TrajOptRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrajOptRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'oldTrajFilename')
    ..aOS(2, _omitFieldNames ? '' : 'newTrajFilename')
    ..aI(3, _omitFieldNames ? '' : 'mode')
    ..aD(4, _omitFieldNames ? '' : 'speed', fieldType: $pb.PbFieldType.OF)
    ..aI(5, _omitFieldNames ? '' : 'smoothLevel')
    ..aI(6, _omitFieldNames ? '' : 'trajDuration',
        fieldType: $pb.PbFieldType.OF3)
    ..aOS(7, _omitFieldNames ? '' : 'audioContent')
    ..aI(8, _omitFieldNames ? '' : 'audioDuration',
        fieldType: $pb.PbFieldType.OF3)
    ..aOS(9, _omitFieldNames ? '' : 'audioId')
    ..pc<TRAJ_DISPLAY_MODE>(
        10, _omitFieldNames ? '' : 'displayMode', $pb.PbFieldType.KE,
        valueOf: TRAJ_DISPLAY_MODE.valueOf,
        enumValues: TRAJ_DISPLAY_MODE.values,
        defaultEnumValue: TRAJ_DISPLAY_MODE.DISPLAY_MODE_UNKNOWN)
    ..aE<TrajOptRequest_SAVE_MODE>(11, _omitFieldNames ? '' : 'saveMode',
        enumValues: TrajOptRequest_SAVE_MODE.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajOptRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajOptRequest copyWith(void Function(TrajOptRequest) updates) =>
      super.copyWith((message) => updates(message as TrajOptRequest))
          as TrajOptRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TrajOptRequest create() => TrajOptRequest._();
  @$core.override
  TrajOptRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TrajOptRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TrajOptRequest>(create);
  static TrajOptRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get oldTrajFilename => $_getSZ(0);
  @$pb.TagNumber(1)
  set oldTrajFilename($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOldTrajFilename() => $_has(0);
  @$pb.TagNumber(1)
  void clearOldTrajFilename() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get newTrajFilename => $_getSZ(1);
  @$pb.TagNumber(2)
  set newTrajFilename($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNewTrajFilename() => $_has(1);
  @$pb.TagNumber(2)
  void clearNewTrajFilename() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get mode => $_getIZ(2);
  @$pb.TagNumber(3)
  set mode($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMode() => $_has(2);
  @$pb.TagNumber(3)
  void clearMode() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get speed => $_getN(3);
  @$pb.TagNumber(4)
  set speed($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSpeed() => $_has(3);
  @$pb.TagNumber(4)
  void clearSpeed() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get smoothLevel => $_getIZ(4);
  @$pb.TagNumber(5)
  set smoothLevel($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSmoothLevel() => $_has(4);
  @$pb.TagNumber(5)
  void clearSmoothLevel() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get trajDuration => $_getIZ(5);
  @$pb.TagNumber(6)
  set trajDuration($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTrajDuration() => $_has(5);
  @$pb.TagNumber(6)
  void clearTrajDuration() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get audioContent => $_getSZ(6);
  @$pb.TagNumber(7)
  set audioContent($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAudioContent() => $_has(6);
  @$pb.TagNumber(7)
  void clearAudioContent() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get audioDuration => $_getIZ(7);
  @$pb.TagNumber(8)
  set audioDuration($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAudioDuration() => $_has(7);
  @$pb.TagNumber(8)
  void clearAudioDuration() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get audioId => $_getSZ(8);
  @$pb.TagNumber(9)
  set audioId($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasAudioId() => $_has(8);
  @$pb.TagNumber(9)
  void clearAudioId() => $_clearField(9);

  @$pb.TagNumber(10)
  $pb.PbList<TRAJ_DISPLAY_MODE> get displayMode => $_getList(9);

  @$pb.TagNumber(11)
  TrajOptRequest_SAVE_MODE get saveMode => $_getN(10);
  @$pb.TagNumber(11)
  set saveMode(TrajOptRequest_SAVE_MODE value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasSaveMode() => $_has(10);
  @$pb.TagNumber(11)
  void clearSaveMode() => $_clearField(11);
}

/// app点击“机身特技展示”-播放轨迹
class TrajPlayRequest extends $pb.GeneratedMessage {
  factory TrajPlayRequest({
    $core.int? cmd,
    $core.String? fileName,
    $core.double? speed,
    $core.int? smoothLevel,
    $core.String? audioContent,
    $core.String? audioId,
  }) {
    final result = create();
    if (cmd != null) result.cmd = cmd;
    if (fileName != null) result.fileName = fileName;
    if (speed != null) result.speed = speed;
    if (smoothLevel != null) result.smoothLevel = smoothLevel;
    if (audioContent != null) result.audioContent = audioContent;
    if (audioId != null) result.audioId = audioId;
    return result;
  }

  TrajPlayRequest._();

  factory TrajPlayRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TrajPlayRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrajPlayRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'cmd')
    ..aOS(2, _omitFieldNames ? '' : 'fileName')
    ..aD(3, _omitFieldNames ? '' : 'speed', fieldType: $pb.PbFieldType.OF)
    ..aI(4, _omitFieldNames ? '' : 'smoothLevel')
    ..aOS(5, _omitFieldNames ? '' : 'audioContent')
    ..aOS(6, _omitFieldNames ? '' : 'audioId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajPlayRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajPlayRequest copyWith(void Function(TrajPlayRequest) updates) =>
      super.copyWith((message) => updates(message as TrajPlayRequest))
          as TrajPlayRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TrajPlayRequest create() => TrajPlayRequest._();
  @$core.override
  TrajPlayRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TrajPlayRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TrajPlayRequest>(create);
  static TrajPlayRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get cmd => $_getIZ(0);
  @$pb.TagNumber(1)
  set cmd($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCmd() => $_has(0);
  @$pb.TagNumber(1)
  void clearCmd() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get fileName => $_getSZ(1);
  @$pb.TagNumber(2)
  set fileName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFileName() => $_has(1);
  @$pb.TagNumber(2)
  void clearFileName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get speed => $_getN(2);
  @$pb.TagNumber(3)
  set speed($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSpeed() => $_has(2);
  @$pb.TagNumber(3)
  void clearSpeed() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get smoothLevel => $_getIZ(3);
  @$pb.TagNumber(4)
  set smoothLevel($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSmoothLevel() => $_has(3);
  @$pb.TagNumber(4)
  void clearSmoothLevel() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get audioContent => $_getSZ(4);
  @$pb.TagNumber(5)
  set audioContent($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAudioContent() => $_has(4);
  @$pb.TagNumber(5)
  void clearAudioContent() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get audioId => $_getSZ(5);
  @$pb.TagNumber(6)
  set audioId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAudioId() => $_has(5);
  @$pb.TagNumber(6)
  void clearAudioId() => $_clearField(6);
}

class TrajPlayResponse extends $pb.GeneratedMessage {
  factory TrajPlayResponse({
    $core.int? cmdAck,
    Result? result,
    $core.double? progress,
    $core.bool? finished,
  }) {
    final result$ = create();
    if (cmdAck != null) result$.cmdAck = cmdAck;
    if (result != null) result$.result = result;
    if (progress != null) result$.progress = progress;
    if (finished != null) result$.finished = finished;
    return result$;
  }

  TrajPlayResponse._();

  factory TrajPlayResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TrajPlayResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrajPlayResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'cmdAck')
    ..aOM<Result>(2, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..aD(3, _omitFieldNames ? '' : 'progress', fieldType: $pb.PbFieldType.OF)
    ..aOB(4, _omitFieldNames ? '' : 'finished')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajPlayResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajPlayResponse copyWith(void Function(TrajPlayResponse) updates) =>
      super.copyWith((message) => updates(message as TrajPlayResponse))
          as TrajPlayResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TrajPlayResponse create() => TrajPlayResponse._();
  @$core.override
  TrajPlayResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TrajPlayResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TrajPlayResponse>(create);
  static TrajPlayResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get cmdAck => $_getIZ(0);
  @$pb.TagNumber(1)
  set cmdAck($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCmdAck() => $_has(0);
  @$pb.TagNumber(1)
  void clearCmdAck() => $_clearField(1);

  @$pb.TagNumber(2)
  Result get result => $_getN(1);
  @$pb.TagNumber(2)
  set result(Result value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasResult() => $_has(1);
  @$pb.TagNumber(2)
  void clearResult() => $_clearField(2);
  @$pb.TagNumber(2)
  Result ensureResult() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.double get progress => $_getN(2);
  @$pb.TagNumber(3)
  set progress($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasProgress() => $_has(2);
  @$pb.TagNumber(3)
  void clearProgress() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get finished => $_getBF(3);
  @$pb.TagNumber(4)
  set finished($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasFinished() => $_has(3);
  @$pb.TagNumber(4)
  void clearFinished() => $_clearField(4);
}

class TrajPlayCmdRequest extends $pb.GeneratedMessage {
  factory TrajPlayCmdRequest({
    $core.int? cmd,
    $core.String? audioContent,
    $core.String? audioId,
  }) {
    final result = create();
    if (cmd != null) result.cmd = cmd;
    if (audioContent != null) result.audioContent = audioContent;
    if (audioId != null) result.audioId = audioId;
    return result;
  }

  TrajPlayCmdRequest._();

  factory TrajPlayCmdRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TrajPlayCmdRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrajPlayCmdRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'cmd')
    ..aOS(2, _omitFieldNames ? '' : 'audioContent')
    ..aOS(3, _omitFieldNames ? '' : 'audioId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajPlayCmdRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrajPlayCmdRequest copyWith(void Function(TrajPlayCmdRequest) updates) =>
      super.copyWith((message) => updates(message as TrajPlayCmdRequest))
          as TrajPlayCmdRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TrajPlayCmdRequest create() => TrajPlayCmdRequest._();
  @$core.override
  TrajPlayCmdRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TrajPlayCmdRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TrajPlayCmdRequest>(create);
  static TrajPlayCmdRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get cmd => $_getIZ(0);
  @$pb.TagNumber(1)
  set cmd($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCmd() => $_has(0);
  @$pb.TagNumber(1)
  void clearCmd() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get audioContent => $_getSZ(1);
  @$pb.TagNumber(2)
  set audioContent($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAudioContent() => $_has(1);
  @$pb.TagNumber(2)
  void clearAudioContent() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get audioId => $_getSZ(2);
  @$pb.TagNumber(3)
  set audioId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAudioId() => $_has(2);
  @$pb.TagNumber(3)
  void clearAudioId() => $_clearField(3);
}

class MovementRequest extends $pb.GeneratedMessage {
  factory MovementRequest({
    $core.int? movementId,
  }) {
    final result = create();
    if (movementId != null) result.movementId = movementId;
    return result;
  }

  MovementRequest._();

  factory MovementRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MovementRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MovementRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'movementId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MovementRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MovementRequest copyWith(void Function(MovementRequest) updates) =>
      super.copyWith((message) => updates(message as MovementRequest))
          as MovementRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MovementRequest create() => MovementRequest._();
  @$core.override
  MovementRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static MovementRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MovementRequest>(create);
  static MovementRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get movementId => $_getIZ(0);
  @$pb.TagNumber(1)
  set movementId($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMovementId() => $_has(0);
  @$pb.TagNumber(1)
  void clearMovementId() => $_clearField(1);
}

class MovementResponse extends $pb.GeneratedMessage {
  factory MovementResponse({
    Result? result,
    $core.int? movementId,
    $core.bool? finished,
  }) {
    final result$ = create();
    if (result != null) result$.result = result;
    if (movementId != null) result$.movementId = movementId;
    if (finished != null) result$.finished = finished;
    return result$;
  }

  MovementResponse._();

  factory MovementResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MovementResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MovementResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<Result>(1, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..aI(2, _omitFieldNames ? '' : 'movementId')
    ..aOB(3, _omitFieldNames ? '' : 'finished')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MovementResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MovementResponse copyWith(void Function(MovementResponse) updates) =>
      super.copyWith((message) => updates(message as MovementResponse))
          as MovementResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MovementResponse create() => MovementResponse._();
  @$core.override
  MovementResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static MovementResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MovementResponse>(create);
  static MovementResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  Result ensureResult() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.int get movementId => $_getIZ(1);
  @$pb.TagNumber(2)
  set movementId($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMovementId() => $_has(1);
  @$pb.TagNumber(2)
  void clearMovementId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get finished => $_getBF(2);
  @$pb.TagNumber(3)
  set finished($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFinished() => $_has(2);
  @$pb.TagNumber(3)
  void clearFinished() => $_clearField(3);
}

class MovementMusicResponse extends $pb.GeneratedMessage {
  factory MovementMusicResponse({
    Result? result,
    $core.bool? enableMusic,
  }) {
    final result$ = create();
    if (result != null) result$.result = result;
    if (enableMusic != null) result$.enableMusic = enableMusic;
    return result$;
  }

  MovementMusicResponse._();

  factory MovementMusicResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MovementMusicResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MovementMusicResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOM<Result>(1, _omitFieldNames ? '' : 'result', subBuilder: Result.create)
    ..aOB(2, _omitFieldNames ? '' : 'enableMusic')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MovementMusicResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MovementMusicResponse copyWith(
          void Function(MovementMusicResponse) updates) =>
      super.copyWith((message) => updates(message as MovementMusicResponse))
          as MovementMusicResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MovementMusicResponse create() => MovementMusicResponse._();
  @$core.override
  MovementMusicResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static MovementMusicResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MovementMusicResponse>(create);
  static MovementMusicResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Result get result => $_getN(0);
  @$pb.TagNumber(1)
  set result(Result value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);
  @$pb.TagNumber(1)
  Result ensureResult() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.bool get enableMusic => $_getBF(1);
  @$pb.TagNumber(2)
  set enableMusic($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEnableMusic() => $_has(1);
  @$pb.TagNumber(2)
  void clearEnableMusic() => $_clearField(2);
}

class MovementMusicRequest extends $pb.GeneratedMessage {
  factory MovementMusicRequest({
    $core.bool? enableMusic,
  }) {
    final result = create();
    if (enableMusic != null) result.enableMusic = enableMusic;
    return result;
  }

  MovementMusicRequest._();

  factory MovementMusicRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MovementMusicRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MovementMusicRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'eame_zs_app'),
      createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'enableMusic')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MovementMusicRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MovementMusicRequest copyWith(void Function(MovementMusicRequest) updates) =>
      super.copyWith((message) => updates(message as MovementMusicRequest))
          as MovementMusicRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MovementMusicRequest create() => MovementMusicRequest._();
  @$core.override
  MovementMusicRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static MovementMusicRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MovementMusicRequest>(create);
  static MovementMusicRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get enableMusic => $_getBF(0);
  @$pb.TagNumber(1)
  set enableMusic($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEnableMusic() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnableMusic() => $_clearField(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');

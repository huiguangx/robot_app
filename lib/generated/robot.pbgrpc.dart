// This is a generated file - do not edit.
//
// Generated from robot.proto.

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
import 'package:protobuf/well_known_types/google/protobuf/empty.pb.dart' as $1;

import 'robot.pb.dart' as $0;

export 'robot.pb.dart';

/// Robot control and configuration service
@$pb.GrpcServiceName('robot.RobotService')
class RobotServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  RobotServiceClient(super.channel, {super.options, super.interceptors});

  /// Send Wi-Fi credentials to robot
  $grpc.ResponseFuture<$0.WifiConfigResponse> configureWifi(
    $0.WifiConfigRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$configureWifi, request, options: options);
  }

  /// Send a movement/action command
  $grpc.ResponseFuture<$0.CommandResponse> sendCommand(
    $0.CommandRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$sendCommand, request, options: options);
  }

  /// Stream robot status updates (battery, joints, connectivity)
  $grpc.ResponseStream<$0.RobotStatus> watchStatus(
    $1.Empty request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$watchStatus, $async.Stream.fromIterable([request]),
        options: options);
  }

  /// Get robot info (model, firmware version, etc.)
  $grpc.ResponseFuture<$0.RobotInfo> getRobotInfo(
    $1.Empty request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getRobotInfo, request, options: options);
  }

  // method descriptors

  static final _$configureWifi =
      $grpc.ClientMethod<$0.WifiConfigRequest, $0.WifiConfigResponse>(
          '/robot.RobotService/ConfigureWifi',
          ($0.WifiConfigRequest value) => value.writeToBuffer(),
          $0.WifiConfigResponse.fromBuffer);
  static final _$sendCommand =
      $grpc.ClientMethod<$0.CommandRequest, $0.CommandResponse>(
          '/robot.RobotService/SendCommand',
          ($0.CommandRequest value) => value.writeToBuffer(),
          $0.CommandResponse.fromBuffer);
  static final _$watchStatus = $grpc.ClientMethod<$1.Empty, $0.RobotStatus>(
      '/robot.RobotService/WatchStatus',
      ($1.Empty value) => value.writeToBuffer(),
      $0.RobotStatus.fromBuffer);
  static final _$getRobotInfo = $grpc.ClientMethod<$1.Empty, $0.RobotInfo>(
      '/robot.RobotService/GetRobotInfo',
      ($1.Empty value) => value.writeToBuffer(),
      $0.RobotInfo.fromBuffer);
}

@$pb.GrpcServiceName('robot.RobotService')
abstract class RobotServiceBase extends $grpc.Service {
  $core.String get $name => 'robot.RobotService';

  RobotServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.WifiConfigRequest, $0.WifiConfigResponse>(
        'ConfigureWifi',
        configureWifi_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.WifiConfigRequest.fromBuffer(value),
        ($0.WifiConfigResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CommandRequest, $0.CommandResponse>(
        'SendCommand',
        sendCommand_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.CommandRequest.fromBuffer(value),
        ($0.CommandResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.Empty, $0.RobotStatus>(
        'WatchStatus',
        watchStatus_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $1.Empty.fromBuffer(value),
        ($0.RobotStatus value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.Empty, $0.RobotInfo>(
        'GetRobotInfo',
        getRobotInfo_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.Empty.fromBuffer(value),
        ($0.RobotInfo value) => value.writeToBuffer()));
  }

  $async.Future<$0.WifiConfigResponse> configureWifi_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.WifiConfigRequest> $request) async {
    return configureWifi($call, await $request);
  }

  $async.Future<$0.WifiConfigResponse> configureWifi(
      $grpc.ServiceCall call, $0.WifiConfigRequest request);

  $async.Future<$0.CommandResponse> sendCommand_Pre($grpc.ServiceCall $call,
      $async.Future<$0.CommandRequest> $request) async {
    return sendCommand($call, await $request);
  }

  $async.Future<$0.CommandResponse> sendCommand(
      $grpc.ServiceCall call, $0.CommandRequest request);

  $async.Stream<$0.RobotStatus> watchStatus_Pre(
      $grpc.ServiceCall $call, $async.Future<$1.Empty> $request) async* {
    yield* watchStatus($call, await $request);
  }

  $async.Stream<$0.RobotStatus> watchStatus(
      $grpc.ServiceCall call, $1.Empty request);

  $async.Future<$0.RobotInfo> getRobotInfo_Pre(
      $grpc.ServiceCall $call, $async.Future<$1.Empty> $request) async {
    return getRobotInfo($call, await $request);
  }

  $async.Future<$0.RobotInfo> getRobotInfo(
      $grpc.ServiceCall call, $1.Empty request);
}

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

  /// Liveness ping — the purest connectivity check.
  $grpc.ResponseFuture<$0.Result> heartbeat(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$heartbeat, request, options: options);
  }

  /// Device serial number.
  $grpc.ResponseFuture<$0.DeviceSN> getDeviceSN(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getDeviceSN, request, options: options);
  }

  /// Firmware/protocol version number.
  $grpc.ResponseFuture<$0.VersionNum> getVersionNum(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getVersionNum, request, options: options);
  }

  /// Whether common configs need updating (returns a version string).
  $grpc.ResponseFuture<$0.CheckConfigsUpdateResponse> checkCommonConfigsUpdate(
    $0.EmptyRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$checkCommonConfigsUpdate, request,
        options: options);
  }

  // method descriptors

  static final _$heartbeat = $grpc.ClientMethod<$0.EmptyRequest, $0.Result>(
      '/eame_zs_app.EameApp/heartbeat',
      ($0.EmptyRequest value) => value.writeToBuffer(),
      $0.Result.fromBuffer);
  static final _$getDeviceSN = $grpc.ClientMethod<$0.EmptyRequest, $0.DeviceSN>(
      '/eame_zs_app.EameApp/getDeviceSN',
      ($0.EmptyRequest value) => value.writeToBuffer(),
      $0.DeviceSN.fromBuffer);
  static final _$getVersionNum =
      $grpc.ClientMethod<$0.EmptyRequest, $0.VersionNum>(
          '/eame_zs_app.EameApp/getVersionNum',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.VersionNum.fromBuffer);
  static final _$checkCommonConfigsUpdate =
      $grpc.ClientMethod<$0.EmptyRequest, $0.CheckConfigsUpdateResponse>(
          '/eame_zs_app.EameApp/checkCommonConfigsUpdate',
          ($0.EmptyRequest value) => value.writeToBuffer(),
          $0.CheckConfigsUpdateResponse.fromBuffer);
}

@$pb.GrpcServiceName('eame_zs_app.EameApp')
abstract class EameAppServiceBase extends $grpc.Service {
  $core.String get $name => 'eame_zs_app.EameApp';

  EameAppServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.Result>(
        'heartbeat',
        heartbeat_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.Result value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.DeviceSN>(
        'getDeviceSN',
        getDeviceSN_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.DeviceSN value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.EmptyRequest, $0.VersionNum>(
        'getVersionNum',
        getVersionNum_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
        ($0.VersionNum value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.EmptyRequest, $0.CheckConfigsUpdateResponse>(
            'checkCommonConfigsUpdate',
            checkCommonConfigsUpdate_Pre,
            false,
            false,
            ($core.List<$core.int> value) => $0.EmptyRequest.fromBuffer(value),
            ($0.CheckConfigsUpdateResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.Result> heartbeat_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return heartbeat($call, await $request);
  }

  $async.Future<$0.Result> heartbeat(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.DeviceSN> getDeviceSN_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getDeviceSN($call, await $request);
  }

  $async.Future<$0.DeviceSN> getDeviceSN(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.VersionNum> getVersionNum_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return getVersionNum($call, await $request);
  }

  $async.Future<$0.VersionNum> getVersionNum(
      $grpc.ServiceCall call, $0.EmptyRequest request);

  $async.Future<$0.CheckConfigsUpdateResponse> checkCommonConfigsUpdate_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.EmptyRequest> $request) async {
    return checkCommonConfigsUpdate($call, await $request);
  }

  $async.Future<$0.CheckConfigsUpdateResponse> checkCommonConfigsUpdate(
      $grpc.ServiceCall call, $0.EmptyRequest request);
}

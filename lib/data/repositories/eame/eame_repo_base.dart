import 'package:protobuf/protobuf.dart' show GeneratedMessage;

import '../../../generated/eame_app.pbgrpc.dart';
import '../../services/grpc_service.dart';
import '../../services/rpc_result.dart';

/// Shared base for the per-domain [EameApp] repositories.
///
/// Holds the gRPC service + the `sender_ip` that every request carries, and
/// centralises the three things every domain repo needs:
///   * [client]   — the generated [EameAppClient].
///   * [safeCall]  (via [RpcErrorHandler]) — unary RPC → [RpcResult].
///   * [unwrap]    — collapse a response that embeds a business [Result] into
///                   an [RpcFailure] when `Result.code != 0`, so VMs only check
///                   one layer instead of (transport OK) + (business code).
///
/// Streaming RPCs are intentionally NOT wrapped: domain repos return the raw
/// `Stream<T>` from [client] and let the consumer manage the subscription.
abstract class EameRepoBase with RpcErrorHandler {
  final GrpcService grpc;
  final String senderIp;

  const EameRepoBase(this.grpc, {this.senderIp = ''});

  EameAppClient get client => grpc.eameAppClient;

  /// An [EmptyRequest] carrying [senderIp] — the input of every "get*" RPC.
  EmptyRequest get empty => EmptyRequest(senderIp: senderIp);

  /// Like [safeCall], but also treats an embedded [Result] with a non-zero
  /// `code` as a failure. [extract] pulls the [Result] out of the response.
  ///
  /// Use for responses such as [OneMapInfoResponse], [VolumeResponse],
  /// [GetGaitVelRatioCfgArray] … where gRPC OK does not imply business success.
  Future<RpcResult<T>> unwrap<T extends GeneratedMessage>(
    Future<T> Function() call,
    Result Function(T) extract,
  ) async {
    final result = await safeCall(call);
    return switch (result) {
      RpcSuccess(:final data) => _checkCode(data, extract(data)),
      RpcFailure() => result,
    };
  }

  RpcResult<T> _checkCode<T extends GeneratedMessage>(T data, Result r) {
    if (r.code == 0) return RpcSuccess(data);
    return RpcFailure(
      r.message.isEmpty ? 'business error (code ${r.code})' : r.message,
      code: r.code,
    );
  }
}

import '../../generated/eame_app.pb.dart';
import '../services/grpc_service.dart';
import '../services/rpc_result.dart';

/// Thin wrapper over the gateway's [EameApp] service, exposing only the 4
/// simplest unary RPCs used to verify connectivity against the live backend.
///
/// All four take an [EmptyRequest]; [senderIp] is forwarded as the request's
/// `sender_ip` field (some backend paths gate on it — empty is fine for a ping).
class EameAppRepository with RpcErrorHandler {
  final GrpcService _grpc;
  final String senderIp;

  EameAppRepository(this._grpc, {this.senderIp = ''});

  EmptyRequest get _req => EmptyRequest(senderIp: senderIp);

  Future<RpcResult<Result>> heartbeat() {
    return safeCall(() => _grpc.eameAppClient.heartbeat(_req));
  }

  Future<RpcResult<DeviceSN>> getDeviceSN() {
    return safeCall(() => _grpc.eameAppClient.getDeviceSN(_req));
  }

  Future<RpcResult<VersionNum>> getVersionNum() {
    return safeCall(() => _grpc.eameAppClient.getVersionNum(_req));
  }

  Future<RpcResult<CheckConfigsUpdateResponse>> checkCommonConfigsUpdate() {
    return safeCall(() => _grpc.eameAppClient.checkCommonConfigsUpdate(_req));
  }
}

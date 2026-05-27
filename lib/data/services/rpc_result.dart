import 'package:grpc/grpc.dart';
import 'package:protobuf/protobuf.dart' show GeneratedMessage;

sealed class RpcResult<T> {
  const RpcResult();
}

class RpcSuccess<T> extends RpcResult<T> {
  final T data;
  const RpcSuccess(this.data);
}

class RpcFailure<T> extends RpcResult<T> {
  final String message;
  final int? code;
  const RpcFailure(this.message, {this.code});
}

mixin RpcErrorHandler {
  Future<RpcResult<T>> safeCall<T extends GeneratedMessage>(
    Future<T> Function() call,
  ) async {
    try {
      final result = await call();
      return RpcSuccess(result);
    } on GrpcError catch (e) {
      return RpcFailure(e.message ?? 'Unknown gRPC error', code: e.code);
    } catch (e) {
      return RpcFailure(e.toString());
    }
  }
}

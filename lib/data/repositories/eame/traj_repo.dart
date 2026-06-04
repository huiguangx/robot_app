import '../../../generated/eame_app.pbgrpc.dart';
import '../../services/rpc_result.dart';
import 'eame_repo_base.dart';

/// Drag-teach trajectory recording, optimization and playback. This is where
/// the bidirectional streams live ([trajGen], [trajPlay]): the caller supplies
/// a request stream and consumes the response stream, driving control via the
/// paired *Cmd RPCs.
class TrajRepo extends EameRepoBase {
  const TrajRepo(super.grpc, {super.senderIp});

  Future<RpcResult<TrajListResponse>> getTrajList() =>
      unwrap(() => client.getTrajList(empty), (r) => r.result);

  Future<RpcResult<Result>> deleteTraj(List<String> filenames) => safeCall(
      () => client.deleteTraj(TrajDeleteRequest(trajFilename: filenames)));

  Future<RpcResult<TrajDetailResponse>> getTrajDetail(String filename) =>
      unwrap(
        () =>
            client.getTrajDetail(TrajDetailRequest(trajFilename: filename)),
        (r) => r.result,
      );

  // --- recording (bidi) ---
  /// Bidi-stream: drive recording with a [TrajGenRequest] stream, observe
  /// [TrajGenResponse] (elapsed/duration/finished). On-demand.
  Stream<TrajGenResponse> trajGen(Stream<TrajGenRequest> commands) =>
      client.trajGen(commands);

  /// Control commands for an in-flight recording (init-check / stop / save).
  Future<RpcResult<TrajGenCmdResponse>> trajGenCmd({
    required TrajGenCmdRequest_CMD cmd,
    String fileName = '',
  }) =>
      unwrap(
        () => client.trajGenCmd(
            TrajGenCmdRequest(cmd: cmd.value, fileName: fileName)),
        (r) => r.result,
      );

  // --- optimization ---
  Future<RpcResult<Result>> trajOpt(TrajOptRequest request) =>
      safeCall(() => client.trajOpt(request));

  // --- playback (bidi) ---
  /// Bidi-stream: drive playback with a [TrajPlayRequest] stream, observe
  /// [TrajPlayResponse] (progress/finished). On-demand.
  Stream<TrajPlayResponse> trajPlay(Stream<TrajPlayRequest> commands) =>
      client.trajPlay(commands);

  /// Control commands for in-flight playback (pause / resume / reset).
  Future<RpcResult<Result>> trajPlayCmd({
    required TrajPlayCmdRequest_CMD cmd,
    String audioContent = '',
    String audioId = '',
  }) =>
      safeCall(() => client.trajPlayCmd(TrajPlayCmdRequest(
            cmd: cmd.value,
            audioContent: audioContent,
            audioId: audioId,
          )));
}

import '../../../generated/eame_app.pbgrpc.dart';
import '../../services/rpc_result.dart';
import 'eame_repo_base.dart';

/// Guide (导览) mode: task editing, action/expression catalogs, task execution
/// & state stream, plus the deprecated guide-specific TTS calls (kept for
/// backend parity).
class GuideRepo extends EameRepoBase {
  const GuideRepo(super.grpc, {super.senderIp});

  Future<RpcResult<UpdateGuideTaskResponse>> updateGuideTask({
    required String mapName,
    required List<GuideTask> tasks,
  }) =>
      unwrap(
        () => client.updateGuideTask(
            UpdateGuideTask(mapName: mapName, tasks: tasks)),
        (r) => r.result,
      );

  Future<RpcResult<GuideActionsResponse>> getGuideActions() =>
      unwrap(() => client.getGuideActions(empty), (r) => r.result);

  Future<RpcResult<GuideExpressionsResponse>> getGuideExpressions() =>
      unwrap(() => client.getGuideExpressions(empty), (r) => r.result);

  Future<RpcResult<Result>> executeGuideTaskCmd({
    required GuideTaskCmd_CMD cmd,
    String routeName = '',
    int startPointIndex = 0,
  }) =>
      safeCall(() => client.executeGuideTaskCmd(GuideTaskCmd(
            senderIp: senderIp,
            cmd: cmd,
            routeName: routeName,
            startPointIndex: startPointIndex,
          )));

  /// Server-stream: guide task running state. On-demand.
  Stream<GuideTaskState> subGuideTaskState() =>
      client.subGuideTaskState(empty);

  // --- deprecated guide-specific TTS (backend parity) ---
  @Deprecated('Use MediaRepo.updateTts')
  Future<RpcResult<Result>> updateTtsForGuide({
    required String id,
    required String content,
  }) =>
      safeCall(
          () => client.updateTtsForGuide(UpdateTts(id: id, content: content)));

  /// Server-stream: deprecated guide TTS control feedback. On-demand.
  @Deprecated('Use MediaRepo.ctrlTts')
  Stream<CtrlTtsResponse> ctrlTtsForGuide({
    required String id,
    required TtsActionEntity_Action action,
  }) =>
      client.ctrlTtsForGuide(TtsActionEntity(id: id, action: action));

  @Deprecated('Use MediaRepo.getTtsDuration')
  Future<RpcResult<TtsDurationResponse>> getTtsDurationForGuide({
    required String id,
    required String content,
  }) =>
      unwrap(
        () =>
            client.getTtsDurationForGuide(UpdateTts(id: id, content: content)),
        (r) => r.result,
      );
}

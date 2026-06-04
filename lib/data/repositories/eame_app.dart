import '../services/grpc_service.dart';
import 'eame/face_vip_repo.dart';
import 'eame/guide_repo.dart';
import 'eame/map_repo.dart';
import 'eame/media_repo.dart';
import 'eame/motion_repo.dart';
import 'eame/system_repo.dart';
import 'eame/traj_repo.dart';

/// Facade over the gateway's [EameApp] gRPC service.
///
/// Aggregates the per-domain repositories so dependency injection registers a
/// single object and call sites read fluently, e.g.:
///
/// ```dart
/// context.read<EameApp>().map.getAllMapInfo();
/// context.read<EameApp>().motion.setMode(mode);
/// ```
///
/// Every repo shares the same [GrpcService] (one channel) and the same
/// `sender_ip`. For long-lived shared streams (robot state), use
/// `RobotStateStore` rather than subscribing here directly.
class EameApp {
  final SystemRepo system;
  final MotionRepo motion;
  final MapRepo map;
  final GuideRepo guide;
  final FaceVipRepo faceVip;
  final MediaRepo media;
  final TrajRepo traj;

  EameApp(GrpcService grpc, {String senderIp = ''})
      : system = SystemRepo(grpc, senderIp: senderIp),
        motion = MotionRepo(grpc, senderIp: senderIp),
        map = MapRepo(grpc, senderIp: senderIp),
        guide = GuideRepo(grpc, senderIp: senderIp),
        faceVip = FaceVipRepo(grpc, senderIp: senderIp),
        media = MediaRepo(grpc, senderIp: senderIp),
        traj = TrajRepo(grpc, senderIp: senderIp);
}

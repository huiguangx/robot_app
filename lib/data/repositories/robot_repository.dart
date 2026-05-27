import 'package:protobuf/well_known_types/google/protobuf/empty.pb.dart'
    as $empty;

import '../../generated/robot.pb.dart';
import '../../generated/robot.pbgrpc.dart';
import '../services/grpc_service.dart';
import '../services/rpc_result.dart';

class RobotRepository with RpcErrorHandler {
  final GrpcService _grpc;

  RobotRepository(this._grpc);

  Future<RpcResult<WifiConfigResponse>> configureWifi({
    required String ssid,
    required String password,
  }) {
    return safeCall(
      () => _grpc.robotClient.configureWifi(
        WifiConfigRequest(ssid: ssid, password: password),
      ),
    );
  }

  Future<RpcResult<CommandResponse>> sendCommand({
    required CommandType type,
    List<double> parameters = const [],
  }) {
    return safeCall(
      () => _grpc.robotClient.sendCommand(
        CommandRequest(type: type, parameters: parameters),
      ),
    );
  }

  Future<RpcResult<RobotInfo>> getRobotInfo() {
    return safeCall(
      () => _grpc.robotClient.getRobotInfo($empty.Empty()),
    );
  }

  Stream<RobotStatus> watchStatus() {
    return _grpc.robotClient.watchStatus($empty.Empty());
  }
}

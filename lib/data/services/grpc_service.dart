import 'package:grpc/grpc.dart';

import '../../generated/robot.pbgrpc.dart';

class GrpcService {
  ClientChannel? _channel;
  RobotServiceClient? _robotClient;

  final String host;
  final int port;

  GrpcService({required this.host, this.port = 50051});

  ClientChannel get channel {
    _channel ??= ClientChannel(
      host,
      port: port,
      options: const ChannelOptions(
        credentials: ChannelCredentials.insecure(),
      ),
    );
    return _channel!;
  }

  RobotServiceClient get robotClient {
    _robotClient ??= RobotServiceClient(channel);
    return _robotClient!;
  }

  Future<void> dispose() async {
    await _channel?.shutdown();
    _channel = null;
    _robotClient = null;
  }
}

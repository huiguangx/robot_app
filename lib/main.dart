import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'data/repositories/eame_app_repository.dart';
import 'data/repositories/robot_repository.dart';
import 'data/services/grpc_service.dart';
import 'features/blocks/ui/blocks_view_model.dart';
import 'shared/locale/locale_controller.dart';

void main() {
  // Host/port are overridable at build time so the same code connects to
  // localhost (desktop/emulator) or a LAN IP (USB/WiFi real device):
  //   flutter run -d <device> --dart-define=ROBOT_HOST=10.204.65.181
  const host = String.fromEnvironment('ROBOT_HOST', defaultValue: 'localhost');
  const port = int.fromEnvironment('ROBOT_PORT', defaultValue: 50051);

  final grpcService = GrpcService(host: host, port: port);
  final robotRepository = RobotRepository(grpcService);
  final eameAppRepository = EameAppRepository(grpcService);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocaleController()),
        ChangeNotifierProvider(create: (_) => BlocksViewModel()),
        Provider.value(value: grpcService),
        Provider.value(value: robotRepository),
        Provider.value(value: eameAppRepository),
      ],
      child: const MyApp(),
    ),
  );
}

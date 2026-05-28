import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'data/repositories/robot_repository.dart';
import 'data/services/grpc_service.dart';
import 'features/blocks/ui/blocks_view_model.dart';
import 'shared/locale/locale_controller.dart';

void main() {
  final grpcService = GrpcService(host: 'localhost', port: 50051);
  final robotRepository = RobotRepository(grpcService);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocaleController()),
        ChangeNotifierProvider(create: (_) => BlocksViewModel()),
        Provider.value(value: grpcService),
        Provider.value(value: robotRepository),
      ],
      child: const MyApp(),
    ),
  );
}

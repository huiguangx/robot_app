import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'data/repositories/eame_app.dart';
import 'data/repositories/robot_repository.dart';
import 'data/services/endpoint_resolver.dart';
import 'data/services/grpc_service.dart';
import 'data/stores/robot_state_store.dart';
import 'features/blocks/ui/blocks_view_model.dart';
import 'shared/locale/locale_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Resolve the gRPC endpoint at startup. Priority: persisted override → mDNS
  // (off by default) → --dart-define=ROBOT_HOST=... → localhost:50051.
  final resolved = await EndpointResolver.resolve();
  debugPrint(
      '[gRPC] EameApp ${resolved.host}:${resolved.port} (source=${resolved.source.name})');

  final grpcService =
      GrpcService(host: resolved.host, port: resolved.port);
  final robotRepository = RobotRepository(grpcService);
  final eameApp = EameApp(grpcService);
  final robotStateStore = RobotStateStore(grpcService);

  // Re-subscribe long-lived streams whenever the channel is replaced
  // (debug-settings override, mDNS-driven robot switch).
  grpcService.addOnChannelReplaced(robotStateStore.onChannelReplaced);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocaleController()),
        ChangeNotifierProvider(create: (_) => BlocksViewModel()),
        Provider.value(value: grpcService),
        Provider.value(value: robotRepository),
        Provider.value(value: eameApp),
        ChangeNotifierProvider.value(value: robotStateStore),
      ],
      child: const MyApp(),
    ),
  );
}

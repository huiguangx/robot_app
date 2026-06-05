import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'config/app_environment.dart';
import 'data/repositories/eame_app.dart';
import 'data/services/endpoint_resolver.dart';
import 'data/services/grpc_service.dart';
import 'data/stores/robot_state_store.dart';
import 'features/blocks/ui/blocks_view_model.dart';
import 'shared/crash/crash_reporter.dart';
import 'shared/crash/log_only_crash_reporter.dart';
import 'shared/locale/locale_controller.dart';
import 'shared/utils/app_logger.dart';

/// Shared startup for every flavor. Each `main_<flavor>.dart` entrypoint sets
/// its [AppConfig] and calls this; the Android `--flavor` only needs to match
/// the entrypoint so the launcher id / label line up.
Future<void> bootstrap(AppConfig config) async {
  appConfig = config;

  // Install crash reporting + structured logging before anything else, then run
  // the app inside a guarded zone so *every* uncaught error is funneled to the
  // same reporter. Today the only reporter is LogOnlyCrashReporter; once the
  // self-hosted Sentry endpoint is ready, branch on config.crashReportingEnabled
  // to pick a SentryCrashReporter here.
  final CrashReporter reporter = const LogOnlyCrashReporter();
  AppLog.attachCrashReporter(reporter);
  AppLog.setVerbose(config.verboseLogging);

  // Flutter framework errors (build/layout/paint).
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    reporter.captureException(details.exception, details.stack, fatal: true);
  };

  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      log.i(
        'boot → flavor=${config.flavor.name} '
        '(verbose=${config.verboseLogging}, '
        'crashReporting=${config.crashReportingEnabled})',
        category: 'boot',
      );

      // Async errors not tied to a widget (futures, streams, platform).
      WidgetsBinding.instance.platformDispatcher.onError = (error, stack) {
        reporter.captureException(error, stack, fatal: true);
        return true;
      };

      // Resolve the gRPC endpoint at startup. Priority: persisted override →
      // mDNS (off by default) → --dart-define=ROBOT_HOST=... → localhost:50051.
      final resolved = await EndpointResolver.resolve();
      log.i(
        'gRPC endpoint → ${resolved.host}:${resolved.port} '
        '(source=${resolved.source.name})',
        category: 'grpc',
      );

      final grpcService = GrpcService(host: resolved.host, port: resolved.port);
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
            Provider.value(value: eameApp),
            ChangeNotifierProvider.value(value: robotStateStore),
          ],
          child: const MyApp(),
        ),
      );
    },
    (error, stack) => reporter.captureException(error, stack, fatal: true),
  );
}

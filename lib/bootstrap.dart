import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'config/app_environment.dart';
import 'features/blocks/ui/blocks_view_model.dart';
import 'shared/crash/crash_reporter.dart';
import 'shared/crash/log_only_crash_reporter.dart';
import 'shared/locale/locale_controller.dart';
import 'shared/utils/app_logger.dart';

/// Shared startup for every flavor. Each `main_<flavor>.dart` entrypoint sets
/// its [AppConfig] and calls this; the Android `--flavor` only needs to match
/// the entrypoint so the launcher id / label line up.
///
/// Transport layer is intentionally absent — the gRPC stack was removed in
/// preparation for a WebSocket-based design (see
/// `docs/superpowers/specs/` for the in-progress design notes). Until the new
/// transport lands, no robot connection is wired up at boot.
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

      runApp(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => LocaleController()),
            ChangeNotifierProvider(create: (_) => BlocksViewModel()),
          ],
          child: const MyApp(),
        ),
      );
    },
    (error, stack) => reporter.captureException(error, stack, fatal: true),
  );
}

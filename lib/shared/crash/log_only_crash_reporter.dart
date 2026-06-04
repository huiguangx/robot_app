import '../utils/app_logger.dart';
import 'crash_reporter.dart';

/// Default [CrashReporter] until a real backend (self-hosted Sentry) is wired.
///
/// Captures nothing remotely — it only routes errors and breadcrumbs to the
/// logger so they're visible in the console / device logs during development.
/// Swapping this for a `SentryCrashReporter` later is a one-line change in
/// `main.dart`; no other code references a concrete reporter.
class LogOnlyCrashReporter implements CrashReporter {
  const LogOnlyCrashReporter();

  @override
  void captureException(Object error, StackTrace? stack, {bool fatal = false}) {
    log.e(
      fatal ? 'FATAL uncaught error' : 'Uncaught error',
      error: error,
      stackTrace: stack,
    );
  }

  @override
  void addBreadcrumb(String message, {String? category}) {
    // No remote sink yet; breadcrumbs already surface via the logger itself,
    // so this is intentionally a no-op to avoid double-logging.
  }
}

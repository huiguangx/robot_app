import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

import '../crash/crash_reporter.dart';

/// App-wide structured logger.
///
/// Thin wrapper over `package:logger` so call sites stay terse (`log.i(...)`)
/// and so we control two cross-cutting concerns in one place:
///
///  * **Verbosity by build** — debug builds log everything; release builds log
///    warnings and up only. (Wire this to flavors later if needed.)
///  * **Breadcrumbs** — every `info`/`warning`/`error` is also forwarded to the
///    [CrashReporter] as a breadcrumb, so a later crash report carries the trail
///    of events that led up to it. Attach the reporter once at startup via
///    [AppLog.attachCrashReporter].
class AppLog {
  AppLog._();

  static final AppLog _instance = AppLog._();
  static AppLog get instance => _instance;

  CrashReporter? _crash;

  final Logger _logger = Logger(
    level: kReleaseMode ? Level.warning : Level.debug,
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 8,
      lineLength: 100,
      colors: true,
      printEmojis: true,
      dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
    ),
  );

  /// Connect a crash reporter so log lines double as crash breadcrumbs.
  /// Safe to call once during startup, before [runApp].
  static void attachCrashReporter(CrashReporter reporter) {
    _instance._crash = reporter;
  }

  void d(String message) => _logger.d(message);

  void i(String message, {String? category}) {
    _logger.i(message);
    _crash?.addBreadcrumb(message, category: category);
  }

  void w(String message, {String? category}) {
    _logger.w(message);
    _crash?.addBreadcrumb(message, category: category ?? 'warning');
  }

  void e(String message, {Object? error, StackTrace? stackTrace}) {
    _logger.e(message, error: error, stackTrace: stackTrace);
    _crash?.addBreadcrumb(message, category: 'error');
  }
}

/// Global shorthand: `log.i('connected')`.
final AppLog log = AppLog.instance;

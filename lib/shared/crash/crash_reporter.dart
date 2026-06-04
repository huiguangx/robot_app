/// Abstraction over a crash / error reporting backend (Sentry, Crashlytics, …).
///
/// The app only ever talks to this interface, never to a concrete SDK. That
/// keeps the choice of backend a one-line swap in `main.dart` and keeps feature
/// code free of any vendor types.
///
/// Today the only implementation is [LogOnlyCrashReporter], which simply routes
/// everything to the logger — there is no remote backend wired yet. When the
/// self-hosted Sentry endpoint is ready, add a `SentryCrashReporter` that
/// implements this interface and swap it in at startup; nothing else changes.
abstract interface class CrashReporter {
  /// Report a (usually fatal / uncaught) error with its stack trace.
  void captureException(Object error, StackTrace? stack, {bool fatal});

  /// Leave a breadcrumb — a small piece of context that backends attach to the
  /// next captured exception so you can see what led up to it.
  void addBreadcrumb(String message, {String? category});
}

import 'package:flutter/foundation.dart';

/// The build flavor. One per environment; selected by the entrypoint
/// (`lib/main_<flavor>.dart`) and matched by an Android product flavor.
enum Flavor { dev, staging, prod }

/// Per-environment configuration, resolved once at startup from the flavor.
///
/// Holds only cross-cutting, build-time differences — **not** the backend
/// address. The robot is reached by raw IP via [EndpointResolver] regardless of
/// flavor, so endpoint selection stays out of here.
@immutable
class AppConfig {
  const AppConfig({
    required this.flavor,
    required this.appName,
    required this.bannerLabel,
    required this.verboseLogging,
    required this.crashReportingEnabled,
  });

  final Flavor flavor;

  /// User-visible app name (also used as the launcher label per flavor).
  final String appName;

  /// Corner ribbon text, or null for no ribbon (prod). Shown by [app.dart].
  final String? bannerLabel;

  /// Debug-level logging on (dev/staging) vs warning+ only (prod).
  final bool verboseLogging;

  /// Whether crashes should be sent to the remote backend. Off in dev so local
  /// crashes don't pollute the dashboard; on for staging/prod.
  final bool crashReportingEnabled;

  static const dev = AppConfig(
    flavor: Flavor.dev,
    appName: 'MagicLab DEV',
    bannerLabel: 'DEV',
    verboseLogging: true,
    crashReportingEnabled: false,
  );

  static const staging = AppConfig(
    flavor: Flavor.staging,
    appName: 'MagicLab Beta',
    bannerLabel: 'BETA',
    verboseLogging: true,
    crashReportingEnabled: true,
  );

  static const prod = AppConfig(
    flavor: Flavor.prod,
    appName: 'MagicLab',
    bannerLabel: null,
    verboseLogging: false,
    crashReportingEnabled: true,
  );
}

/// The active config for this run. Set by the entrypoint's `bootstrap(...)`
/// before the app starts. Falls back to [AppConfig.dev] if read before being
/// set (e.g. in widget tests that pump a screen directly without bootstrapping).
AppConfig get appConfig => _appConfig ?? AppConfig.dev;

AppConfig? _appConfig;

set appConfig(AppConfig config) => _appConfig = config;

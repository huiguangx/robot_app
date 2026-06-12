import 'package:flutter/foundation.dart';

/// The build flavor (environment dimension). One per environment; selected by
/// the entrypoint (`lib/main_<device>_<flavor>.dart`) and matched by an
/// Android product flavor in the `env` dimension.
enum Flavor { dev, staging, prod }

/// Target device form factor. Selected by the entrypoint and matched by an
/// Android product flavor in the `device` dimension. Phone and pad builds
/// coexist on a single device thanks to distinct applicationId suffixes.
enum DeviceTarget { phone, pad }

/// Per-build configuration, resolved once at startup from (flavor × device).
///
/// Holds only cross-cutting, build-time differences — **not** the backend
/// address. The transport layer is being rebuilt on top of WebSockets, and
/// endpoint selection lives there rather than in flavor config.
@immutable
class AppConfig {
  const AppConfig({
    required this.flavor,
    required this.device,
    required this.appName,
    required this.bannerLabel,
    required this.verboseLogging,
    required this.crashReportingEnabled,
  });

  final Flavor flavor;

  /// Phone vs pad. UI layers branch on this (and/or on screen size) to choose
  /// the right widget tree; lower layers (transport, repos) are device-agnostic.
  final DeviceTarget device;

  /// User-visible app name (also used as the launcher label per flavor).
  final String appName;

  /// Corner ribbon text, or null for no ribbon (prod). Shown by [app.dart].
  final String? bannerLabel;

  /// Debug-level logging on (dev/staging) vs warning+ only (prod).
  final bool verboseLogging;

  /// Whether crashes should be sent to the remote backend. Off in dev so local
  /// crashes don't pollute the dashboard; on for staging/prod.
  final bool crashReportingEnabled;

  bool get isPad => device == DeviceTarget.pad;

  // ---------- Phone variants ----------

  static const phoneDev = AppConfig(
    flavor: Flavor.dev,
    device: DeviceTarget.phone,
    appName: 'MagicLab DEV',
    bannerLabel: 'DEV',
    verboseLogging: true,
    crashReportingEnabled: false,
  );

  static const phoneStaging = AppConfig(
    flavor: Flavor.staging,
    device: DeviceTarget.phone,
    appName: 'MagicLab Beta',
    bannerLabel: 'BETA',
    verboseLogging: true,
    crashReportingEnabled: true,
  );

  static const phoneProd = AppConfig(
    flavor: Flavor.prod,
    device: DeviceTarget.phone,
    appName: 'MagicLab',
    bannerLabel: null,
    verboseLogging: false,
    crashReportingEnabled: true,
  );

  // ---------- Pad variants ----------

  static const padDev = AppConfig(
    flavor: Flavor.dev,
    device: DeviceTarget.pad,
    appName: 'MagicLab Pad DEV',
    bannerLabel: 'DEV',
    verboseLogging: true,
    crashReportingEnabled: false,
  );

  static const padStaging = AppConfig(
    flavor: Flavor.staging,
    device: DeviceTarget.pad,
    appName: 'MagicLab Pad Beta',
    bannerLabel: 'BETA',
    verboseLogging: true,
    crashReportingEnabled: true,
  );

  static const padProd = AppConfig(
    flavor: Flavor.prod,
    device: DeviceTarget.pad,
    appName: 'MagicLab Pad',
    bannerLabel: null,
    verboseLogging: false,
    crashReportingEnabled: true,
  );

  // ---------- Backwards-compat aliases ----------
  // Older code paths referred to `AppConfig.dev/staging/prod` (phone-only
  // world). Keep them as aliases so the rename can land in stages without
  // breaking imports; remove after the device-aware migration is complete.

  static const dev = phoneDev;
  static const staging = phoneStaging;
  static const prod = phoneProd;
}

/// The active config for this run. Set by the entrypoint's `bootstrap(...)`
/// before the app starts. Falls back to [AppConfig.phoneDev] if read before
/// being set (e.g. in widget tests that pump a screen directly without
/// bootstrapping).
AppConfig get appConfig => _appConfig ?? AppConfig.phoneDev;

AppConfig? _appConfig;

set appConfig(AppConfig config) => _appConfig = config;

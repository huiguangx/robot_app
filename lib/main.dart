import 'bootstrap.dart';
import 'config/app_environment.dart';

/// Default entrypoint (bare `flutter run` / tooling). Mirrors the phone × dev
/// flavor so legacy tooling that doesn't pass `--flavor` keeps working.
///
/// For an explicit flavor, launch via one of the device/env entrypoints:
///   `flutter run --flavor [phone|pad][Dev|Staging|Prod]`
///   `            -t lib/main_[phone|pad]_[dev|staging|prod].dart`
Future<void> main() => bootstrap(AppConfig.phoneDev);

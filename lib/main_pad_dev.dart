import 'bootstrap.dart';
import 'config/app_environment.dart';

/// Pad × dev. Run with:
///   flutter run --flavor padDev -t lib/main_pad_dev.dart
///
/// First-stage pad build: shares the same widget tree as the phone build.
/// Pad-specific layouts will be added under `lib/features/<feature>/ui/`
/// once the foundation is verified.
Future<void> main() => bootstrap(AppConfig.padDev);

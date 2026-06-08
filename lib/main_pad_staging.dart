import 'bootstrap.dart';
import 'config/app_environment.dart';

/// Pad × staging (体验营). Run with:
///   flutter run --flavor padStaging -t lib/main_pad_staging.dart
Future<void> main() => bootstrap(AppConfig.padStaging);

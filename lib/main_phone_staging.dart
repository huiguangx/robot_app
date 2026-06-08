import 'bootstrap.dart';
import 'config/app_environment.dart';

/// Phone × staging (体验营). Run with:
///   flutter run --flavor phoneStaging -t lib/main_phone_staging.dart
Future<void> main() => bootstrap(AppConfig.phoneStaging);

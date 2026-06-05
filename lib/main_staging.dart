import 'bootstrap.dart';
import 'config/app_environment.dart';

/// Experience-camp (体验营) flavor. Run with:
///   flutter run --flavor staging -t lib/main_staging.dart
Future<void> main() => bootstrap(AppConfig.staging);

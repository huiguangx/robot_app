import 'bootstrap.dart';
import 'config/app_environment.dart';

/// Test / development flavor. Run with:
///   flutter run --flavor dev -t lib/main_dev.dart
Future<void> main() => bootstrap(AppConfig.dev);

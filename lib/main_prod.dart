import 'bootstrap.dart';
import 'config/app_environment.dart';

/// Production flavor. Run with:
///   flutter run --flavor prod -t lib/main_prod.dart
Future<void> main() => bootstrap(AppConfig.prod);

import 'bootstrap.dart';
import 'config/app_environment.dart';

/// Phone × production. Run with:
///   flutter run --flavor phoneProd -t lib/main_phone_prod.dart
Future<void> main() => bootstrap(AppConfig.phoneProd);

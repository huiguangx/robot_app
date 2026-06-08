import 'bootstrap.dart';
import 'config/app_environment.dart';

/// Phone × dev. Run with:
///   flutter run --flavor phoneDev -t lib/main_phone_dev.dart
Future<void> main() => bootstrap(AppConfig.phoneDev);

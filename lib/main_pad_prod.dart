import 'bootstrap.dart';
import 'config/app_environment.dart';

/// Pad × production. Run with:
///   flutter run --flavor padProd -t lib/main_pad_prod.dart
Future<void> main() => bootstrap(AppConfig.padProd);

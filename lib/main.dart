import 'bootstrap.dart';
import 'config/app_environment.dart';

/// Default entrypoint (bare `flutter run` / tooling). Mirrors the dev flavor.
/// For an explicit flavor, launch via `lib/main_<flavor>.dart` with
/// `flutter run --flavor <dev|staging|prod> -t lib/main_<flavor>.dart`.
Future<void> main() => bootstrap(AppConfig.dev);

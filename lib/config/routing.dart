import 'package:go_router/go_router.dart';

import '../features/blocks/ui/blocks_screen.dart';
import '../features/bluetooth/ui/bluetooth_screen.dart';
import '../features/connectivity/ui/connectivity_screen.dart';
import '../features/controller/ui/controller_screen.dart';
import '../features/home/ui/home_screen.dart';
import '../features/login/ui/login_screen.dart';
import '../features/onboarding/ui/onboarding_screen.dart';
import '../features/wifi_setup/ui/wifi_setup_screen.dart';

abstract final class AppRouter {
  static final config = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/bluetooth',
        builder: (context, state) => const BluetoothScreen(),
      ),
      GoRoute(
        path: '/wifi-setup',
        builder: (context, state) => const WifiSetupScreen(),
      ),
      GoRoute(
        path: '/controller',
        builder: (context, state) => const ControllerScreen(),
      ),
      GoRoute(
        path: '/blocks',
        builder: (context, state) => const BlocksScreen(),
      ),
      GoRoute(
        path: '/connectivity',
        builder: (context, state) => const ConnectivityScreen(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
    ],
  );
}

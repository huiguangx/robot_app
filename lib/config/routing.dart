import 'package:go_router/go_router.dart';

import '../features/blocks/ui/blocks_screen.dart';
import '../features/bluetooth/ui/bluetooth_screen.dart';
import '../features/controller/ui/controller_screen.dart';
import '../features/explore/ui/explore_screen.dart';
import '../features/home/ui/home_screen.dart';
import '../features/login/ui/login_screen.dart';
import '../features/onboarding/ui/onboarding_screen.dart';
import '../features/profile/ui/profile_screen.dart';
import '../features/shell/ui/app_shell.dart';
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
      // 横屏全屏的功能页 — 直接覆盖底部导航。
      GoRoute(
        path: '/controller',
        builder: (context, state) => const ControllerScreen(),
      ),
      GoRoute(
        path: '/blocks',
        builder: (context, state) => const BlocksScreen(),
      ),
      // 三 tab 主壳：home / explore / profile，独立栈。
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/explore',
                builder: (context, state) => const ExploreScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

import 'package:go_router/go_router.dart';

import '../screens/splash_screen.dart';
import '../screens/login_screen.dart';
import '../screens/home_screen.dart';
import '../screens/rides_screen.dart';
import '../screens/profile_screen.dart';
import '../widgets/main_shell.dart';

/// Route path constants for user_app. Kept as plain strings (not enums)
/// so they can be used directly with [GoRouter] and `context.go(...)`.
class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String rides = '/rides';
  static const String profile = '/profile';
}

/// Centralised router for user_app. A [StatefulShellRoute] is not required
/// yet in Phase 1 (no auth-gated redirect logic beyond the splash check),
/// but the bottom-navigation shell is already wired up via [MainShell].
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppRoutes.login,
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    ShellRoute(
      builder: (context, state, child) => MainShell(
        currentPath: state.uri.path,
        child: child,
      ),
      routes: [
        GoRoute(
          path: AppRoutes.home,
          name: 'home',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: AppRoutes.rides,
          name: 'rides',
          builder: (context, state) => const RidesScreen(),
        ),
        GoRoute(
          path: AppRoutes.profile,
          name: 'profile',
          builder: (context, state) => const ProfileScreen(),
        ),
      ],
    ),
  ],
);

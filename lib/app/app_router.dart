import 'package:go_router/go_router.dart';

import '../features/auth/view/auth_gateway_screen.dart';
import '../features/auth/view/login_screen.dart';
import '../features/onboarding/view/onboarding_screen.dart';
import '../features/onboarding/view/splash_screen.dart';
import 'app_routes.dart';

/// مسارات التطبيق.
abstract final class AppRouter {
  /// راوتر جديد لكل نسخة من التطبيق، حتى لا تبقى حالة التنقل بين الاختبارات.
  static GoRouter create() => GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.authGateway,
        builder: (context, state) => const AuthGatewayScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
    ],
  );
}

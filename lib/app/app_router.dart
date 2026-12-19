import 'package:go_router/go_router.dart';

import '../features/auth/view/auth_gateway_screen.dart';
import '../features/onboarding/view/onboarding_screen.dart';
import '../features/onboarding/view/splash_screen.dart';
import '../features/settings/view/settings_preview_screen.dart';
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
      // TODO(auth): شاشتا الدخول والتسجيل لم تُبنيا بعد، مؤقتاً تعرضان صفحة التجربة.
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const SettingsPreviewScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const SettingsPreviewScreen(),
      ),
      // صفحة التجربة المؤقتة للثيم واللغة.
      GoRoute(
        path: AppRoutes.preview,
        builder: (context, state) => const SettingsPreviewScreen(),
      ),
    ],
  );
}

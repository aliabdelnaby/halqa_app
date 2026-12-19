import 'package:go_router/go_router.dart';

import '../features/design_check/view/design_check_screen.dart';
import '../features/onboarding/view/onboarding_screen.dart';
import '../features/onboarding/view/splash_screen.dart';
import '../features/settings/view/settings_preview_screen.dart';
import 'app_routes.dart';

/// مسارات التطبيق.
abstract final class AppRouter {
  static final GoRouter router = GoRouter(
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
      // صفحة التجربة المؤقتة للثيم واللغة.
      GoRoute(
        path: AppRoutes.preview,
        builder: (context, state) => const SettingsPreviewScreen(),
      ),
      // مؤقت للمطوّر: فحص الألوان والخطوط والأيقونات.
      GoRoute(
        path: AppRoutes.designCheck,
        builder: (context, state) => const DesignCheckScreen(),
      ),
    ],
  );
}

import 'package:go_router/go_router.dart';

import 'app_routes.dart';
import 'auth_routes.dart';
import 'main_tabs_route.dart';

/// مسارات التطبيق: ما قبل الدخول والوثائق في [AuthRoutes]، والتبويبات في
/// [MainTabsRoute].
abstract final class AppRouter {
  /// راوتر جديد لكل نسخة من التطبيق، حتى لا تبقى حالة التنقل بين الاختبارات.
  static GoRouter create() => GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [...AuthRoutes.routes, MainTabsRoute.route],
  );
}

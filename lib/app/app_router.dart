import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../features/auth/model/registration_model.dart';
import '../features/moderation/model/help_faq.dart';
import '../features/moderation/view/help_safety_screen.dart';
import '../features/notifications/view/notifications_screen.dart';
import 'admin_route.dart';
import 'app_routes.dart';
import 'auth_routes.dart';
import 'main_tabs_route.dart';

/// مسارات التطبيق: ما قبل الدخول والوثائق في [AuthRoutes]، والتبويبات في
/// [MainTabsRoute].
abstract final class AppRouter {
  /// راوتر جديد لكل نسخة من التطبيق، حتى لا تبقى حالة التنقل بين الاختبارات.
  static GoRouter create() {
    // مفتاح جديد لكل راوتر، تُفتح به الصفحات التي تغطي شريط التنقل.
    final rootKey = GlobalKey<NavigatorState>();
    return GoRouter(
      navigatorKey: rootKey,
      initialLocation: AppRoutes.splash,
      routes: [
        ...AuthRoutes.routes,
        MainTabsRoute.route(rootKey),
        AdminRoute.route(rootKey),
        // خارج التبويبات فيغطي شريط التنقل كما في التصميم.
        GoRoute(
          path: AppRoutes.notifications,
          builder: (context, state) => NotificationsScreen(
            gender: state.extra is StudentGender
                ? state.extra! as StudentGender
                : StudentGender.male,
          ),
        ),
        GoRoute(
          path: AppRoutes.help,
          builder: (context, state) => HelpSafetyScreen(
            gender: state.extra is StudentGender
                ? state.extra! as StudentGender
                : StudentGender.male,
            initialTab:
                HelpTab.values.asNameMap()[state.uri.queryParameters['tab']] ??
                HelpTab.center,
          ),
        ),
      ],
    );
  }
}

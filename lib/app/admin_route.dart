import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../features/admin/view/admin_home_screen.dart';
import '../features/admin/view/admin_placeholder_screen.dart';
import '../features/admin/view/admin_reports_screen.dart';
import 'admin_shell.dart';
import 'app_routes.dart';

/// تبويبات واجهة المدير: الرئيسية، والطلاب، والبلاغات والدعم، والمواد
/// والإعدادات. الصلاحية الفعلية على الخادم (`is_staff`)، فالطالب لو وصل هنا
/// لا يرى شيئاً.
abstract final class AdminRoute {
  static StatefulShellBranch _tab(String path, Widget screen) =>
      StatefulShellBranch(
        routes: [GoRoute(path: path, builder: (context, state) => screen)],
      );

  static StatefulShellRoute route() => StatefulShellRoute.indexedStack(
    builder: (context, state, shell) => AdminShell(navigationShell: shell),
    branches: [
      _tab(AppRoutes.adminHome, const AdminHomeScreen()),
      _tab(
        AppRoutes.adminStudents,
        const AdminPlaceholderScreen(section: AdminSection.students),
      ),
      _tab(AppRoutes.adminReports, const AdminReportsScreen()),
      _tab(
        AppRoutes.adminSettings,
        const AdminPlaceholderScreen(section: AdminSection.settings),
      ),
    ],
  );
}

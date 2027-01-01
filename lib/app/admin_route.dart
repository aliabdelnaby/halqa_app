import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../features/admin/view/admin_alerts_screen.dart';
import '../features/admin/view/admin_announcement_screen.dart';
import '../features/admin/view/admin_home_screen.dart';
import '../features/admin/view/admin_report_chat_screen.dart';
import '../features/admin/view/admin_reports_screen.dart';
import '../features/admin/view/admin_settings_screen.dart';
import '../features/admin/view/admin_student_screen.dart';
import '../features/admin/view/admin_students_screen.dart';
import '../features/admin/view/admin_subjects_screen.dart';
import '../features/admin/viewmodel/admin_students_state.dart';
import '../features/auth/view/change_password_screen.dart';
import 'admin_shell.dart';
import 'app_routes.dart';

/// تبويبات واجهة المدير: الرئيسية، والطلاب، والبلاغات والدعم، والإعدادات.
/// الصلاحية الفعلية على الخادم (`is_staff`)، فالطالب لو وصل هنا لا يرى شيئاً.
/// [rootKey] تُفتح به «التنبيهات» و«بيانات الطالب» و«محادثة البلاغ» و«المواد» وتغيير كلمة المرور فوق شريط التنقل.
abstract final class AdminRoute {
  static StatefulShellBranch _tab(GoRoute route) =>
      StatefulShellBranch(routes: [route]);

  static StatefulShellRoute route(GlobalKey<NavigatorState> rootKey) =>
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AdminShell(navigationShell: shell),
        branches: [
          _tab(
            GoRoute(
              path: AppRoutes.adminHome,
              builder: (context, state) => const AdminHomeScreen(),
              routes: [
                GoRoute(
                  path: AppRoutes.adminAlertsPattern,
                  parentNavigatorKey: rootKey,
                  builder: (context, state) => const AdminAlertsScreen(),
                ),
              ],
            ),
          ),
          _tab(
            GoRoute(
              path: AppRoutes.adminStudents,
              builder: (context, state) => AdminStudentsScreen(
                filter: AdminStudentFilter.values
                    .asNameMap()[state.uri.queryParameters['filter']],
              ),
              routes: [
                GoRoute(
                  path: AppRoutes.adminStudentPattern,
                  parentNavigatorKey: rootKey,
                  builder: (context, state) => AdminStudentScreen(
                    studentId: state.pathParameters['studentId']!,
                  ),
                ),
              ],
            ),
          ),
          _tab(
            GoRoute(
              path: AppRoutes.adminReports,
              builder: (context, state) => AdminReportsScreen(
                section: AdminReportsTab.fromQuery(
                  state.uri.queryParameters['section'],
                ),
              ),
              routes: [
                GoRoute(
                  path: AppRoutes.adminReportChatPattern,
                  parentNavigatorKey: rootKey,
                  builder: (context, state) => AdminReportChatScreen(
                    reportId: state.pathParameters['reportId']!,
                  ),
                ),
              ],
            ),
          ),
          _tab(
            GoRoute(
              path: AppRoutes.adminSettings,
              builder: (context, state) => const AdminSettingsScreen(),
              routes: [
                GoRoute(
                  path: AppRoutes.adminSubjectsPattern,
                  parentNavigatorKey: rootKey,
                  builder: (context, state) => const AdminSubjectsScreen(),
                ),
                GoRoute(
                  path: AppRoutes.adminAnnouncementPattern,
                  parentNavigatorKey: rootKey,
                  builder: (context, state) => const AdminAnnouncementScreen(),
                ),
                GoRoute(
                  path: AppRoutes.changePasswordPattern,
                  parentNavigatorKey: rootKey,
                  builder: (context, state) => const ChangePasswordScreen(),
                ),
              ],
            ),
          ),
        ],
      );
}

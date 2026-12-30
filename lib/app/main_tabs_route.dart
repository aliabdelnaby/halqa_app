import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../features/auth/view/change_email_screen.dart';
import '../features/auth/view/change_password_screen.dart';
import '../features/achievements/view/achievements_screen.dart';
import '../features/achievements/view/badges_points_screen.dart';
import '../features/home/view/home_screen.dart';
import '../features/matching/view/match_details_screen.dart';
import '../features/matching/view/matches_screen.dart';
import '../features/moderation/view/blocked_students_screen.dart';
import '../features/matching/view/student_public_profile_screen.dart';
import '../features/profile/view/account_screen.dart';
import '../features/profile/view/profile_completion_screen.dart';
import '../features/profile/view/profile_edit_screen.dart';
import '../features/requests/view/exchange_request_screen.dart';
import '../features/requests/view/exchange_requests_screen.dart';
import '../features/requests/viewmodel/exchange_requests_state.dart';
import '../features/sessions/view/session_chat_screen.dart';
import '../features/sessions/view/session_rating_screen.dart';
import '../features/sessions/view/sessions_screen.dart';
import '../features/skills/view/my_skills_screen.dart';
import '../features/skills/view/skill_form_screen.dart';
import '../features/auth/model/registration_model.dart';
import '../features/skills/model/my_skill_model.dart';
import '../features/settings/view/account_settings_screen.dart';
import 'app_routes.dart';
import 'main_shell_providers.dart';
import 'main_shell.dart';
import 'suspension_guard.dart';

/// التبويبات الخمسة بصفحاتها الفرعية. حساب الطالب يُحمّل مرة واحدة فوقها كلها.
abstract final class MainTabsRoute {
  /// فرع تبويب بصفحته الرئيسية وصفحاته الفرعية إن وجدت.
  static StatefulShellBranch _tab(
    String path,
    Widget screen, {
    List<RouteBase> routes = const [],
  }) => StatefulShellBranch(
    routes: [
      GoRoute(path: path, builder: (context, state) => screen, routes: routes),
    ],
  );

  /// جنس الطالب يأتي مع الانتقال لأن النموذج فوق التبويبات فلا يرى حسابها.
  static StudentGender _gender(GoRouterState state) =>
      state.extra is StudentGender
      ? state.extra! as StudentGender
      : StudentGender.male;

  /// [rootKey] للصفحات التي تُفتح فوق شريط التنقل (نموذج المهارة).
  static StatefulShellRoute route(GlobalKey<NavigatorState> rootKey) =>
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => MainShellProviders(
          child: SuspensionGuard(child: MainShell(navigationShell: shell)),
        ),
        branches: [
          _tab(AppRoutes.home, const HomeScreen()),
          _tab(
            AppRoutes.skills,
            const MySkillsScreen(),
            routes: [
              GoRoute(
                path: AppRoutes.skillAddPattern,
                parentNavigatorKey: rootKey,
                builder: (context, state) => SkillFormScreen(
                  gender: _gender(state),
                  initialKind:
                      SkillKind.values
                          .asNameMap()[state.uri.queryParameters['kind']] ??
                      SkillKind.teach,
                ),
              ),
              GoRoute(
                path: AppRoutes.skillEditPattern,
                parentNavigatorKey: rootKey,
                builder: (context, state) => SkillFormScreen(
                  gender: _gender(state),
                  editSubjectId: state.pathParameters['subjectId'],
                ),
              ),
            ],
          ),
          _tab(
            AppRoutes.matches,
            const MatchesScreen(),
            routes: [
              GoRoute(
                path: AppRoutes.matchDetailsPattern,
                builder: (context, state) =>
                    MatchDetailsScreen(studentId: state.pathParameters['id']!),
              ),
              GoRoute(
                path: AppRoutes.studentProfilePattern,
                builder: (context, state) => StudentPublicProfileScreen(
                  studentId: state.pathParameters['id']!,
                ),
                routes: [
                  GoRoute(
                    path: AppRoutes.exchangeRequestPattern,
                    builder: (context, state) => ExchangeRequestScreen(
                      peerId: state.pathParameters['id']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          _tab(
            AppRoutes.achievements,
            const AchievementsScreen(),
            routes: [
              GoRoute(
                path: AppRoutes.achievementsBadgesPattern,
                builder: (context, state) => BadgesPointsScreen(
                  initialPoints: state.uri.queryParameters['tab'] == 'points',
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.account,
                builder: (context, state) => const AccountScreen(),
                routes: [
                  GoRoute(
                    path: AppRoutes.profileEditPattern,
                    parentNavigatorKey: rootKey,
                    builder: (context, state) =>
                        ProfileEditScreen(gender: _gender(state)),
                    routes: [
                      GoRoute(
                        path: AppRoutes.changePasswordPattern,
                        parentNavigatorKey: rootKey,
                        builder: (context, state) =>
                            const ChangePasswordScreen(),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: AppRoutes.profileCompletionPattern,
                    parentNavigatorKey: rootKey,
                    builder: (context, state) =>
                        const ProfileCompletionScreen(),
                  ),
                  GoRoute(
                    path: 'settings',
                    builder: (context, state) => const AccountSettingsScreen(),
                    routes: [
                      GoRoute(
                        path: 'blocked',
                        builder: (context, state) =>
                            const BlockedStudentsScreen(),
                      ),
                      GoRoute(
                        path: 'email',
                        parentNavigatorKey: rootKey,
                        builder: (context, state) => const ChangeEmailScreen(),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'requests',
                    builder: (context, state) => ExchangeRequestsScreen(
                      initialTab: state.uri.queryParameters['tab'] == 'sent'
                          ? RequestsTab.sent
                          : RequestsTab.incoming,
                    ),
                  ),
                  GoRoute(
                    path: 'sessions',
                    builder: (context, state) => const SessionsScreen(),
                    routes: [
                      GoRoute(
                        path: AppRoutes.sessionChatPattern,
                        parentNavigatorKey: rootKey,
                        builder: (context, state) => SessionChatScreen(
                          sessionId: state.pathParameters['sessionId']!,
                          gender: _gender(state),
                        ),
                      ),
                      GoRoute(
                        path: AppRoutes.sessionRatingPattern,
                        parentNavigatorKey: rootKey,
                        builder: (context, state) => SessionRatingScreen(
                          sessionId: state.pathParameters['sessionId']!,
                          gender: _gender(state),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      );
}

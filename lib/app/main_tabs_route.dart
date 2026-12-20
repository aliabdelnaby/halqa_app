import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../features/home/view/home_screen.dart';
import '../features/matching/view/explore_screen.dart';
import '../features/matching/view/student_public_profile_screen.dart';
import '../features/profile/data/profile_repository.dart';
import '../features/profile/view/account_screen.dart';
import '../features/profile/viewmodel/account_cubit.dart';
import '../features/requests/view/exchange_request_screen.dart';
import '../features/requests/view/exchange_requests_screen.dart';
import '../features/sessions/view/sessions_screen.dart';
import '../features/settings/view/account_settings_screen.dart';
import '../shared/widgets/app_coming_soon_view.dart';
import 'app_routes.dart';
import 'main_shell.dart';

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

  static StatefulShellRoute get route => StatefulShellRoute.indexedStack(
    builder: (context, state, shell) => BlocProvider(
      create: (context) =>
          AccountCubit(context.read<ProfileRepository>())..load(),
      child: MainShell(navigationShell: shell),
    ),
    branches: [
      _tab(AppRoutes.home, const HomeScreen()),
      // TODO(tabs): مهاراتي وإنجازاتي لم تُبنَ بعد.
      _tab(AppRoutes.skills, const AppComingSoonView()),
      _tab(
        AppRoutes.matches,
        const ExploreScreen(),
        routes: [
          GoRoute(
            path: AppRoutes.studentProfilePattern,
            builder: (context, state) => StudentPublicProfileScreen(
              studentId: state.pathParameters['id']!,
            ),
            routes: [
              GoRoute(
                path: AppRoutes.exchangeRequestPattern,
                builder: (context, state) =>
                    ExchangeRequestScreen(peerId: state.pathParameters['id']!),
              ),
            ],
          ),
        ],
      ),
      _tab(AppRoutes.achievements, const AppComingSoonView()),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: AppRoutes.account,
            builder: (context, state) => const AccountScreen(),
            routes: [
              GoRoute(
                path: 'settings',
                builder: (context, state) => const AccountSettingsScreen(),
              ),
              GoRoute(
                path: 'requests',
                builder: (context, state) => const ExchangeRequestsScreen(),
              ),
              GoRoute(
                path: 'sessions',
                builder: (context, state) => const SessionsScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

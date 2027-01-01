import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/utils/l10n_extension.dart';
import '../features/admin/data/admin_repository.dart';
import '../features/admin/model/admin_overview_model.dart';
import '../features/admin/viewmodel/admin_pending_cubit.dart';
import '../features/admin/viewmodel/admin_session_cubit.dart';
import '../features/auth/data/auth_repository.dart';
import '../l10n/app_localizations.dart';
import '../shared/widgets/app_bottom_nav_bar.dart';
import '../shared/widgets/app_nav_destination.dart';
import 'admin_pending_refresher.dart';
import 'app_routes.dart';

/// هيكل واجهة المدير: أربعة تبويبات بشريط التنقل نفسه بلا دائرة وسطى، كل
/// تبويب يحتفظ بمكانه. فوقها تسجيل الخروج (وبعده البوابة) وعدّاد البلاغات.
class AdminShell extends StatelessWidget {
  const AdminShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _select(int index) => navigationShell.goBranch(
    index,
    initialLocation: index == navigationShell.currentIndex,
  );

  /// [pending] عدّاد أحمر على تبويب البلاغات بما ينتظر المراجعة.
  static List<AppNavDestination> destinations(
    AppLocalizations l10n, {
    int pending = 0,
  }) => [
    AppNavDestination(
      label: l10n.adminNavHome,
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
    ),
    AppNavDestination(
      label: l10n.adminNavStudents,
      icon: Icons.group_outlined,
      selectedIcon: Icons.group,
    ),
    AppNavDestination(
      label: l10n.adminNavReports,
      icon: Icons.flag_outlined,
      selectedIcon: Icons.flag,
      badge: pending,
    ),
    AppNavDestination(
      label: l10n.adminNavSettings,
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              AdminSessionCubit(context.read<AuthRepository>()),
        ),
        BlocProvider(
          create: (context) =>
              AdminPendingCubit(context.read<AdminRepository>()),
        ),
      ],
      child: BlocListener<AdminSessionCubit, AdminSessionState>(
        listenWhen: (a, b) => !a.signedOut && b.signedOut,
        listener: (context, _) => context.go(AppRoutes.authGateway),
        child: AdminPendingRefresher(
          child: Scaffold(
            body: navigationShell,
            bottomNavigationBar:
                BlocBuilder<AdminPendingCubit, AdminOverviewModel>(
                  builder: (context, overview) => AppBottomNavBar(
                    raisedCenter: false,
                    selectedIndex: navigationShell.currentIndex,
                    onSelected: _select,
                    destinations: destinations(
                      context.l10n,
                      pending: overview.awaitingReview,
                    ),
                  ),
                ),
          ),
        ),
      ),
    );
  }
}

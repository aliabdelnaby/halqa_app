import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_icon_circle_button.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_refresh_view.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../data/admin_repository.dart';
import '../viewmodel/admin_home_cubit.dart';
import '../viewmodel/admin_pending_cubit.dart';
import '../widgets/admin_home_content.dart';
import '../widgets/admin_sign_out.dart';

/// رئيسية واجهة المدير: أرقام المنصة، وفي الرأس جرس التنبيهات وتسجيل الخروج.
class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AdminHomeCubit(context.read<AdminRepository>())..load(),
      child: const _AdminHomeView(),
    );
  }
}

class _AdminHomeView extends StatelessWidget {
  const _AdminHomeView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AdminHomeCubit>();
    final state = context.watch<AdminHomeCubit>().state;
    return Scaffold(
      body: Column(
        children: [
          AppTopBar(
            title: l10n.adminHomeTitle,
            subtitle: l10n.adminHomeGreeting,
            showBrandMark: true,
            centerTitle: false,
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.sm,
              children: [
                // النقطة من أرقام `admin_overview` التي تتحدث فوق التبويبات.
                AppIconCircleButton(
                  icon: Icons.notifications,
                  tooltip: l10n.adminAlertsTitle,
                  showBadge: context.select(
                    (AdminPendingCubit c) => c.state.unreadAlerts > 0,
                  ),
                  onPressed: () => context.push(AppRoutes.adminAlerts),
                ),
                AppIconCircleButton(
                  icon: Icons.logout,
                  tooltip: l10n.signOut,
                  onPressed: () => confirmAdminSignOut(context),
                ),
              ],
            ),
          ),
          Expanded(
            child: AppRefreshView(
              onRefresh: () => cubit.load(quiet: true),
              child: switch (state.status) {
                LoadStatus.failure => AppErrorView(onRetry: cubit.load),
                LoadStatus.success => AdminHomeContent(
                  overview: state.overview,
                  onReports: () => context.go(AppRoutes.adminReports),
                  onSupport: () => context.go(AppRoutes.adminSupport),
                  onSkills: () => context.go(AppRoutes.adminSkillReviews),
                  onSuspended: () =>
                      context.go(AppRoutes.adminSuspendedStudents),
                ),
                _ => const AppLoadingView(),
              },
            ),
          ),
        ],
      ),
    );
  }
}

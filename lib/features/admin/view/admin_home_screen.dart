import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_confirm_dialog.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_icon_circle_button.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_refresh_view.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../../auth/data/auth_repository.dart';
import '../data/admin_repository.dart';
import '../viewmodel/admin_home_cubit.dart';
import '../viewmodel/admin_home_state.dart';
import '../widgets/admin_home_content.dart';

/// رئيسية واجهة المدير: أرقام المنصة، وزر تسجيل الخروج في الرأس.
class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AdminHomeCubit(
        context.read<AdminRepository>(),
        context.read<AuthRepository>(),
      )..load(),
      child: const _AdminHomeView(),
    );
  }
}

class _AdminHomeView extends StatelessWidget {
  const _AdminHomeView();

  Future<void> _signOut(BuildContext context) async {
    final l10n = context.l10n;
    final confirmed = await showAppConfirmDialog(
      context,
      title: l10n.adminSignOutTitle,
      body: l10n.adminSignOutBody,
      cancelLabel: l10n.adminSuspendCancel,
      confirmLabel: l10n.signOut,
    );
    if (!confirmed || !context.mounted) return;
    final done = await context.read<AdminHomeCubit>().signOut();
    if (!done && context.mounted) {
      showAppSnackBar(context, l10n.adminActionFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AdminHomeCubit>();
    final state = context.watch<AdminHomeCubit>().state;
    return BlocListener<AdminHomeCubit, AdminHomeState>(
      listenWhen: (a, b) => !a.signedOut && b.signedOut,
      listener: (context, _) => context.go(AppRoutes.authGateway),
      child: Scaffold(
        body: Column(
          children: [
            AppTopBar(
              title: l10n.adminHomeTitle,
              showBrandMark: true,
              trailing: AppIconCircleButton(
                icon: Icons.logout,
                tooltip: l10n.signOut,
                onPressed: () {
                  if (!state.isSigningOut) _signOut(context);
                },
              ),
            ),
            Expanded(
              child: AppRefreshView(
                onRefresh: () => cubit.load(quiet: true),
                child: switch (state.status) {
                  LoadStatus.failure => AppErrorView(onRetry: cubit.load),
                  LoadStatus.success => AdminHomeContent(
                    overview: state.overview,
                    onReview: () => context.go(AppRoutes.adminReports),
                  ),
                  _ => const AppLoadingView(),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_refresh_view.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../data/admin_repository.dart';
import '../model/admin_settings_model.dart';
import '../viewmodel/admin_settings_cubit.dart';
import '../widgets/admin_retention_sheet.dart';
import '../widgets/admin_settings_content.dart';
import '../widgets/admin_sign_out.dart';

/// تبويب «الإعدادات» في واجهة المدير: ملخص المواد ومدد الاحتفاظ وتغيير كلمة
/// المرور وتسجيل الخروج.
class AdminSettingsScreen extends StatelessWidget {
  const AdminSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AdminSettingsCubit(context.read<AdminRepository>())..load(),
      child: const _AdminSettingsView(),
    );
  }
}

class _AdminSettingsView extends StatelessWidget {
  const _AdminSettingsView();

  void _result(BuildContext context, bool done, String message) {
    if (!context.mounted) return;
    final l10n = context.l10n;
    showAppSnackBar(
      context,
      done ? message : l10n.adminActionFailed,
      success: done,
    );
  }

  // ما تغيّر في صفحة المواد يظهر في ملخصها بعد الرجوع.
  Future<void> _openSubjects(BuildContext context) async {
    final cubit = context.read<AdminSettingsCubit>();
    await context.push(AppRoutes.adminSubjects);
    await cubit.load(quiet: true);
  }

  Future<void> _editRetention(
    BuildContext context,
    AdminRetention retention,
  ) async {
    final cubit = context.read<AdminSettingsCubit>();
    final message = context.l10n.adminRetentionSaved;
    final days = await showAdminRetentionSheet(
      context,
      retention: retention,
      days: cubit.state.settings?.retention[retention],
    );
    if (days == null) return;
    final done = await cubit.setRetention(retention, days);
    if (context.mounted) _result(context, done, message);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AdminSettingsCubit>();
    final state = context.watch<AdminSettingsCubit>().state;
    return Scaffold(
      body: Column(
        children: [
          AppTopBar(title: context.l10n.adminNavSettings, centerTitle: false),
          Expanded(
            child: AppRefreshView(
              onRefresh: () => cubit.load(quiet: true),
              child: switch ((state.status, state.settings)) {
                (LoadStatus.failure, _) => AppErrorView(onRetry: cubit.load),
                (LoadStatus.success, final s?) => AdminSettingsContent(
                  settings: s,
                  enabled: !state.isBusy,
                  onOpenSubjects: () => _openSubjects(context),
                  onAnnounce: () => context.push(AppRoutes.adminAnnouncement),
                  onEditRetention: (r) => _editRetention(context, r),
                  onChangePassword: () => context.push(AppRoutes.adminPassword),
                  onSignOut: () => confirmAdminSignOut(context),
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

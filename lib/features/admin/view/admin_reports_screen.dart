import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_confirm_dialog.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_refresh_view.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../data/admin_repository.dart';
import '../model/admin_report_model.dart';
import '../viewmodel/admin_reports_cubit.dart';
import '../viewmodel/admin_reports_state.dart';
import '../widgets/admin_reports_content.dart';

/// تبويب «البلاغات» في واجهة المدير: بلاغات الطلاب ومراجعتها.
class AdminReportsScreen extends StatelessWidget {
  const AdminReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AdminReportsCubit(context.read<AdminRepository>())..load(),
      child: const _AdminReportsView(),
    );
  }
}

class _AdminReportsView extends StatelessWidget {
  const _AdminReportsView();

  Future<void> _toggleSuspension(
    BuildContext context,
    AdminReportModel report,
  ) async {
    final l10n = context.l10n;
    // الإيقاف يلغي الجلسات ويُخرج الطالب فيحتاج تأكيداً، وإلغاؤه لا يحتاج.
    if (!report.reportedSuspended) {
      final confirmed = await showAppConfirmDialog(
        context,
        title: l10n.adminSuspendConfirmTitle('@${report.reportedUsername}'),
        body: l10n.adminSuspendConfirmBody,
        cancelLabel: l10n.adminSuspendCancel,
        confirmLabel: l10n.adminReportSuspend,
      );
      if (!confirmed || !context.mounted) return;
    }
    final action = await context.read<AdminReportsCubit>().toggleSuspension(
      report,
    );
    if (context.mounted) _showResult(context, action);
  }

  Future<void> _close(BuildContext context, AdminReportModel report) async {
    final action = await context.read<AdminReportsCubit>().closeReport(report);
    if (context.mounted) _showResult(context, action);
  }

  void _showResult(BuildContext context, AdminReportAction? action) {
    final l10n = context.l10n;
    showAppSnackBar(context, switch (action) {
      AdminReportAction.closed => l10n.adminReportClosedDone,
      AdminReportAction.suspended => l10n.adminSuspendDone,
      AdminReportAction.unsuspended => l10n.adminUnsuspendDone,
      null => l10n.adminActionFailed,
    }, success: action != null);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AdminReportsCubit>();
    final state = context.watch<AdminReportsCubit>().state;
    return Scaffold(
      body: Column(
        children: [
          AppTopBar(title: context.l10n.adminReportsTitle),
          Expanded(
            child: AppRefreshView(
              onRefresh: () => cubit.load(quiet: true),
              child: switch (state.status) {
                LoadStatus.failure => AppErrorView(onRetry: cubit.load),
                LoadStatus.success => AdminReportsContent(
                  state: state,
                  onTab: cubit.selectTab,
                  onClose: (r) => _close(context, r),
                  onToggleSuspension: (r) => _toggleSuspension(context, r),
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

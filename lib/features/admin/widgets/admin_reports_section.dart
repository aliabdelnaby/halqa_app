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
import '../model/admin_report_model.dart';
import '../viewmodel/admin_reports_cubit.dart';
import '../viewmodel/admin_reports_state.dart';
import 'admin_reports_content.dart';
import 'admin_suspend_confirm.dart';

/// قسم بلاغات الطلاب في تبويب البلاغات: التحميل والسحب، والإجراءات برسائلها.
class AdminReportsSection extends StatelessWidget {
  const AdminReportsSection({super.key, required this.header});

  final Widget header;

  Future<void> _toggleSuspension(
    BuildContext context,
    AdminReportModel report,
  ) async {
    final confirmed = await confirmAdminSuspension(
      context,
      suspended: report.reportedSuspended,
      username: report.reportedUsername,
    );
    if (!confirmed || !context.mounted) return;
    final action = await context.read<AdminReportsCubit>().toggleSuspension(
      report,
    );
    if (context.mounted) _showResult(context, action);
  }

  Future<void> _close(BuildContext context, AdminReportModel report) async {
    final action = await context.read<AdminReportsCubit>().closeReport(report);
    if (context.mounted) _showResult(context, action);
  }

  // بيانات الطالب قد تغيّر إيقافه، فتُعاد القائمة بعد الرجوع.
  Future<void> _openStudent(BuildContext context, String id) async {
    final cubit = context.read<AdminReportsCubit>();
    await context.push(AppRoutes.adminStudent(id));
    await cubit.load(quiet: true);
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
    return AppRefreshView(
      onRefresh: () => cubit.load(quiet: true),
      child: switch (state.status) {
        LoadStatus.failure => AppErrorView(onRetry: cubit.load),
        LoadStatus.success => AdminReportsContent(
          header: header,
          state: state,
          onTab: cubit.selectTab,
          onClose: (r) => _close(context, r),
          onToggleSuspension: (r) => _toggleSuspension(context, r),
          onOpenStudent: (id) => _openStudent(context, id),
          onOpenChat: (r) => context.push(AppRoutes.adminReportChat(r.id)),
          onLoadMore: cubit.loadMore,
        ),
        _ => const AppLoadingView(),
      },
    );
  }
}

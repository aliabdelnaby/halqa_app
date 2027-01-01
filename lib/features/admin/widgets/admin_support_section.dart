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
import '../model/admin_support_request_model.dart';
import '../viewmodel/admin_support_cubit.dart';
import 'admin_resolve_sheet.dart';
import 'admin_support_content.dart';

/// قسم طلبات الدعم في تبويب البلاغات: التحميل والسحب، و«تم الحل» بلوحة الرد ثم رسالته.
class AdminSupportSection extends StatelessWidget {
  const AdminSupportSection({super.key, required this.header});

  final Widget header;

  Future<void> _resolve(
    BuildContext context,
    AdminSupportRequestModel request,
  ) async {
    final l10n = context.l10n;
    final cubit = context.read<AdminSupportCubit>();
    final reply = await showAdminResolveSheet(context);
    if (reply == null || !context.mounted) return;
    final done = await cubit.resolve(
      request,
      reply: reply.isEmpty ? null : reply,
    );
    if (!context.mounted) return;
    showAppSnackBar(
      context,
      done ? l10n.adminSupportResolvedDone : l10n.adminActionFailed,
      success: done,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AdminSupportCubit>();
    final state = context.watch<AdminSupportCubit>().state;
    return AppRefreshView(
      onRefresh: () => cubit.load(quiet: true),
      child: switch (state.status) {
        LoadStatus.failure => AppErrorView(onRetry: cubit.load),
        LoadStatus.success => AdminSupportContent(
          header: header,
          state: state,
          onTab: cubit.selectTab,
          onResolve: (r) => _resolve(context, r),
          onOpenStudent: (id) => context.push(AppRoutes.adminStudent(id)),
          onLoadMore: cubit.loadMore,
        ),
        _ => const AppLoadingView(),
      },
    );
  }
}

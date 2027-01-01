import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_confirm_dialog.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_refresh_view.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../model/admin_skill_review_model.dart';
import '../viewmodel/admin_skill_reviews_cubit.dart';
import 'admin_skill_reviews_content.dart';

/// قسم «مهارات للمراجعة» في تبويب البلاغات: التحميل والسحب، والقبول، والحذف
/// بتأكيد ثم رسالته.
class AdminSkillReviewsSection extends StatelessWidget {
  const AdminSkillReviewsSection({super.key, required this.header});

  final Widget header;

  Future<void> _approve(
    BuildContext context,
    AdminSkillReviewModel skill,
  ) async {
    final l10n = context.l10n;
    final done = await context.read<AdminSkillReviewsCubit>().approve(skill);
    if (!context.mounted) return;
    showAppSnackBar(
      context,
      done ? l10n.adminSkillReviewApproved : l10n.adminActionFailed,
      success: done,
    );
  }

  Future<void> _delete(
    BuildContext context,
    AdminSkillReviewModel skill,
  ) async {
    final l10n = context.l10n;
    final cubit = context.read<AdminSkillReviewsCubit>();
    final confirmed = await showAppConfirmDialog(
      context,
      title: l10n.adminSkillDeleteTitle,
      body: l10n.adminSkillDeleteBody(skill.title),
      cancelLabel: l10n.adminSuspendCancel,
      confirmLabel: l10n.adminSkillDeleteConfirm,
    );
    if (!confirmed || !context.mounted) return;
    final done = await cubit.delete(skill);
    if (!context.mounted) return;
    showAppSnackBar(
      context,
      done ? l10n.adminSkillDeleteDone : l10n.adminActionFailed,
      success: done,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AdminSkillReviewsCubit>();
    final state = context.watch<AdminSkillReviewsCubit>().state;
    return AppRefreshView(
      onRefresh: () => cubit.load(quiet: true),
      child: switch (state.status) {
        LoadStatus.failure => AppErrorView(onRetry: cubit.load),
        LoadStatus.success => AdminSkillReviewsContent(
          header: header,
          state: state,
          onApprove: (s) => _approve(context, s),
          onDelete: (s) => _delete(context, s),
          onOpenStudent: (id) => context.push(AppRoutes.adminStudent(id)),
          onLoadMore: cubit.loadMore,
        ),
        _ => const AppLoadingView(),
      },
    );
  }
}

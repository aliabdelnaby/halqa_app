import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_confirm_dialog.dart';
import '../../../shared/widgets/app_flow_scaffold.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../data/admin_repository.dart';
import '../viewmodel/admin_announcement_cubit.dart';
import '../widgets/admin_announcement_form.dart';
import '../widgets/admin_announcement_log.dart';

/// «إرسال إعلان» فوق شريط التنقل، من الإعدادات: الفئة والعنوان والنص، ثم
/// تأكيد بعدد من سيصلهم، ثم رسالة النتيجة والرجوع. وتحته «الإعلانات السابقة».
class AdminAnnouncementScreen extends StatelessWidget {
  const AdminAnnouncementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AdminAnnouncementCubit(context.read<AdminRepository>())
            ..countAudience()
            ..loadLog(),
      child: const _AdminAnnouncementView(),
    );
  }
}

class _AdminAnnouncementView extends StatelessWidget {
  const _AdminAnnouncementView();

  Future<void> _send(BuildContext context, String title, String body) async {
    final l10n = context.l10n;
    final cubit = context.read<AdminAnnouncementCubit>();
    final count = cubit.state.audienceCount ?? 0;
    final confirmed = await showAppConfirmDialog(
      context,
      title: l10n.adminAnnouncementConfirmTitle,
      body: l10n.adminAnnouncementConfirmBody(count),
      cancelLabel: l10n.adminSuspendCancel,
      confirmLabel: l10n.adminAnnouncementSend,
    );
    if (!confirmed || !context.mounted) return;
    final sent = await cubit.send(title: title, body: body);
    if (!context.mounted) return;
    if (sent == null) {
      showAppSnackBar(context, l10n.adminActionFailed);
      return;
    }
    showAppSnackBar(context, l10n.adminAnnouncementSent(sent), success: true);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AdminAnnouncementCubit>();
    final state = context.watch<AdminAnnouncementCubit>().state;
    return AppFlowScaffold(
      title: context.l10n.adminAnnouncementTitle,
      onBack: context.pop,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.xxl,
        children: [
          AdminAnnouncementForm(
            state: state,
            onGender: cubit.selectGender,
            onStage: cubit.selectStage,
            onRetryCount: cubit.countAudience,
            onSend: (title, body) => _send(context, title, body),
          ),
          AdminAnnouncementLog(
            status: state.logStatus,
            log: state.log,
            onRetry: cubit.loadLog,
          ),
        ],
      ),
    );
  }
}

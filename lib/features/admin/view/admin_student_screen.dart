import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_refresh_view.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../data/admin_repository.dart';
import '../viewmodel/admin_student_cubit.dart';
import '../widgets/admin_grade_sheet.dart';
import '../widgets/admin_bio_clear.dart';
import '../widgets/admin_skill_delete.dart';
import '../widgets/admin_student_content.dart';
import '../widgets/admin_suspend_confirm.dart';

/// «بيانات الطالب» عند المدير فوق شريط التنقل: من قائمة الطلاب أو البلاغات
/// أو طلبات الدعم.
class AdminStudentScreen extends StatelessWidget {
  const AdminStudentScreen({super.key, required this.studentId});

  final String studentId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AdminStudentCubit(context.read<AdminRepository>(), studentId)..load(),
      child: const _AdminStudentView(),
    );
  }
}

class _AdminStudentView extends StatelessWidget {
  const _AdminStudentView();

  Future<void> _toggleSuspension(BuildContext context) async {
    final l10n = context.l10n;
    final cubit = context.read<AdminStudentCubit>();
    final student = cubit.state.details?.student;
    if (student == null) return;
    final confirmed = await confirmAdminSuspension(
      context,
      suspended: student.suspended,
      username: student.username,
    );
    if (!confirmed || !context.mounted) return;
    final done = await cubit.toggleSuspension();
    if (!context.mounted) return;
    showAppSnackBar(context, switch ((done, student.suspended)) {
      (false, _) => l10n.adminActionFailed,
      (true, true) => l10n.adminUnsuspendDone,
      (true, false) => l10n.adminSuspendDone,
    }, success: done);
  }

  Future<void> _editGrade(BuildContext context) async {
    final l10n = context.l10n;
    final cubit = context.read<AdminStudentCubit>();
    final student = cubit.state.details?.student;
    final choice = await showAdminGradeSheet(
      context,
      stage: student?.stage,
      grade: student?.grade,
    );
    if (choice == null) return;
    final done = await cubit.setGrade(choice.stage, choice.grade);
    if (!context.mounted) return;
    showAppSnackBar(
      context,
      done ? l10n.adminGradeDone : l10n.adminActionFailed,
      success: done,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AdminStudentCubit>();
    final state = context.watch<AdminStudentCubit>().state;
    final details = state.details;
    return Scaffold(
      body: Column(
        children: [
          AppTopBar(title: context.l10n.adminStudentTitle, onBack: context.pop),
          Expanded(
            child: AppRefreshView(
              onRefresh: () => cubit.load(quiet: true),
              child: switch ((state.status, details)) {
                (LoadStatus.failure, _) => AppErrorView(onRetry: cubit.load),
                (LoadStatus.success, final d?) => AdminStudentContent(
                  details: d,
                  isBusy: state.isBusy,
                  onEditGrade: () => _editGrade(context),
                  onToggleSuspension: () => _toggleSuspension(context),
                  onDeleteSkill: (s) => deleteAdminSkill(context, s),
                  onClearBio: () => clearAdminBio(context),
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

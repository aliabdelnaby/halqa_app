import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_icon_circle_button.dart';
import '../../auth/model/registration_model.dart';
import '../model/blocked_student_model.dart';
import '../viewmodel/student_safety_cubit.dart';
import 'block_student_sheet.dart';
import 'report_student_sheet.dart';

/// زر ⋮ في رأس صفحة الطالب بقائمة «إبلاغ» و«حظر». يحتاج [StudentSafetyCubit].
class StudentActionsMenu extends StatelessWidget {
  const StudentActionsMenu({
    super.key,
    required this.student,
    required this.gender,
  });

  final BlockedStudentModel student;
  final StudentGender gender;

  Future<void> _report(BuildContext context) async {
    final cubit = context.read<StudentSafetyCubit>();
    final report = await showReportStudentSheet(context, gender: gender);
    if (report != null && !cubit.isClosed) cubit.report(student.id, report);
  }

  Future<void> _block(BuildContext context) async {
    final cubit = context.read<StudentSafetyCubit>();
    final confirmed = await showBlockStudentSheet(
      context,
      gender: gender,
      username: student.username,
    );
    if (confirmed && !cubit.isClosed) cubit.block(student);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final danger = Theme.of(context).textTheme.bodyLarge
        ?.copyWith(color: colors.error);
    return MenuAnchor(
      menuChildren: [
        MenuItemButton(
          leadingIcon: Icon(Icons.flag, color: colors.error),
          onPressed: () => _report(context),
          child: Text(l10n.studentReportAction(gender.name)),
        ),
        MenuItemButton(
          leadingIcon: Icon(Icons.block, color: colors.error),
          onPressed: () => _block(context),
          child: Text(l10n.studentBlockAction, style: danger),
        ),
      ],
      builder: (context, controller, _) => AppIconCircleButton(
        icon: Icons.more_vert,
        tooltip: l10n.matchDetailsMoreTooltip,
        onPressed: () =>
            controller.isOpen ? controller.close() : controller.open(),
      ),
    );
  }
}

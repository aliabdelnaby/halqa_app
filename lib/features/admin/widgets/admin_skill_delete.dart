import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_confirm_dialog.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../model/admin_student_details_model.dart';
import '../viewmodel/admin_student_cubit.dart';

/// حذف مهارة مكتوبة من صفحة الطالب: تأكيد، ثم الحذف برسالته.
Future<void> deleteAdminSkill(
  BuildContext context,
  AdminStudentSkillModel skill,
) async {
  final l10n = context.l10n;
  final cubit = context.read<AdminStudentCubit>();
  final confirmed = await showAppConfirmDialog(
    context,
    title: l10n.adminSkillDeleteTitle,
    body: l10n.adminSkillDeleteBody(skill.title),
    cancelLabel: l10n.adminSuspendCancel,
    confirmLabel: l10n.adminSkillDeleteConfirm,
  );
  if (!confirmed || !context.mounted) return;
  final done = await cubit.deleteSkill(skill.id);
  if (!context.mounted) return;
  showAppSnackBar(
    context,
    done ? l10n.adminSkillDeleteDone : l10n.adminActionFailed,
    success: done,
  );
}

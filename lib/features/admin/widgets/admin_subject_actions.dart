import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_confirm_dialog.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../model/admin_subject_model.dart';
import '../viewmodel/admin_subjects_cubit.dart';
import '../viewmodel/admin_subjects_state.dart';
import 'admin_subject_sheet.dart';

/// إضافة مادة ([subject] null) أو تعديلها أو حذفها من لوحتها، برسالة النتيجة.
Future<void> editAdminSubject(
  BuildContext context, [
  AdminSubjectModel? subject,
]) async {
  final l10n = context.l10n;
  final cubit = context.read<AdminSubjectsCubit>();
  final result = await showAdminSubjectSheet(context, subject: subject);
  if (result == null || !context.mounted) return;
  if (result.delete && subject != null) {
    return _delete(context, cubit, subject);
  }
  final draft = result.draft;
  if (draft == null) return;
  final done = await cubit.save(draft);
  if (!context.mounted) return;
  showAppSnackBar(
    context,
    done ? l10n.adminSubjectSaved : l10n.adminActionFailed,
    success: done,
  );
}

/// تأكيد ثم حذف. المادة التي في مهارات طالب يرفضها الخادم، فتُقترح إيقافها.
Future<void> _delete(
  BuildContext context,
  AdminSubjectsCubit cubit,
  AdminSubjectModel subject,
) async {
  final l10n = context.l10n;
  final confirmed = await showAppConfirmDialog(
    context,
    title: l10n.adminSubjectDeleteTitle,
    body: l10n.adminSubjectDeleteBody(subject.title),
    cancelLabel: l10n.adminSuspendCancel,
    confirmLabel: l10n.adminSubjectDeleteConfirm,
  );
  if (!confirmed || !context.mounted) return;
  final result = await cubit.delete(subject);
  if (!context.mounted) return;
  showAppSnackBar(context, switch (result) {
    AdminSubjectDeleteResult.done => l10n.adminSubjectDeleteDone,
    AdminSubjectDeleteResult.inUse => l10n.adminSubjectInUse,
    AdminSubjectDeleteResult.failed => l10n.adminActionFailed,
  }, success: result == AdminSubjectDeleteResult.done);
}

/// المفتاح: النجاح ظاهر فيه نفسه، فالرسالة للفشل فقط.
Future<void> setAdminSubjectActive(
  BuildContext context,
  AdminSubjectModel subject,
  bool active,
) async {
  final failed = context.l10n.adminActionFailed;
  final done = await context.read<AdminSubjectsCubit>().setActive(
    subject,
    active,
  );
  if (!done && context.mounted) showAppSnackBar(context, failed);
}

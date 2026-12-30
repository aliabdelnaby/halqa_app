import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_confirm_dialog.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../viewmodel/admin_student_cubit.dart';

/// مسح نبذة الطالب: تأكيد، ثم المسح برسالته.
Future<void> clearAdminBio(BuildContext context) async {
  final l10n = context.l10n;
  final cubit = context.read<AdminStudentCubit>();
  final confirmed = await showAppConfirmDialog(
    context,
    title: l10n.adminBioClearTitle,
    body: l10n.adminBioClearBody,
    cancelLabel: l10n.adminSuspendCancel,
    confirmLabel: l10n.adminBioClearConfirm,
  );
  if (!confirmed || !context.mounted) return;
  final done = await cubit.clearBio();
  if (!context.mounted) return;
  showAppSnackBar(
    context,
    done ? l10n.adminBioClearDone : l10n.adminActionFailed,
    success: done,
  );
}

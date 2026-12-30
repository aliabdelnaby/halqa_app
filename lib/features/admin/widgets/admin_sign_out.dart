import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_confirm_dialog.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../viewmodel/admin_session_cubit.dart';

/// يسأل قبل خروج المدير (من الرئيسية أو الإعدادات)، والهيكل ينتقل للبوابة.
Future<void> confirmAdminSignOut(BuildContext context) async {
  final l10n = context.l10n;
  final cubit = context.read<AdminSessionCubit>();
  if (cubit.state.isSigningOut) return;
  final confirmed = await showAppConfirmDialog(
    context,
    title: l10n.adminSignOutTitle,
    body: l10n.adminSignOutBody,
    cancelLabel: l10n.adminSuspendCancel,
    confirmLabel: l10n.signOut,
  );
  if (!confirmed || !context.mounted) return;
  final done = await cubit.signOut();
  if (!done && context.mounted) {
    showAppSnackBar(context, l10n.adminActionFailed);
  }
}

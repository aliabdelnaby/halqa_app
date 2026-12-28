import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_confirm_dialog.dart';

/// تأكيد حذف الحساب قبل تنفيذه لأنه لا يمكن التراجع عنه. يرجع true عند التأكيد.
Future<bool> showDeleteAccountDialog(BuildContext context) {
  final l10n = context.l10n;
  return showAppConfirmDialog(
    context,
    title: l10n.deleteAccountConfirmTitle,
    body: l10n.deleteAccountConfirmBody,
    cancelLabel: l10n.deleteAccountCancel,
    confirmLabel: l10n.deleteAccountConfirm,
  );
}

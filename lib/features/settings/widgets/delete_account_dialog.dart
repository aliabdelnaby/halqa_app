import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';

/// تأكيد حذف الحساب قبل تنفيذه لأنه لا يمكن التراجع عنه. يرجع true عند التأكيد.
Future<bool> showDeleteAccountDialog(BuildContext context) async {
  final l10n = context.l10n;
  final colors = Theme.of(context).colorScheme;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.deleteAccountConfirmTitle),
      content: Text(l10n.deleteAccountConfirmBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(l10n.deleteAccountCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          style: FilledButton.styleFrom(
            backgroundColor: colors.error,
            foregroundColor: colors.onError,
          ),
          child: Text(l10n.deleteAccountConfirm),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}

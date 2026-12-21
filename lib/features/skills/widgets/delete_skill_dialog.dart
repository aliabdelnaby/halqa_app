import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';

/// تأكيد حذف مهارة قبل تنفيذه. يرجع true عند التأكيد.
Future<bool> showDeleteSkillDialog(BuildContext context, String skill) async {
  final l10n = context.l10n;
  final colors = Theme.of(context).colorScheme;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.skillDeleteConfirmTitle),
      content: Text(l10n.skillDeleteConfirmBody(skill)),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(l10n.skillDeleteCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          style: FilledButton.styleFrom(
            backgroundColor: colors.error,
            foregroundColor: colors.onError,
          ),
          child: Text(l10n.skillFormDelete),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}

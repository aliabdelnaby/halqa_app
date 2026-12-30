import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';

/// «إيقاف الحساب» أحمر ممتلئ، أو «إلغاء الإيقاف» تركوازي محدد للموقوف.
class AdminSuspendButton extends StatelessWidget {
  const AdminSuspendButton({
    super.key,
    required this.suspended,
    required this.onPressed,
  });

  final bool suspended;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    if (suspended) {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.secondary,
          side: BorderSide(color: colors.secondary),
        ),
        child: Text(l10n.adminReportUnsuspend, textAlign: TextAlign.center),
      );
    }
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: colors.error,
        foregroundColor: colors.onError,
      ),
      child: Text(l10n.adminReportSuspend, textAlign: TextAlign.center),
    );
  }
}

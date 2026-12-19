import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';

/// أسفل بطاقة رمز التسجيل: سطر إعادة الإرسال، ثم رابط تغيير الوسيلة في المنتصف.
class RegisterOtpLinks extends StatelessWidget {
  const RegisterOtpLinks({
    super.key,
    required this.onResend,
    required this.onChangeContact,
  });

  /// null أثناء إعادة الإرسال.
  final VoidCallback? onResend;
  final VoidCallback onChangeContact;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final style = Theme.of(context).textTheme.labelLarge;
    final compact = TextButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      visualDensity: VisualDensity.compact,
    );
    return Column(
      children: [
        // Wrap حتى ينزل الرابط لسطر جديد إن ضاق العرض.
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              l10n.resendAvailableNote,
              style: style?.copyWith(color: colors.onSurfaceVariant),
            ),
            TextButton(
              onPressed: onResend,
              style: compact.copyWith(
                foregroundColor: WidgetStatePropertyAll(colors.secondary),
              ),
              child: Text(l10n.recoveryResendCode, style: style),
            ),
          ],
        ),
        TextButton(
          onPressed: onChangeContact,
          style: compact.copyWith(
            foregroundColor: WidgetStatePropertyAll(colors.primary),
          ),
          child: Text(
            l10n.changeContactLink,
            textAlign: TextAlign.center,
            style: style?.copyWith(
              decoration: TextDecoration.underline,
              decorationColor: colors.primary,
            ),
          ),
        ),
      ],
    );
  }
}

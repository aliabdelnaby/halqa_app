import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';

/// رابطا أسفل بطاقة الرمز: تغيير الوسيلة في البداية، وإعادة الإرسال في النهاية.
class RecoveryOtpLinks extends StatelessWidget {
  const RecoveryOtpLinks({
    super.key,
    required this.onChangeMethod,
    required this.onResend,
    this.changeLabel,
  });

  final VoidCallback onChangeMethod;

  /// null أثناء إعادة الإرسال.
  final VoidCallback? onResend;

  /// نص الرابط الأول، والافتراضي «تغيير وسيلة الاستعادة».
  final String? changeLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final style = Theme.of(context).textTheme.labelLarge;
    final compact = TextButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      visualDensity: VisualDensity.compact,
    );
    // Wrap حتى ينزل الرابط الثاني لسطر جديد إن ضاق العرض.
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        TextButton(
          onPressed: onChangeMethod,
          style: compact.copyWith(
            foregroundColor: WidgetStatePropertyAll(colors.primary),
          ),
          child: Text(
            changeLabel ?? l10n.recoveryChangeMethod,
            style: style?.copyWith(
              decoration: TextDecoration.underline,
              decorationColor: colors.primary,
            ),
          ),
        ),
        TextButton(
          onPressed: onResend,
          style: compact.copyWith(
            foregroundColor: WidgetStatePropertyAll(colors.secondary),
          ),
          child: Text(l10n.recoveryResendCode, style: style),
        ),
      ],
    );
  }
}

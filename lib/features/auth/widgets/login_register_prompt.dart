import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';

/// «ليس لديك حساب؟ إنشاء حساب جديد» أسفل نموذج الدخول.
class LoginRegisterPrompt extends StatelessWidget {
  const LoginRegisterPrompt({super.key, required this.onRegister});

  final VoidCallback onRegister;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    // Wrap حتى ينزل الرابط لسطر جديد إن ضاق العرض بدل التجاوز.
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: AppSpacing.xs,
      children: [
        Text(
          l10n.loginNoAccount,
          style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
        TextButton(
          onPressed: onRegister,
          style: TextButton.styleFrom(
            foregroundColor: colors.secondary,
            visualDensity: VisualDensity.compact,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
          ),
          child: Text(l10n.loginCreateAccountLink, style: text.labelLarge),
        ),
      ],
    );
  }
}

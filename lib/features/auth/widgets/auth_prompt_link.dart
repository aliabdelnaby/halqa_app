import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';

/// سؤال ورابط بجانبه أسفل النماذج: «ليس لديك حساب؟ إنشاء حساب جديد».
class AuthPromptLink extends StatelessWidget {
  const AuthPromptLink({
    super.key,
    required this.question,
    required this.actionLabel,
    required this.onPressed,
  });

  final String question;
  final String actionLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    // Wrap حتى ينزل الرابط لسطر جديد إن ضاق العرض بدل التجاوز.
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: AppSpacing.xs,
      children: [
        Text(
          question,
          style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
        TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            foregroundColor: colors.secondary,
            visualDensity: VisualDensity.compact,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
          ),
          child: Text(actionLabel, style: text.labelLarge),
        ),
      ],
    );
  }
}

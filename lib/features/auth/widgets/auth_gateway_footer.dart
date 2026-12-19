import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';

/// أسفل بوابة الدخول: سطر تعريفي بأيقونة درع، ورابط الشروط وسياسات الأمان.
class AuthGatewayFooter extends StatelessWidget {
  const AuthGatewayFooter({super.key, required this.onTermsPressed});

  final VoidCallback onTermsPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: AppSpacing.xs,
          children: [
            Icon(
              Icons.verified_user,
              size: AppSizes.iconSm,
              color: colors.secondary,
            ),
            Flexible(
              child: Text(
                l10n.authGatewayFooter,
                textAlign: TextAlign.center,
                style: text.labelMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
        TextButton(
          onPressed: onTermsPressed,
          style: TextButton.styleFrom(
            foregroundColor: colors.secondary,
            visualDensity: VisualDensity.compact,
          ),
          child: Text(
            l10n.termsAndSafetyLink,
            textAlign: TextAlign.center,
            style: text.labelMedium?.copyWith(
              decoration: TextDecoration.underline,
              decorationColor: colors.secondary,
            ),
          ),
        ),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_trust_note.dart';

/// أسفل بوابة الدخول: سطر تعريفي بأيقونة درع، ورابط الشروط وسياسات الأمان.
class AuthGatewayFooter extends StatelessWidget {
  const AuthGatewayFooter({super.key, required this.onTermsPressed});

  final VoidCallback onTermsPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppTrustNote(text: l10n.authGatewayFooter),
        TextButton(
          onPressed: onTermsPressed,
          style: TextButton.styleFrom(
            foregroundColor: colors.secondary,
            visualDensity: VisualDensity.compact,
          ),
          child: Text(
            l10n.termsAndSafetyLink,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              decoration: TextDecoration.underline,
              decorationColor: colors.secondary,
            ),
          ),
        ),
      ],
    );
  }
}

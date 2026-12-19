import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';

/// عنوان شاشة الدخول ووصفها.
class LoginIntro extends StatelessWidget {
  const LoginIntro({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Column(
      spacing: AppSpacing.xs,
      children: [
        Text(
          l10n.loginTitle,
          textAlign: TextAlign.center,
          style: text.displayMedium?.copyWith(color: colors.onSurface),
        ),
        Text(
          l10n.loginSubtitle,
          textAlign: TextAlign.center,
          style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
      ],
    );
  }
}

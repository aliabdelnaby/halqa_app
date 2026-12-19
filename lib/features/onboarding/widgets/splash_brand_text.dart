import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';

/// اسم التطبيق والاسم اللاتيني والشعار النصي تحت الشعار.
class SplashBrandText extends StatelessWidget {
  const SplashBrandText({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.appTitle,
          style: text.displayLarge?.copyWith(color: colors.primary),
        ),
        const SizedBox(height: 4),
        // في Figma: IBM SemiBold 16/24 مع letterSpacing 0.4 (الوحيد في التصميم).
        Text(
          l10n.brandSubtitle,
          textDirection: TextDirection.ltr,
          style: text.bodyLarge?.copyWith(
            color: colors.secondary,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.4,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          l10n.splashTagline,
          textAlign: TextAlign.center,
          style: text.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
        ),
      ],
    );
  }
}

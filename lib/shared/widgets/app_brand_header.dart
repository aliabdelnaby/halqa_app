import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/l10n_extension.dart';
import 'app_logo_badge.dart';
import 'app_marquee_text.dart';

/// هوية التطبيق في رأس الصفحات: شارة الشعار، وبجانبها «حلقة» والاسم اللاتيني.
/// مع [subtitle] يظهر سطر آخر باهت بدل الاسم اللاتيني (رأس التبويبات).
class AppBrandHeader extends StatelessWidget {
  const AppBrandHeader({super.key, this.subtitle});

  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.sm,
      children: [
        const AppLogoBadge(),
        // Flexible حتى يتقلّص الاسم في الشاشات الضيقة بدل التجاوز.
        Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.xs,
            children: [
              Text(
                l10n.appTitle,
                style: AppTextStyles.brandWordmark.copyWith(
                  color: colors.primary,
                ),
              ),
              if (subtitle case final line?)
                AppMarqueeText(
                  line,
                  style: text.labelLarge?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                )
              else
                AppMarqueeText(
                  l10n.brandSubtitle,
                  textDirection: TextDirection.ltr,
                  style: text.labelLarge?.copyWith(color: colors.secondary),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

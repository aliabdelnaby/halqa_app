import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_extra_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';

/// بطاقة معلومات بتدرّج الهوية: أيقونة في مربع شفاف، وبجانبها عنوان ووصف.
class AppGradientInfoCard extends StatelessWidget {
  const AppGradientInfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
  });

  // مربع الأيقونة في التصميم.
  static const double _iconBox = 44;

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final onCard = context.extraColors.onBrandGradient;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        gradient: context.extraColors.brandGradient,
        borderRadius: AppRadius.cardAll,
        boxShadow: AppShadows.md(colors.shadow),
      ),
      child: Row(
        spacing: AppSpacing.lg,
        children: [
          Container(
            width: _iconBox,
            height: _iconBox,
            decoration: BoxDecoration(
              // مربع أبيض شفاف فوق التدرّج كما في التصميم.
              color: onCard.withValues(alpha: 0.2),
              borderRadius: AppRadius.inputAll,
            ),
            child: Icon(
              icon,
              size: AppSizes.iconLg,
              color: context.extraColors.turquoiseBright,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                Text(title, style: text.titleLarge?.copyWith(color: onCard)),
                Text(
                  body,
                  style: text.bodySmall?.copyWith(
                    color: onCard.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

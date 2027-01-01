import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';

/// رقم ووصفه داخل البطاقة المتدرجة، فوق طبقة شفافة.
class AchievementsStatTile extends StatelessWidget {
  const AchievementsStatTile({
    super.key,
    required this.value,
    required this.label,
  });

  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final onCard = context.extraColors.onBrandGradient;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: onCard.withValues(alpha: 0.1),
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: AppSpacing.xs,
        children: [
          Text(
            '$value',
            style: text.headlineSmall?.copyWith(
              color: onCard,
              fontFeatures: AppTextStyles.monoSmall.fontFeatures,
            ),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: text.bodySmall?.copyWith(color: onCard),
          ),
        ],
      ),
    );
  }
}

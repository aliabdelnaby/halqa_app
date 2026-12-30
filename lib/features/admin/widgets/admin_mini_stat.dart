import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/app_card.dart';

/// رقم صغير في بيانات الطالب: القيمة ووصفها في المنتصف، بالأحمر مع [alert].
class AdminMiniStat extends StatelessWidget {
  const AdminMiniStat({
    super.key,
    required this.value,
    required this.label,
    this.alert = false,
  });

  final String value;
  final String label;
  final bool alert;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final color = alert ? colors.error : null;
    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.lg,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: AppSpacing.xs,
        children: [
          Text(
            value,
            style: text.titleLarge?.copyWith(
              color: color ?? colors.onSurface,
              fontFeatures: AppTextStyles.monoSmall.fontFeatures,
            ),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: text.bodySmall?.copyWith(
              color: color ?? colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

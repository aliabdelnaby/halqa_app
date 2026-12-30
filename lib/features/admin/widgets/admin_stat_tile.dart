import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/app_card.dart';

/// رقم في رئيسية المدير: أيقونة، والرقم، ووصفه. [onTap] يفتح قسمه إن وُجد.
class AdminStatTile extends StatelessWidget {
  const AdminStatTile({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    this.highlight = false,
    this.onTap,
  });

  final IconData icon;
  final int value;
  final String label;

  /// رقم ينتظر عملاً من المدير (بلاغات مفتوحة) فيظهر بلون التنبيه.
  final bool highlight;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final accent = highlight && value > 0 ? colors.error : colors.primary;
    return AppCard(
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.cardAll,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.xs,
            children: [
              Icon(icon, size: AppSizes.iconMd, color: accent),
              Text(
                '$value',
                style: text.headlineMedium?.copyWith(
                  color: accent,
                  fontFeatures: AppTextStyles.monoSmall.fontFeatures,
                ),
              ),
              Text(
                label,
                style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

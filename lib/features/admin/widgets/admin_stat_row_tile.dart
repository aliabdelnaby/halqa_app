import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/app_card.dart';
import 'admin_stat_icon.dart';

/// رقم بعرض كامل بسهم يفتح قائمته (مثل «حسابات موقوفة»).
class AdminStatRowTile extends StatelessWidget {
  const AdminStatRowTile({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    required this.onTap,
    this.tone = AdminStatTone.error,
  });

  final IconData icon;
  final int value;
  final String label;
  final VoidCallback onTap;
  final AdminStatTone tone;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return AppCard(
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.cardAll,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            spacing: AppSpacing.md,
            children: [
              AdminStatIcon(icon: icon, tone: tone),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$value',
                      style: text.titleLarge?.copyWith(
                        color: colors.onSurface,
                        fontFeatures: AppTextStyles.monoSmall.fontFeatures,
                      ),
                    ),
                    Text(
                      label,
                      style: text.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                size: AppSizes.iconLg,
                color: colors.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

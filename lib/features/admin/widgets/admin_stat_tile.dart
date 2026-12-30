import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/app_card.dart';
import 'admin_stat_icon.dart';

/// رقم في رئيسية المدير: أيقونة في دائرة، والرقم، ووصفه. مع [alert] ورقم
/// أكبر من صفر يظهر بالأحمر بنقطة في الزاوية (ينتظر عملاً من المدير).
class AdminStatTile extends StatelessWidget {
  const AdminStatTile({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    this.tone = AdminStatTone.purple,
    this.alert = false,
    this.onTap,
  });

  final IconData icon;
  final int value;
  final String label;
  final AdminStatTone tone;
  final bool alert;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final alerting = alert && value > 0;
    return AppCard(
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.cardAll,
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.sm,
                children: [
                  AdminStatIcon(
                    icon: icon,
                    tone: alerting ? AdminStatTone.error : tone,
                  ),
                  Text(
                    '$value',
                    style: text.headlineMedium?.copyWith(
                      color: alerting ? colors.error : colors.onSurface,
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
            if (alerting)
              PositionedDirectional(
                top: AppSpacing.md,
                end: AppSpacing.md,
                child: Container(
                  width: AppSizes.badgeDot,
                  height: AppSizes.badgeDot,
                  decoration: BoxDecoration(
                    color: colors.error,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

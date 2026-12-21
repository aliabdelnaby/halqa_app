import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../auth/model/registration_model.dart';
import '../model/achievement_badge_model.dart';
import 'achievement_badge_text.dart';

/// بطاقة وسام: المكتسب أبيض بحدود تركوازية وأيقونته الملوّنة، والمقفول
/// بنفسجي فاتح بقفل وتقدّمه إن وُجد. مع [showEarnedChip] يظهر وسم «مكتسب».
class AchievementBadgeCard extends StatelessWidget {
  const AchievementBadgeCard({
    super.key,
    required this.badge,
    required this.gender,
    this.showEarnedChip = false,
  });

  final AchievementBadgeModel badge;
  final StudentGender gender;
  final bool showEarnedChip;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final text = Theme.of(context).textTheme;
    final earned = badge.isEarned;
    final kind = badge.badge;
    final (iconBox, iconColor) = !earned
        ? (colors.surfaceContainer, colors.onSurfaceVariant)
        : switch (kind.tone) {
            BadgeIconTone.purple => (colors.surfaceContainer, colors.primary),
            BadgeIconTone.teal => (extra.turquoiseSoft, colors.secondary),
            BadgeIconTone.warning => (extra.warningContainer, extra.warning),
          };
    return Semantics(
      label: earned ? l10n.badgeEarned : l10n.badgeLocked,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: earned ? colors.surfaceContainerLowest : extra.purpleSoft,
          borderRadius: AppRadius.cardAll,
          border: Border.all(
            color: earned ? colors.secondary : colors.surfaceContainerHigh,
          ),
          boxShadow: earned ? AppShadows.md(colors.shadow) : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.sm,
          children: [
            Container(
              width: AppSizes.featureIconBox,
              height: AppSizes.featureIconBox,
              decoration: BoxDecoration(
                color: iconBox,
                borderRadius: AppRadius.buttonAll,
              ),
              child: Icon(
                earned ? kind.icon : Icons.lock,
                size: AppSizes.iconMd,
                color: iconColor,
              ),
            ),
            Text(
              kind.title(l10n, gender),
              style: text.titleMedium?.copyWith(color: colors.onSurface),
            ),
            Text(
              kind.body(l10n, gender, target: badge.target),
              style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
            if (!earned && badge.progress != null && badge.target != null)
              Text(
                l10n.badgeProgress(badge.progress!, badge.target!),
                style: text.labelLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            if (earned && showEarnedChip)
              AppStatusChip(label: l10n.badgeEarned, tone: AppChipTone.teal),
          ],
        ),
      ),
    );
  }
}

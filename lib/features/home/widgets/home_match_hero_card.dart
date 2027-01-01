import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';

/// بطاقة التطابق البارزة بتدرّج الهوية: وسم التطابق الذكي، وعدد الفرص،
/// وزر اكتشاف فرص التبادل.
class HomeMatchHeroCard extends StatelessWidget {
  const HomeMatchHeroCard({
    super.key,
    required this.gender,
    required this.opportunitiesCount,
    required this.onDiscover,
  });

  // شفافية خلفية الوسم فوق التدرّج في التصميم.
  static const double _badgeAlpha = 0.15;

  /// العنوان يخاطب الطالب حسب جنسه («معكِ» أو «معك»).
  final StudentGender gender;
  final int opportunitiesCount;
  final VoidCallback onDiscover;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      decoration: BoxDecoration(
        gradient: extra.brandGradient,
        borderRadius: AppRadius.cardAll,
        boxShadow: AppShadows.md(colors.shadow),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          // الوسم والعدد يتقاسمان العرض ويلتفّان بدل التجاوز في الشاشات الضيقة.
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: AppSpacing.sm,
            children: [
              Flexible(
                flex: 2,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: context.extraColors.onBrandGradient.withValues(alpha: _badgeAlpha),
                    borderRadius: AppRadius.pillAll,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: AppSpacing.xs,
                    children: [
                      Icon(
                        Icons.auto_awesome,
                        size: AppSizes.iconSm,
                        color: extra.turquoiseBright,
                      ),
                      Flexible(
                        child: Text(
                          l10n.homeSmartMatchBadge,
                          style: text.labelLarge?.copyWith(
                            color: context.extraColors.onBrandGradient,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Flexible(
                child: Text(
                  l10n.homeOpportunities(opportunitiesCount),
                  textAlign: TextAlign.end,
                  style: text.labelLarge?.copyWith(color: context.extraColors.onBrandGradient),
                ),
              ),
            ],
          ),
          Text(
            l10n.homeHeroTitle(gender.name),
            style: text.headlineMedium?.copyWith(color: context.extraColors.onBrandGradient),
          ),
          Text(
            l10n.homeHeroBody,
            style: text.bodyMedium?.copyWith(color: context.extraColors.onBrandGradient),
          ),
          const SizedBox(height: AppSpacing.xs),
          FilledButton.icon(
            onPressed: onDiscover,
            style: FilledButton.styleFrom(
              backgroundColor: colors.surfaceContainerLowest,
              foregroundColor: colors.primary,
              iconColor: colors.secondary,
            ),
            icon: const Icon(Icons.explore, size: AppSizes.iconMd),
            label: Text(l10n.homeDiscoverButton, textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}

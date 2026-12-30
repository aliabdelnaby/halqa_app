import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';
import '../../../shared/widgets/app_trailing_row.dart';

/// بطاقة «التطابقات الذكية» بتدرّج الهوية. مع القائمة يظهر رابط «كيف نحسب؟»
/// وتنبيه المرحلة والفارق العمري.
class MatchesHeroCard extends StatelessWidget {
  const MatchesHeroCard({super.key, required this.gender, this.onHowItWorks});

  final StudentGender gender;

  /// null يخفي الرابط والتنبيه (في حالات الفراغ).
  final VoidCallback? onHowItWorks;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final onCard = colors.onPrimary;
    // طبقة داكنة شفافة فوق التدرّج للوسم والتنبيه كما في التصميم.
    final dim = colors.onSurface.withValues(alpha: 0.35);
    final bright = context.extraColors.turquoiseBright;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        gradient: context.extraColors.brandGradient,
        borderRadius: AppRadius.cardAll,
        boxShadow: AppShadows.md(colors.shadow),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.md,
        children: [
          Row(
            spacing: AppSpacing.sm,
            children: [
              Icon(Icons.auto_awesome, size: AppSizes.iconLg, color: bright),
              Expanded(
                child: AppTrailingRow(
                  leading: Text(
                    l10n.matchesHeroTitle,
                    style: text.headlineSmall?.copyWith(color: onCard),
                  ),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: dim,
                      borderRadius: AppRadius.pillAll,
                    ),
                    child: Text(
                      l10n.matchesHeroBadge,
                      maxLines: 2,
                      style: text.labelMedium?.copyWith(color: onCard),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Text(
            l10n.matchesHeroSubtitle(gender.name),
            style: text.bodySmall?.copyWith(
              color: onCard.withValues(alpha: 0.9),
            ),
          ),
          if (onHowItWorks case final onTap?) ...[
            Semantics(
              button: true,
              child: InkWell(
                onTap: onTap,
                borderRadius: AppRadius.inputAll,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                  child: Text(
                    l10n.matchesHowLink,
                    style: text.labelLarge?.copyWith(
                      color: onCard,
                      decoration: TextDecoration.underline,
                      decorationColor: onCard,
                    ),
                  ),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: dim,
                borderRadius: AppRadius.buttonAll,
              ),
              child: Row(
                spacing: AppSpacing.sm,
                children: [
                  Icon(
                    Icons.verified_user,
                    size: AppSizes.iconMd,
                    color: bright,
                  ),
                  Expanded(
                    child: Text(
                      l10n.matchesSafetyNote(gender.name),
                      style: text.bodySmall?.copyWith(color: onCard),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

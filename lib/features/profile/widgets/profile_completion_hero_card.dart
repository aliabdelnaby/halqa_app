import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';

/// بطاقة النسبة بتدرّج الهوية: حلقة النسبة قبل الاكتمال، والوسام عنده،
/// وشريط التقدم تحتها.
class ProfileCompletionHeroCard extends StatelessWidget {
  const ProfileCompletionHeroCard({
    super.key,
    required this.percent,
    required this.gender,
  });

  final int percent;
  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final onCard = context.extraColors.onBrandGradient;
    final dim = onCard.withValues(alpha: 0.25);
    final done = percent >= 100;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      decoration: BoxDecoration(
        gradient: context.extraColors.brandGradient,
        borderRadius: AppRadius.cardAll,
        boxShadow: AppShadows.md(colors.shadow),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Row(
            spacing: AppSpacing.lg,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.xs,
                  children: [
                    Text(
                      done
                          ? l10n.profileCompletionDoneTitle
                          : l10n.profileCompletionPercentTitle(percent),
                      style: text.titleLarge?.copyWith(color: onCard),
                    ),
                    Text(
                      done
                          ? l10n.profileCompletionDoneBody(gender.name)
                          : l10n.profileCompletionPercentBody,
                      style: text.bodyMedium?.copyWith(color: onCard),
                    ),
                  ],
                ),
              ),
              _Badge(percent: percent, done: done, dim: dim),
            ],
          ),
          ClipRRect(
            borderRadius: AppRadius.pillAll,
            child: LinearProgressIndicator(
              value: percent / 100,
              minHeight: AppSizes.progressBar,
              color: onCard,
              backgroundColor: dim,
            ),
          ),
        ],
      ),
    );
  }
}

/// حلقة النسبة، أو دائرة الوسام عند الاكتمال.
class _Badge extends StatelessWidget {
  const _Badge({required this.percent, required this.done, required this.dim});

  final int percent;
  final bool done;
  final Color dim;

  @override
  Widget build(BuildContext context) {
    final onCard = context.extraColors.onBrandGradient;
    return SizedBox.square(
      dimension: AppSizes.completionRing,
      child: done
          ? DecoratedBox(
              decoration: BoxDecoration(color: dim, shape: BoxShape.circle),
              child: Icon(Icons.verified, size: AppSizes.iconLg, color: onCard),
            )
          : Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: percent / 100,
                  strokeWidth: AppSizes.completionRingStroke,
                  color: onCard,
                  backgroundColor: dim,
                ),
                // FittedBox حتى يبقى الرقم داخل الحلقة مع تكبير الخط.
                Padding(
                  padding: const EdgeInsets.all(
                    AppSizes.completionRingStroke * 2,
                  ),
                  child: FittedBox(
                    child: Text(
                      context.l10n.profileCompletionPercent(percent),
                      style: Theme.of(context).textTheme.labelLarge
                          ?.copyWith(color: onCard),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

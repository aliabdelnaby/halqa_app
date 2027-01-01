import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/rating_text.dart';
import '../../auth/model/registration_model.dart';
import '../model/achievements_model.dart';
import 'achievements_stat_tile.dart';
import 'monthly_goal_progress.dart';
import '../../../shared/widgets/app_trailing_row.dart';

/// بطاقة «إنجازاتي والتقدم» بتدرّج الهوية: النقاط (تفتح سجلها)، والتقييم،
/// والأرقام الثلاثة، والهدف الشهري.
class AchievementsHeroCard extends StatelessWidget {
  const AchievementsHeroCard({
    super.key,
    required this.achievements,
    required this.gender,
    required this.onPoints,
    required this.onEditGoal,
  });

  final AchievementsModel achievements;
  final StudentGender gender;
  final VoidCallback onPoints;
  final VoidCallback onEditGoal;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final onCard = context.extraColors.onBrandGradient;
    final a = achievements;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.sm,
            children: [
              Expanded(
                child: AppTrailingRow(
                  alignment: TableCellVerticalAlignment.top,
                  leading: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.xs,
                    children: [
                      Text(
                        l10n.achievementsTitle,
                        style: text.headlineSmall?.copyWith(color: onCard),
                      ),
                      Row(
                        spacing: AppSpacing.xs,
                        children: [
                          Icon(
                            Icons.star,
                            size: AppSizes.iconSm,
                            color: context.extraColors.turquoiseBright,
                          ),
                          Flexible(
                            child: Text(
                              l10n.achievementsRating(
                                context.ratingText(a.rating),
                              ),
                              style: text.labelLarge?.copyWith(color: onCard),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  trailing: _PointsChip(points: a.totalPoints, onTap: onPoints),
                ),
              ),
            ],
          ),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.sm,
              children: [
                for (final (value, label) in [
                  (a.exchanges.length, l10n.achievementsExchangesStat),
                  (a.learnedSkills.length, l10n.achievementsLearnedStat),
                  (a.taughtSkills.length, l10n.achievementsTaughtStat),
                ])
                  Expanded(
                    child: AchievementsStatTile(value: value, label: label),
                  ),
              ],
            ),
          ),
          MonthlyGoalProgress(
            done: a.completedInMonthOf(DateTime.now()),
            goal: a.monthlyGoal,
            gender: gender,
            onEdit: onEditGoal,
          ),
        ],
      ),
    );
  }
}

/// كبسولة النقاط فوق التدرّج، تفتح سجل النقاط.
class _PointsChip extends StatelessWidget {
  const _PointsChip({required this.points, required this.onTap});

  final int points;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final onCard = context.extraColors.onBrandGradient;
    return Material(
      color: onCard.withValues(alpha: 0.15),
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.xs,
          ),
          child: Text(
            context.l10n.achievementsPoints(points),
            maxLines: 2,
            style: Theme.of(context).textTheme.labelLarge
                ?.copyWith(color: onCard),
          ),
        ),
      ),
    );
  }
}

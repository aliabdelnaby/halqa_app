import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../auth/model/registration_model.dart';
import '../model/match_details_model.dart';
import '../model/match_factor.dart';
import 'match_score_bar.dart';

/// «تحليل نسبة التوافق»: نصيب كل عامل من وزنه. للعرض فقط (نموذج مرجعي).
class MatchScoreBreakdownCard extends StatelessWidget {
  const MatchScoreBreakdownCard({
    super.key,
    required this.details,
    required this.gender,
  });

  final MatchDetailsModel details;
  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final names = {
      MatchFactor.skills: l10n.matchFactorSkills,
      MatchFactor.mutual: l10n.matchFactorMutual,
      MatchFactor.level: l10n.matchFactorLevel,
    };
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              Text(
                l10n.matchDetailsBreakdownTitle(details.match.score),
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(color: colors.onSurface),
              ),
              AppStatusChip(
                label: l10n.matchesHeroBadge,
                tone: AppChipTone.teal,
              ),
            ],
          ),
          for (final factor in MatchFactor.values)
            MatchScoreBar(
              label: l10n.matchDetailsFactorLabel(
                names[factor]!,
                factor.weight,
              ),
              value: details.scoreOf(factor),
              max: factor.weight,
              // التبادل المتبادل بالتركوازي كما في التصميم.
              color: factor == MatchFactor.mutual
                  ? colors.secondary
                  : colors.primary,
              note: factor == MatchFactor.mutual && details.scoreOf(factor) == 0
                  ? l10n.matchDetailsNoMutualNote(gender.name)
                  : null,
            ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../auth/model/registration_model.dart';
import '../../skills/widgets/skill_level_text.dart';
import '../model/match_details_model.dart';
import 'match_skill_tile.dart';

/// ملخص المهارات: مربعان متجاوران للمتبادل، ومربع واحد للأحادي.
class MatchSkillsSummaryCard extends StatelessWidget {
  const MatchSkillsSummaryCard({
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
    final match = details.match;
    final g = gender.name;
    final learnTile = MatchSkillTile(
      caption: l10n.matchDetailsPeerTeachesTile(g),
      skill: match.reasonLearn,
      level: l10n.matchDetailsLevel(match.teachLevel.label(l10n)),
      teal: true,
    );
    final teachTile = switch ((details.youTeach, details.youTeachLevel)) {
      (final skill?, final level?) when match.isMutual => MatchSkillTile(
        caption: l10n.matchDetailsYouTeachTile(g),
        skill: skill,
        level: l10n.matchDetailsYourLevel(level.label(l10n)),
      ),
      _ => null,
    };
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Text(
            teachTile == null
                ? l10n.matchDetailsSkillsOneWayTitle
                : l10n.matchDetailsSkillsMutualTitle,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(color: colors.onSurface),
          ),
          if (teachTile == null)
            learnTile
          else
            // يلتف النص فيتساوى ارتفاع المربعين.
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.md,
                children: [
                  Expanded(child: teachTile),
                  Expanded(child: learnTile),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

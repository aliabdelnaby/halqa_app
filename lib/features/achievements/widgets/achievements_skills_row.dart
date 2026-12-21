import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../model/achievements_model.dart';
import 'achievements_skills_card.dart';

/// «مهارات تعلّمتها» و«مهارات علّمتها» متجاورتان بارتفاع واحد.
class AchievementsSkillsRow extends StatelessWidget {
  const AchievementsSkillsRow({super.key, required this.achievements});

  final AchievementsModel achievements;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Expanded(
            child: AchievementsSkillsCard(
              icon: Icons.school,
              title: l10n.achievementsLearnedStat,
              skills: achievements.learnedSkills,
              tone: AppChipTone.teal,
            ),
          ),
          Expanded(
            child: AchievementsSkillsCard(
              icon: Icons.co_present,
              title: l10n.achievementsTaughtStat,
              skills: achievements.taughtSkills,
              tone: AppChipTone.purple,
            ),
          ),
        ],
      ),
    );
  }
}

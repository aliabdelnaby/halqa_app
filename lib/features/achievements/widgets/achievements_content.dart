import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../../shared/widgets/app_section_header.dart';
import '../../auth/model/registration_model.dart';
import '../../matching/widgets/matches_message_card.dart';
import '../viewmodel/achievements_state.dart';
import 'achievement_badges_grid.dart';
import 'achievements_hero_card.dart';
import 'achievements_skeleton.dart';
import 'achievements_skills_row.dart';
import 'completed_exchange_tile.dart';

/// جسم إنجازاتي حسب الحالة: هياكل، أو خطأ فوق هياكل، أو المحتوى.
/// بلا تبادلات تظهر دعوة «اذهب إلى التطابقات» والأوسمة مقفولة.
class AchievementsContent extends StatelessWidget {
  const AchievementsContent({
    super.key,
    required this.state,
    required this.gender,
    required this.onRetry,
    required this.onPoints,
    required this.onEditGoal,
    required this.onAllBadges,
    required this.onGoToMatches,
  });

  final AchievementsState state;
  final StudentGender gender;
  final VoidCallback onRetry;
  final VoidCallback onPoints;
  final VoidCallback onEditGoal;
  final VoidCallback onAllBadges;
  final VoidCallback onGoToMatches;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final g = gender.name;
    final children = switch ((state.status, state.achievements)) {
      (LoadStatus.success, final a?) => [
        AchievementsHeroCard(
          achievements: a,
          gender: gender,
          onPoints: onPoints,
          onEditGoal: onEditGoal,
        ),
        if (a.exchanges.isEmpty)
          MatchesMessageCard(
            icon: Icons.task_alt,
            tone: MatchesMessageTone.teal,
            title: l10n.achievementsEmptyTitle(g),
            body: l10n.achievementsEmptyBody(g),
            actionLabel: l10n.achievementsEmptyAction(g),
            onAction: onGoToMatches,
          )
        else
          AchievementsSkillsRow(achievements: a),
        AppSectionHeader(
          title: a.exchanges.isEmpty
              ? l10n.achievementsBadgesEmptyTitle
              : l10n.achievementsBadgesTitle,
          actionLabel: a.exchanges.isEmpty
              ? null
              : l10n.achievementsViewAllBadges,
          onAction: onAllBadges,
        ),
        AchievementBadgesGrid(badges: a.badges, gender: gender),
        if (a.exchanges.isNotEmpty) ...[
          AppSectionHeader(title: l10n.achievementsLogTitle),
          for (final e in a.exchanges)
            CompletedExchangeTile(key: ValueKey(e.id), exchange: e),
        ],
      ],
      (LoadStatus.failure, _) => [
        MatchesMessageCard(
          icon: Icons.cloud_off,
          tone: MatchesMessageTone.error,
          title: l10n.achievementsLoadFailed,
          body: l10n.matchDetailsLoadFailedBody(g),
          actionLabel: l10n.retry,
          actionIcon: Icons.refresh,
          onAction: onRetry,
        ),
        const AchievementsSkeleton(),
      ],
      _ => [const AchievementsSkeleton()],
    };
    return AppScrollPage(children: children);
  }
}

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_note_card.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../../shared/widgets/app_segmented_tabs.dart';
import '../../auth/model/registration_model.dart';
import '../../matching/widgets/matches_message_card.dart';
import '../viewmodel/achievements_state.dart';
import 'achievement_badges_grid.dart';
import 'achievements_skeleton.dart';
import 'points_log_tile.dart';

/// جسم «الأوسمة وسجل النقاط»: التبويبان، ثم الأوسمة بوسم «مكتسب»
/// أو بنود النقاط وتنبيهها (أو «لا توجد نقاط بعد»).
class BadgesPointsContent extends StatelessWidget {
  const BadgesPointsContent({
    super.key,
    required this.state,
    required this.gender,
    required this.showPoints,
    required this.onTabChanged,
    required this.onRetry,
  });

  final AchievementsState state;
  final StudentGender gender;
  final bool showPoints;
  final ValueChanged<bool> onTabChanged;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tabs = AppSegmentedTabs(
      labels: [l10n.badgesTab, l10n.pointsTab],
      selectedIndex: showPoints ? 1 : 0,
      onChanged: (i) => onTabChanged(i == 1),
      teal: true,
    );
    final body = switch ((state.status, state.achievements)) {
      (LoadStatus.success, final a?) when !showPoints => [
        AchievementBadgesGrid(
          badges: a.badges,
          gender: gender,
          showEarnedChip: true,
        ),
      ],
      (LoadStatus.success, final a?) when a.exchanges.isEmpty => [
        MatchesMessageCard(
          icon: Icons.stars,
          title: l10n.pointsEmptyTitle,
          body: l10n.pointsNote,
        ),
      ],
      (LoadStatus.success, final a?) => [
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [
              for (final e in a.exchanges)
                PointsLogTile(key: ValueKey(e.id), exchange: e),
            ],
          ),
        ),
        AppNoteCard(
          icon: Icons.info_outline,
          text: l10n.pointsNote,
          tone: AppNoteTone.teal,
        ),
      ],
      (LoadStatus.failure, _) => [
        MatchesMessageCard(
          icon: Icons.cloud_off,
          tone: MatchesMessageTone.error,
          title: l10n.achievementsLoadFailed,
          body: l10n.matchDetailsLoadFailedBody(gender.name),
          actionLabel: l10n.retry,
          actionIcon: Icons.refresh,
          onAction: onRetry,
        ),
      ],
      _ => [const AchievementsSkeleton()],
    };
    return AppScrollPage(children: [tabs, ...body]);
  }
}

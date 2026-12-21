import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../auth/model/registration_model.dart';
import '../model/achievement_badge_model.dart';
import 'achievement_badge_card.dart';

/// الأوسمة في عمودين، وكل صف بارتفاع أطول بطاقتيه حتى تتساوى.
class AchievementBadgesGrid extends StatelessWidget {
  const AchievementBadgesGrid({
    super.key,
    required this.badges,
    required this.gender,
    this.showEarnedChip = false,
  });

  final List<AchievementBadgeModel> badges;
  final StudentGender gender;
  final bool showEarnedChip;

  @override
  Widget build(BuildContext context) {
    Widget card(AchievementBadgeModel b) => AchievementBadgeCard(
      badge: b,
      gender: gender,
      showEarnedChip: showEarnedChip,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: [
        for (var i = 0; i < badges.length; i += 2)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.lg,
              children: [
                Expanded(child: card(badges[i])),
                Expanded(
                  child: i + 1 < badges.length
                      ? card(badges[i + 1])
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

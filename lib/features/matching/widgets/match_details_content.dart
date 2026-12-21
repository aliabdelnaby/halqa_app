import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../auth/model/registration_model.dart';
import '../viewmodel/match_details_state.dart';
import 'match_compatibility_card.dart';
import 'match_details_footer.dart';
import 'match_details_hero_card.dart';
import 'match_details_skeleton.dart';
import 'match_exchange_steps_card.dart';
import 'match_score_breakdown_card.dart';
import 'match_skills_summary_card.dart';
import 'matches_message_card.dart';

/// جسم تفاصيل التطابق حسب الحالة: هياكل، أو خطأ فوق الهياكل، أو التفاصيل
/// مع الشريط الثابت أسفلها.
class MatchDetailsContent extends StatelessWidget {
  const MatchDetailsContent({
    super.key,
    required this.state,
    required this.gender,
    required this.youName,
    required this.onRetry,
    required this.onRequest,
    required this.onViewProfile,
  });

  final MatchDetailsState state;
  final StudentGender gender;
  final String youName;
  final VoidCallback onRetry;
  final VoidCallback onRequest;
  final VoidCallback onViewProfile;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final details = state.details;
    if (state.status != LoadStatus.success || details == null) {
      return AppScrollPage(
        children: [
          if (state.status == LoadStatus.failure)
            MatchesMessageCard(
              icon: Icons.cloud_off,
              tone: MatchesMessageTone.error,
              title: l10n.matchDetailsLoadFailed,
              body: l10n.matchDetailsLoadFailedBody(gender.name),
              actionLabel: l10n.retry,
              onAction: onRetry,
            ),
          const MatchDetailsSkeleton(),
        ],
      );
    }
    return Column(
      children: [
        Expanded(
          child: AppScrollPage(
            spacing: AppSpacing.xl,
            children: [
              MatchDetailsHeroCard(
                details: details,
                youName: youName,
                gender: gender,
              ),
              MatchCompatibilityCard(gender: gender),
              MatchSkillsSummaryCard(details: details, gender: gender),
              MatchScoreBreakdownCard(details: details, gender: gender),
              MatchExchangeStepsCard(gender: gender),
            ],
          ),
        ),
        MatchDetailsFooter(
          gender: gender,
          onRequest: onRequest,
          onViewProfile: onViewProfile,
        ),
      ],
    );
  }
}

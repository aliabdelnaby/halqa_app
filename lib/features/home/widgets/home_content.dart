import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../../shared/widgets/app_section_header.dart';
import '../../matching/model/match_overview_model.dart';
import '../../matching/widgets/match_suggestion_card.dart';
import '../../profile/model/student_account_model.dart';
import 'home_match_hero_card.dart';
import 'home_welcome_card.dart';

/// محتوى الرئيسية بعد التحميل: الترحيب، وبطاقة التطابق، والمقترحون.
class HomeContent extends StatelessWidget {
  const HomeContent({
    super.key,
    required this.account,
    required this.overview,
    required this.selectedSuggestionId,
    required this.onSelectSuggestion,
    required this.onDiscover,
    required this.onViewDetails,
  });

  final StudentAccountModel account;
  final MatchOverviewModel overview;
  final String? selectedSuggestionId;
  final ValueChanged<String> onSelectSuggestion;

  /// يفتح تبويب التطابقات (من زر البطاقة ورابط «عرض الكل»).
  final VoidCallback onDiscover;
  final ValueChanged<String> onViewDetails;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppScrollPage(
      children: [
        HomeWelcomeCard(account: account),
        HomeMatchHeroCard(
          gender: account.gender,
          opportunitiesCount: overview.opportunitiesCount,
          onDiscover: onDiscover,
        ),
        const SizedBox(height: AppSpacing.xs),
        AppSectionHeader(
          title: l10n.homeSuggestionsTitle,
          subtitle: l10n.homeSuggestionsSubtitle,
          actionLabel: l10n.viewAll,
          onAction: onDiscover,
        ),
        for (final suggestion in overview.suggestions)
          MatchSuggestionCard(
            suggestion: suggestion,
            isSelected: suggestion.id == selectedSuggestionId,
            onSelect: () => onSelectSuggestion(suggestion.id),
            onViewDetails: () => onViewDetails(suggestion.id),
          ),
      ],
    );
  }
}

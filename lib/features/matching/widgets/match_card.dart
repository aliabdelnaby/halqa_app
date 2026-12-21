import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../../shared/widgets/app_secondary_button.dart';
import '../../auth/model/registration_model.dart';
import '../model/match_suggestion_model.dart';
import 'match_card_header.dart';
import 'match_reason_box.dart';

/// بطاقة تطابق: الضغط يحددها بحدود تركوازية. زر التفاصيل ممتلئ للمتبادل
/// ومحدد للأحادي كما في التصميم.
class MatchCard extends StatelessWidget {
  const MatchCard({
    super.key,
    required this.match,
    required this.gender,
    required this.isSelected,
    required this.onSelect,
    required this.onViewDetails,
  });

  final MatchSuggestionModel match;
  final StudentGender gender;
  final bool isSelected;
  final VoidCallback onSelect;
  final VoidCallback onViewDetails;

  @override
  Widget build(BuildContext context) {
    final label = context.l10n.matchViewDetails;
    return Semantics(
      selected: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onSelect,
        child: AppCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          borderColor: isSelected
              ? Theme.of(context).colorScheme.secondary
              : null,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.lg,
            children: [
              MatchCardHeader(match: match),
              MatchReasonBox(match: match, gender: gender),
              if (match.isMutual)
                AppPrimaryButton(label: label, onPressed: onViewDetails)
              else
                AppSecondaryButton(label: label, onPressed: onViewDetails),
            ],
          ),
        ),
      ),
    );
  }
}

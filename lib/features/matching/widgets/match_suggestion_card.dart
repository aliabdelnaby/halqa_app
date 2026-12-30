import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_secondary_button.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../auth/widgets/education_stage_text.dart';
import '../model/match_suggestion_model.dart';

/// بطاقة طالب مقترح للتبادل. الضغط عليها يحددها، والمحددة بحدود مميزة
/// وزر ممتلئ.
class MatchSuggestionCard extends StatelessWidget {
  const MatchSuggestionCard({
    super.key,
    required this.suggestion,
    required this.isSelected,
    required this.onSelect,
    required this.onViewDetails,
  });

  final MatchSuggestionModel suggestion;
  final bool isSelected;
  final VoidCallback onSelect;
  final VoidCallback onViewDetails;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final mutual = suggestion.isMutual;
    final secondaryText = text.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    return Semantics(
      selected: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onSelect,
        child: AppCard(
          padding: const EdgeInsets.all(AppSpacing.xl),
          borderColor: isSelected ? colors.secondary : null,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.lg,
            children: [
              // الاسم في سطر واحد بجانب الصورة، والتفاصيل تحته بعرض البطاقة
              // كاملاً حتى لا يضيّقها وسم التوافق.
              Row(
                spacing: AppSpacing.md,
                children: [
                  AppAvatar(
                    name: suggestion.displayName,
                    size: AppSizes.avatarMd,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: AppSpacing.xs,
                      children: [
                        Text(
                          suggestion.displayName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: text.titleLarge?.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                        Text(
                          suggestion.stage.gradeLine(
                            l10n,
                            suggestion.grade,
                            withPrefix: false,
                          ),
                          style: secondaryText,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  AppStatusChip(
                    label: mutual ? l10n.matchMutual : l10n.matchOneWay,
                    tone: mutual ? AppChipTone.teal : AppChipTone.purple,
                  ),
                  AppStatusChip(
                    label: l10n.matchCompatible,
                    tone: AppChipTone.success,
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.xs,
                children: [
                  Text(
                    l10n.matchSuggestionTeaches(
                      suggestion.gender.name,
                      suggestion.teaches.join(l10n.listSeparator),
                    ),
                    style: secondaryText,
                  ),
                  Text(
                    l10n.matchSuggestionLearns(
                      suggestion.gender.name,
                      suggestion.learns.join(l10n.listSeparator),
                    ),
                    style: secondaryText,
                  ),
                ],
              ),
              if (isSelected)
                FilledButton(
                  onPressed: onViewDetails,
                  child: Text(
                    l10n.matchViewDetails,
                    textAlign: TextAlign.center,
                  ),
                )
              else
                AppSecondaryButton(
                  label: l10n.matchViewDetails,
                  onPressed: onViewDetails,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

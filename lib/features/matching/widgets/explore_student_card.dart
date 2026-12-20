import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../auth/widgets/education_stage_text.dart';
import '../model/match_suggestion_model.dart';
import 'explore_student_skills.dart';

/// بطاقة طالب في الاكتشاف. الضغط عليها يحددها فتظهر بحدود تركوازية.
class ExploreStudentCard extends StatelessWidget {
  const ExploreStudentCard({
    super.key,
    required this.student,
    required this.isSelected,
    required this.onSelect,
    required this.onViewProfile,
    required this.onRequestExchange,
  });

  final MatchSuggestionModel student;
  final bool isSelected;
  final VoidCallback onSelect;
  final VoidCallback onViewProfile;
  final VoidCallback onRequestExchange;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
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
              Row(
                spacing: AppSpacing.md,
                children: [
                  AppAvatar(name: student.displayName, size: AppSizes.avatarLg),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          student.displayName,
                          style: text.titleLarge?.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                        Text(
                          student.stage.gradeLine(
                            l10n,
                            student.grade,
                            withPrefix: false,
                          ),
                          style: text.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Flexible(
                    child: AppStatusChip(
                      label: l10n.matchCompatible,
                      tone: AppChipTone.success,
                    ),
                  ),
                ],
              ),
              ExploreStudentSkills(student: student),
              Row(
                spacing: AppSpacing.md,
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: onViewProfile,
                      child: Text(
                        l10n.exploreViewProfile,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onRequestExchange,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: colors.secondary,
                        backgroundColor: colors.surfaceContainerLowest,
                        side: BorderSide(color: colors.secondary),
                      ),
                      child: Text(
                        l10n.exploreRequestExchange,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

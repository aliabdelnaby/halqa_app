import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../model/match_suggestion_model.dart';

/// صندوق بنفسجي فاتح بعمودين: ما يمكن للطالب تعليمه، وما يرغب في تعلمه.
class ExploreStudentSkills extends StatelessWidget {
  const ExploreStudentSkills({super.key, required this.student});

  final MatchSuggestionModel student;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final gender = student.gender.name;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: context.extraColors.purpleSoft,
        borderRadius: AppRadius.cardAll,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.md,
        children: [
          Expanded(
            child: _column(
              context,
              l10n.exploreCanTeachYou(gender),
              colors.primary,
              student.teaches,
              AppChipTone.outline,
            ),
          ),
          Expanded(
            child: _column(
              context,
              l10n.exploreWantsToLearn(gender),
              colors.secondary,
              student.learns,
              AppChipTone.teal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _column(
    BuildContext context,
    String label,
    Color labelColor,
    List<String> skills,
    AppChipTone tone,
  ) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: AppSpacing.sm,
    children: [
      Text(
        label,
        style: Theme.of(context).textTheme.labelLarge
            ?.copyWith(color: labelColor),
      ),
      Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.sm,
        children: [
          for (final skill in skills) AppStatusChip(label: skill, tone: tone),
        ],
      ),
    ],
  );
}

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_no_results.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../model/match_suggestion_model.dart';
import 'explore_student_card.dart';

/// تبويب الطلاب: عنوان القسم ووسم «مجاني • عن بُعد»، ثم بطاقات الطلاب.
class ExploreStudentsSection extends StatelessWidget {
  const ExploreStudentsSection({
    super.key,
    required this.students,
    required this.selectedId,
    required this.onSelect,
    required this.onViewProfile,
    required this.onRequestExchange,
  });

  final List<MatchSuggestionModel> students;
  final String? selectedId;
  final ValueChanged<String> onSelect;
  final ValueChanged<String> onViewProfile;
  final ValueChanged<String> onRequestExchange;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.xs,
          children: [
            Row(
              spacing: AppSpacing.sm,
              children: [
                Expanded(
                  child: Text(
                    l10n.exploreStudentsSectionTitle,
                    style: text.titleLarge?.copyWith(color: colors.onSurface),
                  ),
                ),
                Flexible(
                  child: AppStatusChip(
                    label: l10n.exploreFreeRemote,
                    tone: AppChipTone.teal,
                  ),
                ),
              ],
            ),
            Text(
              l10n.exploreStudentsSectionSubtitle,
              style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
          ],
        ),
        if (students.isEmpty) const AppNoResults(),
        for (final student in students)
          ExploreStudentCard(
            student: student,
            isSelected: student.id == selectedId,
            onSelect: () => onSelect(student.id),
            onViewProfile: () => onViewProfile(student.id),
            onRequestExchange: () => onRequestExchange(student.id),
          ),
      ],
    );
  }
}

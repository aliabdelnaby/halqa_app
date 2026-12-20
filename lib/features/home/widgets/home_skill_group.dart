import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_status_chip.dart';

/// عنوان ملوّن وتحته مهارات على شكل وسوم (أستطيع تعليمها / أريد تعلمها).
class HomeSkillGroup extends StatelessWidget {
  const HomeSkillGroup({
    super.key,
    required this.label,
    required this.skills,
    required this.tone,
  });

  final String label;
  final List<String> skills;
  final AppChipTone tone;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.sm,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: tone == AppChipTone.teal ? colors.secondary : colors.primary,
          ),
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
}

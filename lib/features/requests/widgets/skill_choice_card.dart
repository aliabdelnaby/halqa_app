import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../skills/model/profile_skill_model.dart';
import '../../skills/widgets/skill_icon_data.dart';
import 'request_section_card.dart';
import 'skill_choice_chip.dart';

/// قسم اختيار مهارة واحدة من عدة مهارات.
class SkillChoiceCard extends StatelessWidget {
  const SkillChoiceCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.options,
    required this.selected,
    required this.onSelect,
    this.teal = false,
  });

  final String title;
  final String subtitle;
  final List<ProfileSkillModel> options;
  final String? selected;
  final ValueChanged<String> onSelect;
  final bool teal;

  @override
  Widget build(BuildContext context) {
    return RequestSectionCard(
      title: title,
      subtitle: subtitle,
      child: Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.sm,
        children: [
          for (final skill in options)
            SkillChoiceChip(
              label: skill.title,
              icon: skillIconData(skill.iconKey),
              isSelected: skill.title == selected,
              teal: teal,
              onTap: () => onSelect(skill.title),
            ),
        ],
      ),
    );
  }
}

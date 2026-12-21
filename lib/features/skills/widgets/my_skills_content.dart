import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../../shared/widgets/app_segmented_tabs.dart';
import '../../auth/model/registration_model.dart';
import '../model/my_skill_model.dart';
import '../viewmodel/my_skills_state.dart';
import 'my_skill_card.dart';
import 'my_skills_empty_card.dart';
import 'my_skills_header.dart';

/// العنوان وزر الإضافة، والتبويبان بعدّادهما، ثم مهارات التبويب المختار.
class MySkillsContent extends StatelessWidget {
  const MySkillsContent({
    super.key,
    required this.state,
    required this.gender,
    required this.onTabChanged,
    required this.onAdd,
    required this.onEdit,
  });

  final MySkillsState state;
  final StudentGender gender;
  final ValueChanged<SkillKind> onTabChanged;
  final VoidCallback onAdd;
  final ValueChanged<MySkillModel> onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final skills = state.visible;
    return AppScrollPage(
      children: [
        MySkillsHeader(onAdd: onAdd),
        AppSegmentedTabs(
          labels: [l10n.mySkillsTabTeach, l10n.mySkillsTabLearn],
          counts: [
            for (final kind in SkillKind.values) state.ofKind(kind).length,
          ],
          selectedIndex: state.tab.index,
          onChanged: (i) => onTabChanged(SkillKind.values[i]),
          teal: true,
        ),
        // تلاشٍ قصير عند تبديل التبويب بدل القفز المفاجئ.
        AnimatedSwitcher(
          duration: Durations.short4,
          child: Column(
            key: ValueKey((state.tab, skills.length)),
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.sm,
            children: [
              if (skills.isEmpty)
                MySkillsEmptyCard(
                  kind: state.tab,
                  gender: gender,
                  onAdd: onAdd,
                ),
              for (final skill in skills)
                MySkillCard(
                  key: ValueKey(skill.subject.id),
                  skill: skill,
                  onTap: () => onEdit(skill),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

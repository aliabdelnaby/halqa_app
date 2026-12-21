import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_labeled_dropdown.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../../shared/widgets/app_segmented_tabs.dart';
import '../../auth/model/registration_model.dart';
import '../model/my_skill_model.dart';
import '../viewmodel/skill_form_cubit.dart';
import '../viewmodel/skill_form_state.dart';
import 'learn_level_note.dart';
import 'skill_lessons_field.dart';
import 'skill_level_selector.dart';

/// بطاقة النموذج: النوع، والمادة، والمستوى، والدروس، وزر الحفظ. وعند التعديل
/// زر حذف تحت البطاقة.
class SkillFormContent extends StatelessWidget {
  const SkillFormContent({
    super.key,
    required this.gender,
    required this.onDelete,
  });

  final StudentGender gender;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final cubit = context.read<SkillFormCubit>();
    final state = context.watch<SkillFormCubit>().state;
    final learn = state.kind == SkillKind.learn;
    return AppScrollPage(
      children: [
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.lg,
            children: [
              // لون التبويب المختار حسب النوع كما في التصميم.
              AppSegmentedTabs(
                labels: [l10n.skillFormKindTeach, l10n.skillFormKindLearn],
                selectedIndex: state.kind.index,
                onChanged: (i) => cubit.selectKind(SkillKind.values[i]),
                teal: learn,
              ),
              AppLabeledDropdown<String>(
                label: l10n.skillFormSubject,
                isRequired: true,
                hint: state.subjects.isEmpty
                    ? l10n.skillFormNoSubjects
                    : l10n.skillFormSubjectHint(gender.name),
                items: {for (final s in state.subjects) s.id: s.title},
                value: state.subjectId,
                enabled: state.subjects.isNotEmpty,
                onChanged: cubit.selectSubject,
              ),
              AnimatedSize(
                duration: Durations.short4,
                alignment: AlignmentDirectional.topStart,
                child: learn
                    ? LearnLevelNote(gender: gender)
                    : SkillLevelSelector(
                        selected: state.level,
                        onSelect: cubit.selectLevel,
                      ),
              ),
              SkillLessonsField(
                initialText: state.lessons,
                gender: gender,
                onChanged: cubit.updateLessons,
              ),
              AppPrimaryButton(
                label: l10n.skillFormSave,
                isLoading: state.submit == SkillFormSubmit.saving,
                onPressed: state.canSave ? cubit.save : null,
              ),
            ],
          ),
        ),
        if (state.isEditing)
          Center(
            child: TextButton.icon(
              onPressed: state.isBusy ? null : onDelete,
              style: TextButton.styleFrom(foregroundColor: colors.error),
              icon: state.submit == SkillFormSubmit.deleting
                  ? const SizedBox.square(
                      dimension: AppSizes.iconSm,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.delete_outline),
              label: Text(l10n.skillFormDelete),
            ),
          ),
      ],
    );
  }
}

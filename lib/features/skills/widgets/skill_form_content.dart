import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../../shared/widgets/app_segmented_tabs.dart';
import '../../auth/model/registration_model.dart';
import '../model/my_skill_model.dart';
import '../viewmodel/skill_form_cubit.dart';
import '../viewmodel/skill_form_state.dart';
import 'learn_level_note.dart';
import 'skill_custom_title_field.dart';
import 'skill_delete_button.dart';
import 'skill_subject_field.dart';
import 'skill_subject_groups.dart';
import 'skill_subject_sheet.dart';
import 'skill_lessons_field.dart';
import 'skill_level_selector.dart';

/// بطاقة النموذج: النوع، والمادة (واسمها عند «أخرى»)، والمستوى، والدروس، وزر
/// الحفظ، وعند التعديل زر الحذف.
class SkillFormContent extends StatelessWidget {
  const SkillFormContent({
    super.key,
    required this.gender,
    required this.onDelete,
  });

  final StudentGender gender;
  final VoidCallback onDelete;

  Future<void> _pickSubject(BuildContext context) async {
    final cubit = context.read<SkillFormCubit>();
    final state = cubit.state;
    final picked = await showSkillSubjectSheet(
      context,
      subjects: state.subjects,
      selected: state.isOther ? skillSubjectOtherValue : state.subjectId,
      gender: gender,
    );
    if (picked == null || cubit.isClosed) return;
    picked == skillSubjectOtherValue
        ? cubit.selectOther()
        : cubit.selectSubject(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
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
              SkillSubjectField(
                value: state.isOther
                    ? l10n.skillSubjectOther
                    : state.subject?.title,
                hint: l10n.skillFormSubjectHint(gender.name),
                onTap: () => _pickSubject(context),
              ),
              AnimatedSize(
                duration: Durations.short4,
                alignment: AlignmentDirectional.topStart,
                child: state.isOther
                    ? SkillCustomTitleField(
                        initialText: state.customTitle,
                        isTaken: state.isCustomTitleTaken,
                        hasContactInfo: state.customTitleHasContact,
                        existingSubject: state.existingSubject,
                        onUseExisting: cubit.selectSubject,
                        gender: gender,
                        onChanged: cubit.updateCustomTitle,
                      )
                    : const SizedBox(width: double.infinity),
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
                hasContactInfo: state.lessonsHasContact,
                gender: gender,
                onChanged: cubit.updateLessons,
              ),
              AppPrimaryButton(
                label: l10n.skillFormSave,
                isLoading: state.submit == SkillFormSubmit.saving,
                onPressed: state.canSave ? cubit.save : null,
              ),
              if (state.isEditing)
                SkillDeleteButton(
                  isDeleting: state.submit == SkillFormSubmit.deleting,
                  onPressed: state.isBusy ? null : onDelete,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

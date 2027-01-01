import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_field_tag.dart';
import '../../../shared/widgets/app_labeled_text_field.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../../shared/widgets/app_section_title.dart';
import '../../sessions/model/chat_contact_filter.dart';
import '../viewmodel/student_profile_cubit.dart';
import 'birth_date_field.dart';
import 'stage_grade_fields.dart';

/// نموذج الملف التعليمي: بطاقة الحقول، وزر الحفظ تحتها.
class StudentProfileForm extends StatefulWidget {
  const StudentProfileForm({super.key});

  @override
  State<StudentProfileForm> createState() => _StudentProfileFormState();
}

class _StudentProfileFormState extends State<StudentProfileForm> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _classSection = TextEditingController();
  final _school = TextEditingController();

  @override
  void dispose() {
    for (final c in [_name, _classSection, _school]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    context.read<StudentProfileCubit>().submit(
      displayName: _name.text,
      classSection: _classSection.text,
      schoolName: _school.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<StudentProfileCubit>();
    final state = context.watch<StudentProfileCubit>().state;
    final enabled = !state.isSubmitting;
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          AppCard(
            elevated: true,
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.lg,
              children: [
                AppSectionTitle(text: l10n.profileSectionTitle),
                AppLabeledTextField(
                  label: l10n.displayNameLabel,
                  hint: l10n.displayNameHint,
                  controller: _name,
                  enabled: enabled,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.name],
                  validator: (v) => switch (v?.trim() ?? '') {
                    '' => l10n.displayNameRequired,
                    final name when ChatContactFilter.hasContactInfo(name) =>
                      l10n.contactInfoFieldError,
                    _ => null,
                  },
                ),
                BirthDateField(
                  value: state.birthDate,
                  onChanged: cubit.birthDateChanged,
                  enabled: enabled,
                ),
                StageGradeFields(
                  stage: state.stage,
                  grade: state.grade,
                  onStageChanged: cubit.stageChanged,
                  onGradeChanged: cubit.gradeChanged,
                  enabled: enabled,
                ),
                AppLabeledTextField(
                  label: l10n.classSectionLabel,
                  hint: l10n.classSectionHint,
                  controller: _classSection,
                  enabled: enabled,
                  textInputAction: TextInputAction.next,
                ),
                AppLabeledTextField(
                  label: l10n.schoolLabel,
                  labelTrailing: AppFieldTag(text: l10n.optionalTag),
                  hint: l10n.schoolHint,
                  controller: _school,
                  enabled: enabled,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _submit(),
                ),
              ],
            ),
          ),
          AppPrimaryButton(
            label: l10n.profileSave,
            trailingIcon: Icons.check_circle_outline,
            isLoading: state.isSubmitting,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_labeled_text_field.dart';
import '../../auth/model/registration_model.dart';
import '../model/profile_edit_model.dart';
import '../viewmodel/profile_edit_cubit.dart';
import 'profile_bio_field.dart';
import 'profile_edit_section.dart';
import 'profile_field_error_text.dart';
import 'profile_username_field.dart';

/// «البيانات العامة»: الاسم الأول واسم العائلة متجاوران، واسم المستخدم،
/// والنبذة، والمدرسة. القيم الأولى من [initial] والتعديل يذهب للـ Cubit.
class ProfilePublicCard extends StatelessWidget {
  const ProfilePublicCard({
    super.key,
    required this.initial,
    required this.gender,
  });

  final ProfileEditModel initial;
  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<ProfileEditCubit>();
    final state = context.watch<ProfileEditCubit>().state;
    return ProfileEditSection(
      title: l10n.profileEditPublicTitle,
      subtitle: l10n.profileEditPublicSubtitle,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.md,
          children: [
            Expanded(
              child: AppLabeledTextField(
                label: l10n.profileEditFirstName,
                initialValue: initial.firstName,
                onChanged: cubit.updateFirstName,
                maxLength: ProfileEditModel.maxNameLength,
                textInputAction: TextInputAction.next,
                errorText: state.firstNameError?.text(l10n),
              ),
            ),
            Expanded(
              child: AppLabeledTextField(
                label: l10n.profileEditLastName,
                initialValue: initial.lastName,
                onChanged: cubit.updateLastName,
                maxLength: ProfileEditModel.maxNameLength,
                textInputAction: TextInputAction.next,
                errorText: state.lastNameError?.text(l10n),
              ),
            ),
          ],
        ),
        ProfileUsernameField(
          initialText: initial.username,
          onChanged: cubit.updateUsername,
          errorText: state.usernameError?.text(l10n),
        ),
        ProfileBioField(
          initialText: initial.bio,
          gender: gender,
          onChanged: cubit.updateBio,
          errorText: state.bioError?.text(l10n),
        ),
        AppLabeledTextField(
          label: l10n.profileEditSchool,
          hint: l10n.profileEditSchoolHint,
          initialValue: initial.schoolName,
          onChanged: cubit.updateSchoolName,
          maxLength: ProfileEditModel.maxSchoolLength,
          textInputAction: TextInputAction.done,
        ),
      ],
    );
  }
}

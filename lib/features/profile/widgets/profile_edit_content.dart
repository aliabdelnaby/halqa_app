import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/app_scroll_page.dart';
import '../model/profile_edit_model.dart';
import '../model/student_account_model.dart';
import '../viewmodel/profile_edit_cubit.dart';
import 'profile_account_card.dart';
import 'profile_avatar_header.dart';
import 'profile_public_card.dart';
import 'profile_study_card.dart';

/// محتوى تعديل الملف بعد التحميل: الصورة، والبيانات العامة، والدراسية،
/// وبيانات الحساب.
class ProfileEditContent extends StatelessWidget {
  const ProfileEditContent({
    super.key,
    required this.account,
    required this.initial,
    required this.onContactSupport,
    required this.onChangePassword,
  });

  final StudentAccountModel account;

  /// القيم الأولى للحقول، والتعديل بعدها في الـ Cubit.
  final ProfileEditModel initial;
  final VoidCallback onContactSupport;
  final VoidCallback onChangePassword;

  @override
  Widget build(BuildContext context) {
    final name = context.select<ProfileEditCubit, String>(
      (cubit) => cubit.state.draft?.displayName ?? '',
    );
    return AppScrollPage(
      children: [
        ProfileAvatarHeader(name: name),
        ProfilePublicCard(initial: initial, gender: account.gender),
        ProfileStudyCard(account: account, onContactSupport: onContactSupport),
        ProfileAccountCard(
          account: account,
          onChangePassword: onChangePassword,
        ),
      ],
    );
  }
}

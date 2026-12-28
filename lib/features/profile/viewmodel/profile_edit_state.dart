import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../../auth/model/username_policy.dart';
import '../model/profile_edit_model.dart';
import '../model/student_account_model.dart';

/// مراحل الحفظ بعد الضغط. [saved] و[failure] تُعرض رسالتهما مرة واحدة ثم
/// تعود إلى [idle] مع أول تعديل.
enum ProfileEditSubmit { idle, saving, saved, failure }

/// أخطاء الحقول كما تظهر تحتها.
enum ProfileFieldError { required, usernameInvalid, usernameTaken }

/// حالة «تعديل الملف الشخصي».
class ProfileEditState extends Equatable {
  const ProfileEditState({
    this.status = LoadStatus.loading,
    this.account,
    this.original,
    this.draft,
    this.usernameTaken = false,
    this.submit = ProfileEditSubmit.idle,
  });

  final LoadStatus status;

  /// للعرض فقط: المرحلة والصف ووسيلة التحقق.
  final StudentAccountModel? account;

  /// آخر نسخة محفوظة، يُقارن بها [draft] لمعرفة وجود تعديل.
  final ProfileEditModel? original;
  final ProfileEditModel? draft;

  /// رفضه الخادم عند الحفظ، ويزول بتغيير اسم المستخدم.
  final bool usernameTaken;
  final ProfileEditSubmit submit;

  bool get isSaving => submit == ProfileEditSubmit.saving;

  bool get hasChanges =>
      draft != null && original != null && draft!.trimmed() != original;

  ProfileFieldError? get firstNameError => _required(draft?.firstName ?? '');

  ProfileFieldError? get lastNameError => _required(draft?.lastName ?? '');

  ProfileFieldError? get usernameError {
    final username = draft?.username.trim() ?? '';
    if (username.isEmpty) return ProfileFieldError.required;
    if (!UsernamePolicy.isValid(username)) {
      return ProfileFieldError.usernameInvalid;
    }
    return usernameTaken ? ProfileFieldError.usernameTaken : null;
  }

  bool get canSave =>
      hasChanges &&
      !isSaving &&
      firstNameError == null &&
      lastNameError == null &&
      usernameError == null;

  static ProfileFieldError? _required(String value) =>
      value.trim().isEmpty ? ProfileFieldError.required : null;

  ProfileEditState copyWith({
    LoadStatus? status,
    StudentAccountModel? account,
    ProfileEditModel? original,
    ProfileEditModel? draft,
    bool? usernameTaken,
    ProfileEditSubmit? submit,
  }) => ProfileEditState(
    status: status ?? this.status,
    account: account ?? this.account,
    original: original ?? this.original,
    draft: draft ?? this.draft,
    usernameTaken: usernameTaken ?? this.usernameTaken,
    submit: submit ?? this.submit,
  );

  @override
  List<Object?> get props => [
    status,
    account,
    original,
    draft,
    usernameTaken,
    submit,
  ];
}

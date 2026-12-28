import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../../auth/data/auth_repository.dart';
import '../data/profile_repository.dart';
import '../model/profile_edit_model.dart';
import 'profile_edit_state.dart';

/// «تعديل الملف الشخصي»: يحمّل الحساب، ويتابع تعديل البيانات العامة، ويحفظها.
/// بعد الحفظ تبقى الصفحة مفتوحة برسالة النجاح كما في التصميم.
class ProfileEditCubit extends Cubit<ProfileEditState> {
  ProfileEditCubit(this._repository) : super(const ProfileEditState());

  final ProfileRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    try {
      final account = await _repository.fetchCurrentAccount();
      if (isClosed) return;
      final profile = ProfileEditModel.fromAccount(account);
      emit(
        ProfileEditState(
          status: LoadStatus.success,
          account: account,
          original: profile,
          draft: profile,
        ),
      );
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.failure));
    }
  }

  void updateFirstName(String value) =>
      _edit(state.draft?.copyWith(firstName: value));

  void updateLastName(String value) =>
      _edit(state.draft?.copyWith(lastName: value));

  /// تغيير الاسم يزيل خطأ «مستخدم مسبقًا» حتى يُفحص الجديد عند الحفظ.
  void updateUsername(String value) =>
      _edit(state.draft?.copyWith(username: value), clearTaken: true);

  void updateBio(String value) => _edit(state.draft?.copyWith(bio: value));

  void updateSchoolName(String value) =>
      _edit(state.draft?.copyWith(schoolName: value));

  void _edit(ProfileEditModel? draft, {bool clearTaken = false}) {
    if (draft == null) return;
    emit(
      state.copyWith(
        draft: draft,
        usernameTaken: clearTaken ? false : null,
        submit: ProfileEditSubmit.idle,
      ),
    );
  }

  Future<void> save() async {
    if (!state.canSave) return;
    final profile = state.draft!.trimmed();
    emit(state.copyWith(submit: ProfileEditSubmit.saving));
    try {
      await _repository.updateProfile(profile);
      if (!isClosed) {
        emit(
          state.copyWith(original: profile, submit: ProfileEditSubmit.saved),
        );
      }
    } on UsernameTakenException {
      if (!isClosed) {
        emit(
          state.copyWith(usernameTaken: true, submit: ProfileEditSubmit.idle),
        );
      }
    } catch (_) {
      if (!isClosed) emit(state.copyWith(submit: ProfileEditSubmit.failure));
    }
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/auth_repository.dart';
import 'auth_request_status.dart';
import 'change_password_state.dart';

/// يغيّر كلمة المرور من داخل الحساب. شرط الجديدة وتطابقها واختلافها عن
/// الحالية تُفحص في النموذج قبلها، والحالية يتحقق منها الخادم.
class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit(this._repository) : super(const ChangePasswordState());

  final AuthRepository _repository;

  void toggleCurrentVisibility() =>
      emit(state.copyWith(isCurrentVisible: !state.isCurrentVisible));

  void togglePasswordVisibility() =>
      emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));

  void toggleConfirmVisibility() =>
      emit(state.copyWith(isConfirmVisible: !state.isConfirmVisible));

  Future<void> submit({
    required String currentPassword,
    required String newPassword,
  }) async {
    if (state.isSubmitting) return;
    emit(state.copyWith(status: AuthRequestStatus.submitting));
    try {
      await _repository.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );
      if (!isClosed) emit(state.copyWith(status: AuthRequestStatus.success));
    } on InvalidCredentialsException {
      if (!isClosed) emit(state.copyWith(status: AuthRequestStatus.invalid));
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: AuthRequestStatus.failure));
    }
  }
}

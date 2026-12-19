import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/auth_repository.dart';
import 'auth_request_status.dart';
import 'reset_password_state.dart';

/// يحفظ كلمة المرور الجديدة. التحقق من الشرط والتطابق يتم في النموذج قبلها.
class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit(this._repository) : super(const ResetPasswordState());

  final AuthRepository _repository;

  void togglePasswordVisibility() =>
      emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));

  void toggleConfirmVisibility() =>
      emit(state.copyWith(isConfirmVisible: !state.isConfirmVisible));

  Future<void> submit(String newPassword) async {
    if (state.isSubmitting) return;
    emit(state.copyWith(status: AuthRequestStatus.submitting));
    try {
      await _repository.resetPassword(newPassword);
      if (!isClosed) emit(state.copyWith(status: AuthRequestStatus.success));
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: AuthRequestStatus.failure));
    }
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/auth_repository.dart';
import 'login_state.dart';

/// يدير تسجيل الدخول. التحقق من الحقول الفارغة يتم في النموذج قبل الاستدعاء.
class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._repository) : super(const LoginState());

  final AuthRepository _repository;

  void togglePasswordVisibility() =>
      emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));

  Future<void> submit({
    required String username,
    required String password,
  }) async {
    if (state.isSubmitting) return;
    emit(state.copyWith(status: LoginStatus.submitting));
    try {
      await _repository.signIn(username: username.trim(), password: password);
      if (!isClosed) emit(state.copyWith(status: LoginStatus.success));
    } on InvalidCredentialsException {
      if (!isClosed) {
        emit(state.copyWith(status: LoginStatus.invalidCredentials));
      }
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoginStatus.failure));
    }
  }
}

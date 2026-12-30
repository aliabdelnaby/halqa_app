import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/auth_repository.dart';
import '../model/auth_session_status.dart';
import 'login_state.dart';

/// يدير تسجيل الدخول. التحقق من الحقول الفارغة يتم في النموذج قبل الاستدعاء.
class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._repository) : super(const LoginState());

  final AuthRepository _repository;

  void togglePasswordVisibility() =>
      emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));

  Future<void> submit({
    required String identifier,
    required String password,
  }) async {
    if (state.isSubmitting) return;
    emit(state.copyWith(status: LoginStatus.submitting));
    try {
      await _repository.signIn(
        identifier: identifier.trim(),
        password: password,
      );
      final session = await _repository.sessionStatus();
      if (isClosed) return;
      emit(
        state.copyWith(
          status: switch (session) {
            AuthSessionStatus.needsProfile => LoginStatus.needsProfile,
            AuthSessionStatus.needsConsents => LoginStatus.needsConsents,
            AuthSessionStatus.suspended => LoginStatus.suspended,
            AuthSessionStatus.admin => LoginStatus.admin,
            // الوهمي لا يحفظ جلسة (signedOut)، فيدخل كالمكتمل.
            _ => LoginStatus.success,
          },
        ),
      );
    } on EmailNotConfirmedException catch (e) {
      if (!isClosed) {
        emit(
          state.copyWith(
            status: LoginStatus.emailNotConfirmed,
            unconfirmedTarget: e.target,
          ),
        );
      }
    } on InvalidCredentialsException {
      if (!isClosed) {
        emit(state.copyWith(status: LoginStatus.invalidCredentials));
      }
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoginStatus.failure));
    }
  }
}

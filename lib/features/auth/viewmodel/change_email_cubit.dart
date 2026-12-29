import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/auth_repository.dart';
import 'change_email_state.dart';

/// يغيّر بريد الحساب: يتأكد من كلمة المرور ويرسل رمزاً للبريد الجديد، ثم
/// يتحقق [OtpVerificationCubit] من الرمز بـ `confirmEmailChange`.
class ChangeEmailCubit extends Cubit<ChangeEmailState> {
  ChangeEmailCubit(this._repository) : super(const ChangeEmailState());

  final AuthRepository _repository;

  void togglePasswordVisibility() =>
      emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));

  Future<void> sendCode({
    required String currentPassword,
    required String newEmail,
  }) async {
    if (state.isSending) return;
    final email = newEmail.trim().toLowerCase();
    emit(state.copyWith(isSending: true));
    try {
      await _repository.requestEmailChange(
        currentPassword: currentPassword,
        newEmail: email,
      );
      if (isClosed) return;
      emit(
        state.copyWith(
          isSending: false,
          newEmail: email,
          step: ChangeEmailStep.code,
        ),
      );
    } on InvalidCredentialsException {
      if (!isClosed) emit(state.withIssue(ChangeEmailIssue.wrongPassword));
    } on EmailUnavailableException catch (e) {
      if (!isClosed) {
        emit(
          state.withIssue(
            e.isCurrent
                ? ChangeEmailIssue.sameEmail
                : ChangeEmailIssue.emailTaken,
          ),
        );
      }
    } catch (_) {
      if (!isClosed) emit(state.withIssue(ChangeEmailIssue.failure));
    }
  }

  /// «تعديل البريد» من خطوة الرمز يعيد النموذج.
  void editEmail() => emit(state.copyWith(step: ChangeEmailStep.form));
}

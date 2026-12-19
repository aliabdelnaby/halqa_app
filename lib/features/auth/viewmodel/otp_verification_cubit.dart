import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/auth_repository.dart';
import 'auth_request_status.dart';
import 'otp_verification_state.dart';

/// يتحقق من رمز OTP ويعيد إرساله. واحد للتسجيل والاستعادة: الشاشة تمرر
/// دالتي التحقق وإعادة الإرسال من الـ Repository المناسبة.
class OtpVerificationCubit extends Cubit<OtpVerificationState> {
  OtpVerificationCubit({required this.verifyCode, required this.resendCode})
    : super(const OtpVerificationState());

  static const int codeLength = 6;

  /// ترمي [InvalidCodeException] إن كان الرمز خاطئاً.
  final Future<void> Function(String code) verifyCode;
  final Future<void> Function() resendCode;

  Future<void> verify(String code) async {
    if (state.isSubmitting || code.length != codeLength) return;
    emit(state.copyWith(status: AuthRequestStatus.submitting));
    try {
      await verifyCode(code);
      if (!isClosed) emit(state.copyWith(status: AuthRequestStatus.success));
    } on InvalidCodeException {
      if (!isClosed) emit(state.copyWith(status: AuthRequestStatus.invalid));
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: AuthRequestStatus.failure));
    }
  }

  /// أي تعديل على الرمز يزيل حالة الخطأ السابقة.
  void codeEdited() {
    if (state.status == AuthRequestStatus.invalid) {
      emit(state.copyWith(status: AuthRequestStatus.idle));
    }
  }

  Future<void> resend() async {
    if (state.isResending) return;
    emit(state.copyWith(isResending: true));
    try {
      await resendCode();
      if (!isClosed) {
        emit(
          state.copyWith(
            isResending: false,
            resentCount: state.resentCount + 1,
          ),
        );
      }
    } catch (_) {
      if (!isClosed) {
        emit(
          state.copyWith(isResending: false, status: AuthRequestStatus.failure),
        );
      }
    }
  }
}

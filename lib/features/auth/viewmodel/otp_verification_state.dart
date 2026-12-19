import 'package:equatable/equatable.dart';

import 'auth_request_status.dart';

/// حالة التحقق من رمز OTP، وعدد مرات إعادة الإرسال الناجحة.
class OtpVerificationState extends Equatable {
  const OtpVerificationState({
    this.status = AuthRequestStatus.idle,
    this.isResending = false,
    this.resentCount = 0,
  });

  final AuthRequestStatus status;
  final bool isResending;
  final int resentCount;

  bool get isSubmitting => status == AuthRequestStatus.submitting;

  OtpVerificationState copyWith({
    AuthRequestStatus? status,
    bool? isResending,
    int? resentCount,
  }) => OtpVerificationState(
    status: status ?? this.status,
    isResending: isResending ?? this.isResending,
    resentCount: resentCount ?? this.resentCount,
  );

  @override
  List<Object> get props => [status, isResending, resentCount];
}

import 'package:equatable/equatable.dart';

/// needsProfile وneedsConsents: الحساب سجّل ولم يكمل التسجيل، فيكمله من حيث توقف.
enum LoginStatus {
  idle,
  submitting,
  success,
  needsProfile,
  needsConsents,
  invalidCredentials,
  // كلمة المرور صحيحة لكن المدير أوقف الحساب.
  suspended,
  failure,
}

/// حالة شاشة الدخول: حالة الإرسال، وهل كلمة المرور ظاهرة.
class LoginState extends Equatable {
  const LoginState({
    this.status = LoginStatus.idle,
    this.isPasswordVisible = false,
  });

  final LoginStatus status;
  final bool isPasswordVisible;

  bool get isSubmitting => status == LoginStatus.submitting;

  LoginState copyWith({LoginStatus? status, bool? isPasswordVisible}) =>
      LoginState(
        status: status ?? this.status,
        isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      );

  @override
  List<Object> get props => [status, isPasswordVisible];
}

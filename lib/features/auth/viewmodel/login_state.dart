import 'package:equatable/equatable.dart';

import '../model/contact_target_model.dart';

/// needsProfile وneedsConsents: الحساب سجّل ولم يكمل التسجيل، فيكمله من حيث توقف.
enum LoginStatus {
  idle,
  submitting,
  success,
  needsProfile,
  needsConsents,
  // مدير النظام: واجهة المدير.
  admin,
  invalidCredentials,
  // كلمة المرور صحيحة لكن البريد لم يُؤكد: بـ [LoginState.unconfirmedTarget]
  // يكمل التسجيل من صفحة الرمز، وبدونه (اسم المستخدم) يُطلب الدخول بالبريد.
  emailNotConfirmed,
  // كلمة المرور صحيحة لكن المدير أوقف الحساب.
  suspended,
  failure,
}

/// حالة شاشة الدخول: حالة الإرسال، وهل كلمة المرور ظاهرة.
class LoginState extends Equatable {
  const LoginState({
    this.status = LoginStatus.idle,
    this.isPasswordVisible = false,
    this.unconfirmedTarget,
  });

  final LoginStatus status;
  final bool isPasswordVisible;

  /// البريد الذي أُرسل إليه رمز تأكيد جديد (مع emailNotConfirmed فقط).
  final ContactTargetModel? unconfirmedTarget;

  bool get isSubmitting => status == LoginStatus.submitting;

  LoginState copyWith({
    LoginStatus? status,
    bool? isPasswordVisible,
    ContactTargetModel? unconfirmedTarget,
  }) => LoginState(
    status: status ?? this.status,
    isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
    // لا يبقى بعد الحالة التي جاء معها.
    unconfirmedTarget: unconfirmedTarget,
  );

  @override
  List<Object?> get props => [status, isPasswordVisible, unconfirmedTarget];
}

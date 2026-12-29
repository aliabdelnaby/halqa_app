import 'package:equatable/equatable.dart';

/// خطوتا تغيير البريد: البريد الجديد وكلمة المرور، ثم رمز البريد الجديد.
enum ChangeEmailStep { form, code }

/// سبب فشل إرسال الرمز، يظهر برسالة سفلية.
enum ChangeEmailIssue { wrongPassword, emailTaken, sameEmail, failure }

/// حالة تغيير البريد. [issueCount] يزيد مع كل فشل حتى تتكرر الرسالة نفسها.
class ChangeEmailState extends Equatable {
  const ChangeEmailState({
    this.step = ChangeEmailStep.form,
    this.newEmail = '',
    this.isSending = false,
    this.isPasswordVisible = false,
    this.issue,
    this.issueCount = 0,
  });

  final ChangeEmailStep step;
  final String newEmail;
  final bool isSending;
  final bool isPasswordVisible;
  final ChangeEmailIssue? issue;
  final int issueCount;

  ChangeEmailState copyWith({
    ChangeEmailStep? step,
    String? newEmail,
    bool? isSending,
    bool? isPasswordVisible,
  }) => ChangeEmailState(
    step: step ?? this.step,
    newEmail: newEmail ?? this.newEmail,
    isSending: isSending ?? this.isSending,
    isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
    issue: issue,
    issueCount: issueCount,
  );

  ChangeEmailState withIssue(ChangeEmailIssue value) => ChangeEmailState(
    step: step,
    newEmail: newEmail,
    isPasswordVisible: isPasswordVisible,
    issue: value,
    issueCount: issueCount + 1,
  );

  @override
  List<Object?> get props => [
    step,
    newEmail,
    isSending,
    isPasswordVisible,
    issue,
    issueCount,
  ];
}

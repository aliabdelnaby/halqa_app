import 'package:equatable/equatable.dart';

import '../model/contact_target_model.dart';
import '../model/registration_model.dart';
import 'auth_request_status.dart';

/// حالة إنشاء الحساب. [AuthRequestStatus.invalid] تعني اسم مستخدم محجوزاً.
class RegisterState extends Equatable {
  const RegisterState({
    this.channel = ContactChannel.phone,
    this.gender,
    this.isPasswordVisible = false,
    this.isConfirmVisible = false,
    this.status = AuthRequestStatus.idle,
    this.target,
  });

  final ContactChannel channel;

  /// بلا قيمة افتراضية: الطالب يختار بنفسه.
  final StudentGender? gender;
  final bool isPasswordVisible;
  final bool isConfirmVisible;
  final AuthRequestStatus status;

  /// الوجهة التي أُرسل إليها الرمز، تنتقل لشاشة التحقق بعد النجاح.
  final ContactTargetModel? target;

  bool get isSubmitting => status == AuthRequestStatus.submitting;

  RegisterState copyWith({
    ContactChannel? channel,
    StudentGender? gender,
    bool? isPasswordVisible,
    bool? isConfirmVisible,
    AuthRequestStatus? status,
    ContactTargetModel? target,
  }) => RegisterState(
    channel: channel ?? this.channel,
    gender: gender ?? this.gender,
    isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
    isConfirmVisible: isConfirmVisible ?? this.isConfirmVisible,
    status: status ?? this.status,
    target: target ?? this.target,
  );

  @override
  List<Object?> get props => [
    channel,
    gender,
    isPasswordVisible,
    isConfirmVisible,
    status,
    target,
  ];
}

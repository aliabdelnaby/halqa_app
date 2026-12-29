import 'package:equatable/equatable.dart';

import 'auth_request_status.dart';

/// حالة تغيير كلمة المرور: الحفظ ([AuthRequestStatus.invalid] للحالية
/// الخاطئة)، وإظهار كل حقل من الثلاثة.
class ChangePasswordState extends Equatable {
  const ChangePasswordState({
    this.status = AuthRequestStatus.idle,
    this.isCurrentVisible = false,
    this.isPasswordVisible = false,
    this.isConfirmVisible = false,
  });

  final AuthRequestStatus status;
  final bool isCurrentVisible;
  final bool isPasswordVisible;
  final bool isConfirmVisible;

  bool get isSubmitting => status == AuthRequestStatus.submitting;

  ChangePasswordState copyWith({
    AuthRequestStatus? status,
    bool? isCurrentVisible,
    bool? isPasswordVisible,
    bool? isConfirmVisible,
  }) => ChangePasswordState(
    status: status ?? this.status,
    isCurrentVisible: isCurrentVisible ?? this.isCurrentVisible,
    isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
    isConfirmVisible: isConfirmVisible ?? this.isConfirmVisible,
  );

  @override
  List<Object> get props => [
    status,
    isCurrentVisible,
    isPasswordVisible,
    isConfirmVisible,
  ];
}

import 'package:equatable/equatable.dart';

import 'auth_request_status.dart';

/// حالة تعيين كلمة المرور الجديدة: الحفظ، وإظهار كل حقل.
class ResetPasswordState extends Equatable {
  const ResetPasswordState({
    this.status = AuthRequestStatus.idle,
    this.isPasswordVisible = false,
    this.isConfirmVisible = false,
  });

  final AuthRequestStatus status;
  final bool isPasswordVisible;
  final bool isConfirmVisible;

  bool get isSubmitting => status == AuthRequestStatus.submitting;

  ResetPasswordState copyWith({
    AuthRequestStatus? status,
    bool? isPasswordVisible,
    bool? isConfirmVisible,
  }) => ResetPasswordState(
    status: status ?? this.status,
    isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
    isConfirmVisible: isConfirmVisible ?? this.isConfirmVisible,
  );

  @override
  List<Object> get props => [status, isPasswordVisible, isConfirmVisible];
}

import 'package:equatable/equatable.dart';

import '../model/contact_target_model.dart';
import 'auth_request_status.dart';

/// حالة شاشة استعادة الحساب: الوسيلة المختارة وحالة الإرسال.
class RecoverAccountState extends Equatable {
  const RecoverAccountState({
    this.channel = ContactChannel.phone,
    this.status = AuthRequestStatus.idle,
    this.target,
  });

  final ContactChannel channel;
  final AuthRequestStatus status;

  /// الوجهة التي أُرسل إليها الرمز، تنتقل لشاشة التحقق بعد النجاح.
  final ContactTargetModel? target;

  bool get isSubmitting => status == AuthRequestStatus.submitting;

  RecoverAccountState copyWith({
    ContactChannel? channel,
    AuthRequestStatus? status,
    ContactTargetModel? target,
  }) => RecoverAccountState(
    channel: channel ?? this.channel,
    status: status ?? this.status,
    target: target ?? this.target,
  );

  @override
  List<Object?> get props => [channel, status, target];
}

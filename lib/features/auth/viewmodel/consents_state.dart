import 'package:equatable/equatable.dart';

import 'auth_request_status.dart';

/// حالة الموافقات: مربعا ولي الأمر والطالب، وحالة الإرسال.
class ConsentsState extends Equatable {
  const ConsentsState({
    this.guardianAccepted = false,
    this.studentAccepted = false,
    this.status = AuthRequestStatus.idle,
  });

  final bool guardianAccepted;
  final bool studentAccepted;
  final AuthRequestStatus status;

  /// المربعان إلزاميان، فالزر معطّل حتى يُحدَّدا معاً.
  bool get canSubmit => guardianAccepted && studentAccepted;

  bool get isSubmitting => status == AuthRequestStatus.submitting;

  ConsentsState copyWith({
    bool? guardianAccepted,
    bool? studentAccepted,
    AuthRequestStatus? status,
  }) => ConsentsState(
    guardianAccepted: guardianAccepted ?? this.guardianAccepted,
    studentAccepted: studentAccepted ?? this.studentAccepted,
    status: status ?? this.status,
  );

  @override
  List<Object> get props => [guardianAccepted, studentAccepted, status];
}

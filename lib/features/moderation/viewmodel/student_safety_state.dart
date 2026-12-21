import 'package:equatable/equatable.dart';

/// آخر إجراء أمان اكتمل، لتعرض الشاشة رسالته (والحظر يُخرج من الصفحة).
enum SafetyOutcome { reported, blocked, failed }

/// حالة البلاغ والحظر في صفحة طالب.
class StudentSafetyState extends Equatable {
  const StudentSafetyState({this.isBusy = false, this.outcome});

  final bool isBusy;
  final SafetyOutcome? outcome;

  @override
  List<Object?> get props => [isBusy, outcome];
}

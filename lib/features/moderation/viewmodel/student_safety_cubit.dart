import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/moderation_repository.dart';
import '../model/blocked_student_model.dart';
import '../model/student_report_model.dart';
import 'student_safety_state.dart';

/// البلاغ عن طالب وحظره من صفحة التطابق أو ملفه العام.
class StudentSafetyCubit extends Cubit<StudentSafetyState> {
  StudentSafetyCubit(this._moderation) : super(const StudentSafetyState());

  final ModerationRepository _moderation;

  Future<void> report(String studentId, StudentReportModel report) =>
      _run(SafetyOutcome.reported, () {
        return _moderation.reportStudent(studentId, report);
      });

  Future<void> block(BlockedStudentModel student) =>
      _run(SafetyOutcome.blocked, () => _moderation.blockStudent(student));

  Future<void> _run(SafetyOutcome done, Future<void> Function() action) async {
    if (state.isBusy) return;
    emit(const StudentSafetyState(isBusy: true));
    try {
      await action();
      if (!isClosed) emit(StudentSafetyState(outcome: done));
    } catch (_) {
      if (!isClosed) {
        emit(const StudentSafetyState(outcome: SafetyOutcome.failed));
      }
    }
  }
}

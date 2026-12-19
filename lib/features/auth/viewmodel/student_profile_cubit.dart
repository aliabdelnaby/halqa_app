import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/auth_repository.dart';
import '../model/student_profile_model.dart';
import 'auth_request_status.dart';
import 'student_profile_state.dart';

/// يدير إكمال الملف التعليمي وحفظه.
class StudentProfileCubit extends Cubit<StudentProfileState> {
  StudentProfileCubit(this._repository) : super(const StudentProfileState());

  final AuthRepository _repository;

  void birthDateChanged(DateTime date) => emit(state.copyWith(birthDate: date));

  void stageChanged(EducationStage stage) {
    if (stage == state.stage) return;
    emit(state.copyWith(stage: stage, clearGrade: true));
  }

  void gradeChanged(int grade) => emit(state.copyWith(grade: grade));

  /// يُستدعى بعد نجاح التحقق من النموذج، فالحقول المطلوبة مختارة حتماً.
  Future<void> submit({
    required String displayName,
    String? classSection,
    String? schoolName,
  }) async {
    final (birthDate, stage, grade) = (
      state.birthDate,
      state.stage,
      state.grade,
    );
    if (state.isSubmitting || birthDate == null) return;
    if (stage == null || grade == null) return;
    String? optional(String? v) =>
        (v == null || v.trim().isEmpty) ? null : v.trim();
    emit(state.copyWith(status: AuthRequestStatus.submitting));
    try {
      await _repository.saveStudentProfile(
        StudentProfileModel(
          displayName: displayName.trim(),
          birthDate: birthDate,
          stage: stage,
          grade: grade,
          classSection: optional(classSection),
          schoolName: optional(schoolName),
        ),
      );
      if (!isClosed) emit(state.copyWith(status: AuthRequestStatus.success));
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: AuthRequestStatus.failure));
    }
  }
}

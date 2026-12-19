import 'package:equatable/equatable.dart';

import '../model/student_profile_model.dart';
import 'auth_request_status.dart';

/// حالة الملف التعليمي: الاختيارات التي لا تُكتب نصاً، وحالة الحفظ.
class StudentProfileState extends Equatable {
  const StudentProfileState({
    this.birthDate,
    this.stage,
    this.grade,
    this.status = AuthRequestStatus.idle,
  });

  final DateTime? birthDate;
  final EducationStage? stage;
  final int? grade;
  final AuthRequestStatus status;

  bool get isSubmitting => status == AuthRequestStatus.submitting;

  /// [clearGrade] لأن تغيير المرحلة يُبطل الصف المختار.
  StudentProfileState copyWith({
    DateTime? birthDate,
    EducationStage? stage,
    int? grade,
    bool clearGrade = false,
    AuthRequestStatus? status,
  }) => StudentProfileState(
    birthDate: birthDate ?? this.birthDate,
    stage: stage ?? this.stage,
    grade: clearGrade ? null : grade ?? this.grade,
    status: status ?? this.status,
  );

  @override
  List<Object?> get props => [birthDate, stage, grade, status];
}

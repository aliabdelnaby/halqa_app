import 'package:equatable/equatable.dart';

import '../../auth/model/registration_model.dart';
import '../../auth/model/student_profile_model.dart';

/// شرائح تصفية قائمة الطلاب، وتُطبَّق على الخادم لأن القائمة على صفحات.
enum AdminStudentFilter { all, male, female, suspended }

/// طالب في قائمة المدير: الاسم والمرحلة والجنس، وحالة الإيقاف، وعدد
/// تبادلاته المكتملة وبلاغاته المفتوحة.
class AdminStudentModel extends Equatable {
  const AdminStudentModel({
    required this.id,
    required this.username,
    required this.name,
    required this.gender,
    this.stage,
    this.grade,
    this.suspended = false,
    this.exchanges = 0,
    this.openReports = 0,
  });

  factory AdminStudentModel.fromMap(Map<String, dynamic> map) =>
      AdminStudentModel(
        id: map['id'] as String,
        username: map['username'] as String,
        name: map['display_name'] as String? ?? map['username'] as String,
        gender: StudentGender.values.byName(map['gender'] as String),
        stage: EducationStage.values.asNameMap()[map['stage']],
        grade: map['grade'] as int?,
        suspended: map['suspended'] as bool? ?? false,
        exchanges: map['exchanges'] as int? ?? 0,
        openReports: map['open_reports'] as int? ?? 0,
      );

  final String id;
  final String username;
  final String name;
  final StudentGender gender;
  final EducationStage? stage;
  final int? grade;
  final bool suspended;
  final int exchanges;
  final int openReports;

  /// يطابق البحث باسم المستخدم أو الاسم، بلا اعتبار لحالة الحروف.
  bool matches(String query) {
    final q = query.trim().toLowerCase().replaceFirst('@', '');
    return q.isEmpty ||
        username.toLowerCase().contains(q) ||
        name.toLowerCase().contains(q);
  }

  AdminStudentModel copyWith({
    bool? suspended,
    EducationStage? stage,
    int? grade,
  }) => AdminStudentModel(
    id: id,
    username: username,
    name: name,
    gender: gender,
    stage: stage ?? this.stage,
    grade: grade ?? this.grade,
    suspended: suspended ?? this.suspended,
    exchanges: exchanges,
    openReports: openReports,
  );

  @override
  List<Object?> get props => [
    id,
    username,
    name,
    gender,
    stage,
    grade,
    suspended,
    exchanges,
    openReports,
  ];
}

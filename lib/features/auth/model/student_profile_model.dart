import 'package:equatable/equatable.dart';

/// المراحل الدراسية في النظام السعودي، وعدد صفوف كل مرحلة.
enum EducationStage {
  primary(6),
  intermediate(3),
  secondary(3);

  const EducationStage(this.gradeCount);

  final int gradeCount;
}

/// الملف التعليمي الذي يكمله الطالب بعد التحقق من وسيلة التواصل.
/// تاريخ الميلاد للاستخدام الداخلي في المطابقة فقط، ولا يظهر في الملف العام.
class StudentProfileModel extends Equatable {
  const StudentProfileModel({
    required this.displayName,
    required this.birthDate,
    required this.stage,
    required this.grade,
    this.classSection,
    this.schoolName,
  });

  factory StudentProfileModel.fromMap(Map<String, dynamic> map) =>
      StudentProfileModel(
        displayName: map['display_name'] as String,
        birthDate: DateTime.parse(map['birth_date'] as String),
        stage: EducationStage.values.byName(map['stage'] as String),
        grade: map['grade'] as int,
        classSection: map['class_section'] as String?,
        schoolName: map['school_name'] as String?,
      );

  final String displayName;
  final DateTime birthDate;
  final EducationStage stage;

  /// رقم الصف داخل المرحلة، من 1 إلى [EducationStage.gradeCount].
  final int grade;
  final String? classSection;
  final String? schoolName;

  Map<String, dynamic> toMap() => {
    'display_name': displayName,
    // التاريخ وحده بلا وقت، حتى لا يتغير اليوم مع فارق التوقيت.
    'birth_date': birthDate.toIso8601String().substring(0, 10),
    'stage': stage.name,
    'grade': grade,
    'class_section': classSection,
    'school_name': schoolName,
  };

  @override
  List<Object?> get props => [
    displayName,
    birthDate,
    stage,
    grade,
    classSection,
    schoolName,
  ];
}

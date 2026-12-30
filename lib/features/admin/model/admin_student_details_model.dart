import 'package:equatable/equatable.dart';

import '../../moderation/model/student_report_model.dart';
import 'admin_report_model.dart';
import 'admin_student_model.dart';

/// بلاغ على الطالب في صفحة بياناته.
class AdminStudentReportModel extends Equatable {
  const AdminStudentReportModel({
    required this.id,
    required this.reason,
    required this.status,
    required this.createdAt,
    this.note,
  });

  factory AdminStudentReportModel.fromMap(Map<String, dynamic> map) =>
      AdminStudentReportModel(
        id: map['id'] as String,
        reason: ReportReason.values.byName(map['reason'] as String),
        status: AdminReportStatus.values.byName(map['status'] as String),
        createdAt: DateTime.parse(map['created_at'] as String).toLocal(),
        note: map['note'] as String?,
      );

  final String id;
  final ReportReason reason;
  final AdminReportStatus status;
  final DateTime createdAt;
  final String? note;

  @override
  List<Object?> get props => [id, reason, status, createdAt, note];
}

/// صفحة «بيانات الطالب» عند المدير: الأساسيات، وتاريخ الانضمام، والأرقام،
/// والمهارات بأسمائها، والبلاغات عليه الأحدث أولاً.
class AdminStudentDetailsModel extends Equatable {
  const AdminStudentDetailsModel({
    required this.student,
    required this.joinedAt,
    this.sessions = 0,
    this.rating,
    this.teach = const [],
    this.learn = const [],
    this.reports = const [],
  });

  factory AdminStudentDetailsModel.fromMap(Map<String, dynamic> map) {
    final reports = [
      for (final r in map['reports'] as List<dynamic>? ?? const [])
        AdminStudentReportModel.fromMap(r as Map<String, dynamic>),
    ];
    return AdminStudentDetailsModel(
      student: AdminStudentModel.fromMap({
        ...map,
        'open_reports': reports
            .where((r) => r.status == AdminReportStatus.open)
            .length,
      }),
      joinedAt: DateTime.parse(map['created_at'] as String).toLocal(),
      sessions: map['sessions'] as int? ?? 0,
      rating: (map['rating'] as num?)?.toDouble(),
      teach: List<String>.from(map['teach'] as List<dynamic>? ?? const []),
      learn: List<String>.from(map['learn'] as List<dynamic>? ?? const []),
      reports: reports,
    );
  }

  final AdminStudentModel student;
  final DateTime joinedAt;

  /// الجلسات غير الملغاة (القادمة والمكتملة).
  final int sessions;

  /// null بلا تقييمات فيظهر «جديد».
  final double? rating;
  final List<String> teach;
  final List<String> learn;
  final List<AdminStudentReportModel> reports;

  AdminStudentDetailsModel copyWith({AdminStudentModel? student}) =>
      AdminStudentDetailsModel(
        student: student ?? this.student,
        joinedAt: joinedAt,
        sessions: sessions,
        rating: rating,
        teach: teach,
        learn: learn,
        reports: reports,
      );

  @override
  List<Object?> get props => [
    student,
    joinedAt,
    sessions,
    rating,
    teach,
    learn,
    reports,
  ];
}

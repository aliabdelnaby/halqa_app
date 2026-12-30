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

/// مهارة في صفحة الطالب عند المدير. المكتوبة بـ«أخرى» ([custom]) وحدها تُحذف
/// لأنها تُحفظ بلا مراجعة.
class AdminStudentSkillModel extends Equatable {
  const AdminStudentSkillModel({
    required this.id,
    required this.title,
    this.custom = false,
  });

  factory AdminStudentSkillModel.fromMap(Map<String, dynamic> map) =>
      AdminStudentSkillModel(
        id: map['id'] as String,
        title: map['title'] as String? ?? '',
        custom: map['custom'] as bool? ?? false,
      );

  final String id;
  final String title;
  final bool custom;

  @override
  List<Object?> get props => [id, title, custom];
}

/// صفحة «بيانات الطالب» عند المدير: الأساسيات، وتاريخ الانضمام، والأرقام (ومنها مرات الغياب)،
/// والمهارات بأسمائها، والبلاغات عليه الأحدث أولاً.
class AdminStudentDetailsModel extends Equatable {
  const AdminStudentDetailsModel({
    required this.student,
    required this.joinedAt,
    this.bio,
    this.sessions = 0,
    this.noShows = 0,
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
      bio: switch ((map['bio'] as String?)?.trim()) {
        final b? when b.isNotEmpty => b,
        _ => null,
      },
      sessions: map['sessions'] as int? ?? 0,
      noShows: map['no_shows'] as int? ?? 0,
      rating: (map['rating'] as num?)?.toDouble(),
      teach: _skills(map['teach']),
      learn: _skills(map['learn']),
      reports: reports,
    );
  }

  final AdminStudentModel student;
  final DateTime joinedAt;

  /// النبذة العامة التي يراها الزملاء، وnull إن لم يكتبها أو مسحها المدير.
  final String? bio;

  /// الجلسات غير الملغاة (القادمة والمكتملة).
  final int sessions;

  /// الجلسات التي ألغاها زميله بـ«زميلي لم يحضر».
  final int noShows;

  /// null بلا تقييمات فيظهر «جديد».
  final double? rating;
  final List<AdminStudentSkillModel> teach;
  final List<AdminStudentSkillModel> learn;

  static List<AdminStudentSkillModel> _skills(Object? list) => [
    for (final s in list as List<dynamic>? ?? const [])
      AdminStudentSkillModel.fromMap(s as Map<String, dynamic>),
  ];
  final List<AdminStudentReportModel> reports;

  AdminStudentDetailsModel copyWith({AdminStudentModel? student}) =>
      AdminStudentDetailsModel(
        student: student ?? this.student,
        joinedAt: joinedAt,
        bio: bio,
        sessions: sessions,
        noShows: noShows,
        rating: rating,
        teach: teach,
        learn: learn,
        reports: reports,
      );

  @override
  List<Object?> get props => [
    student,
    joinedAt,
    bio,
    sessions,
    noShows,
    rating,
    teach,
    learn,
    reports,
  ];
}

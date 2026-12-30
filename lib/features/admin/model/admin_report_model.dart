import 'package:equatable/equatable.dart';

import '../../moderation/model/student_report_model.dart';

/// حالة البلاغ عند المدير: مفتوح حتى يراجعه فيغلقه.
enum AdminReportStatus { open, closed }

/// بلاغ طالب عن زميل كما يراه المدير في لوحته: السبب، والطرفان، وحالة إيقاف
/// المُبلَّغ عنه. الطرف المحذوف حسابه بلا اسم.
class AdminReportModel extends Equatable {
  const AdminReportModel({
    required this.id,
    required this.reason,
    required this.status,
    required this.createdAt,
    this.note,
    this.closedAt,
    this.reporterUsername,
    this.reportedId,
    this.reportedUsername,
    this.reportedName,
    this.reportedSuspended = false,
    this.reportedOpenReports = 0,
    this.chatSessions = 0,
  });

  factory AdminReportModel.fromMap(Map<String, dynamic> map) =>
      AdminReportModel(
        id: map['id'] as String,
        reason: ReportReason.values.byName(map['reason'] as String),
        status: AdminReportStatus.values.byName(map['status'] as String),
        createdAt: DateTime.parse(map['created_at'] as String).toLocal(),
        note: map['note'] as String?,
        closedAt: switch (map['closed_at']) {
          final String at => DateTime.parse(at).toLocal(),
          _ => null,
        },
        reporterUsername: map['reporter_username'] as String?,
        reportedId: map['reported_id'] as String?,
        reportedUsername: map['reported_username'] as String?,
        reportedName: map['reported_name'] as String?,
        reportedSuspended: map['reported_suspended'] as bool? ?? false,
        reportedOpenReports: map['reported_open_reports'] as int? ?? 0,
        chatSessions: map['chat_sessions'] as int? ?? 0,
      );

  final String id;
  final ReportReason reason;
  final AdminReportStatus status;
  final DateTime createdAt;
  final String? note;
  final DateTime? closedAt;
  final String? reporterUsername;
  final String? reportedId;
  final String? reportedUsername;
  final String? reportedName;
  final bool reportedSuspended;

  /// بلاغات المُبلَّغ عنه المفتوحة كلها (هذا منها إن كان مفتوحاً).
  final int reportedOpenReports;

  /// جلسات الطرفين التي فيها رسائل؛ صفر يُخفي «عرض المحادثة».
  final int chatSessions;

  bool get isOpen => status == AdminReportStatus.open;

  /// الإيقاف ممكن ما دام حساب المُبلَّغ عنه موجوداً.
  bool get canSuspend => reportedId != null;

  AdminReportModel copyWith({
    AdminReportStatus? status,
    DateTime? closedAt,
    bool? reportedSuspended,
    int? reportedOpenReports,
  }) => AdminReportModel(
    id: id,
    reason: reason,
    status: status ?? this.status,
    createdAt: createdAt,
    note: note,
    closedAt: closedAt ?? this.closedAt,
    reporterUsername: reporterUsername,
    reportedId: reportedId,
    reportedUsername: reportedUsername,
    reportedName: reportedName,
    reportedSuspended: reportedSuspended ?? this.reportedSuspended,
    reportedOpenReports: reportedOpenReports ?? this.reportedOpenReports,
    chatSessions: chatSessions,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'reason': reason.name,
    'status': status.name,
    'created_at': createdAt.toUtc().toIso8601String(),
    'note': note,
    'closed_at': closedAt?.toUtc().toIso8601String(),
    'reporter_username': reporterUsername,
    'reported_id': reportedId,
    'reported_username': reportedUsername,
    'reported_name': reportedName,
    'reported_suspended': reportedSuspended,
    'reported_open_reports': reportedOpenReports,
    'chat_sessions': chatSessions,
  };

  @override
  List<Object?> get props => [
    id,
    reason,
    status,
    createdAt,
    note,
    closedAt,
    reporterUsername,
    reportedId,
    reportedUsername,
    reportedName,
    reportedSuspended,
    reportedOpenReports,
    chatSessions,
  ];
}

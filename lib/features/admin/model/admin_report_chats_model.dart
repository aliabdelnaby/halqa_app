import 'package:equatable/equatable.dart';

/// جلسة بين طرفي البلاغ فيها رسائل: موعدها ومهارتاها، والملغاة بشارة.
class AdminChatSessionModel extends Equatable {
  const AdminChatSessionModel({
    required this.id,
    required this.startsAt,
    required this.firstSkill,
    required this.secondSkill,
    this.cancelled = false,
  });

  factory AdminChatSessionModel.fromMap(Map<String, dynamic> map) =>
      AdminChatSessionModel(
        id: map['id'] as String,
        startsAt: DateTime.parse(map['starts_at'] as String).toLocal(),
        firstSkill: map['first_skill'] as String,
        secondSkill: map['second_skill'] as String,
        cancelled: map['status'] == 'cancelled',
      );

  final String id;
  final DateTime startsAt;
  final String firstSkill;
  final String secondSkill;
  final bool cancelled;

  @override
  List<Object?> get props => [id, startsAt, firstSkill, secondSkill, cancelled];
}

/// محادثات بلاغ: الطرفان (الحساب المحذوف بلا اسم)، وجلساتهما الأحدث أولاً.
/// رسائل صاحب البلاغ تُعرض كـ«me» في الشات، والمُبلَّغ عنه كـ«peer».
class AdminReportChatsModel extends Equatable {
  const AdminReportChatsModel({
    required this.sessions,
    this.reporterId,
    this.reporterUsername,
    this.reportedId,
    this.reportedUsername,
  });

  factory AdminReportChatsModel.fromMap(Map<String, dynamic> map) =>
      AdminReportChatsModel(
        reporterId: map['reporter_id'] as String?,
        reporterUsername: map['reporter_username'] as String?,
        reportedId: map['reported_id'] as String?,
        reportedUsername: map['reported_username'] as String?,
        sessions: [
          for (final s in (map['sessions'] as List? ?? const []))
            AdminChatSessionModel.fromMap(s as Map<String, dynamic>),
        ],
      );

  final String? reporterId;
  final String? reporterUsername;
  final String? reportedId;
  final String? reportedUsername;
  final List<AdminChatSessionModel> sessions;

  @override
  List<Object?> get props => [
    reporterId,
    reporterUsername,
    reportedId,
    reportedUsername,
    sessions,
  ];
}

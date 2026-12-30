import 'package:equatable/equatable.dart';

import '../../auth/model/registration_model.dart';
import '../../moderation/model/support_report_model.dart';

/// طلب «تواصل مع فريق الدعم» كما يراه المدير: النوع والموضوع والتفاصيل
/// وصاحبه. صاحب الحساب المحذوف بلا اسم.
class AdminSupportRequestModel extends Equatable {
  const AdminSupportRequestModel({
    required this.id,
    required this.type,
    required this.subject,
    required this.details,
    required this.status,
    required this.createdAt,
    this.resolvedAt,
    this.reply,
    this.requesterId,
    this.requesterUsername,
    this.requesterName,
    this.requesterGender = StudentGender.male,
  });

  factory AdminSupportRequestModel.fromMap(Map<String, dynamic> map) =>
      AdminSupportRequestModel(
        id: map['id'] as String,
        type: SupportRequestType.values.byName(map['type'] as String),
        subject: map['subject'] as String,
        details: map['details'] as String,
        status: SupportReportStatus.values.byName(map['status'] as String),
        createdAt: DateTime.parse(map['created_at'] as String).toLocal(),
        resolvedAt: switch (map['resolved_at']) {
          final String at => DateTime.parse(at).toLocal(),
          _ => null,
        },
        reply: map['admin_reply'] as String?,
        requesterId: map['requester_id'] as String?,
        requesterUsername: map['requester_username'] as String?,
        requesterName: map['requester_name'] as String?,
        requesterGender:
            StudentGender.values.asNameMap()[map['requester_gender']] ??
            StudentGender.male,
      );

  final String id;
  final SupportRequestType type;
  final String subject;
  final String details;
  final SupportReportStatus status;
  final DateTime createdAt;
  final DateTime? resolvedAt;

  /// حد رد المدير كقيد العمود admin_reply.
  static const int maxReplyLength = 300;

  /// رد المدير مع «تم الحل»، يراه صاحب الطلب في «بلاغاتي».
  final String? reply;
  final String? requesterId;
  final String? requesterUsername;
  final String? requesterName;

  /// لصياغة نوع «الإبلاغ عن طالب/طالبة» كما كتبه صاحبه.
  final StudentGender requesterGender;

  bool get isOpen => status == SupportReportStatus.inReview;

  AdminSupportRequestModel copyWith({
    SupportReportStatus? status,
    DateTime? resolvedAt,
    String? reply,
  }) => AdminSupportRequestModel(
    id: id,
    type: type,
    subject: subject,
    details: details,
    status: status ?? this.status,
    createdAt: createdAt,
    resolvedAt: resolvedAt ?? this.resolvedAt,
    reply: reply ?? this.reply,
    requesterId: requesterId,
    requesterUsername: requesterUsername,
    requesterName: requesterName,
    requesterGender: requesterGender,
  );

  @override
  List<Object?> get props => [
    id,
    type,
    subject,
    details,
    status,
    createdAt,
    resolvedAt,
    reply,
    requesterId,
    requesterUsername,
    requesterName,
    requesterGender,
  ];
}

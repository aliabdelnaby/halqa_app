import 'package:equatable/equatable.dart';

/// نوع الطلب في نموذج «تواصل مع فريق الدعم»، بترتيب القائمة.
enum SupportRequestType {
  reportStudent,
  reportContent,
  technicalIssue,
  inquiry,
}

/// حالة البلاغ كما يراها الطالب في «بلاغاتي».
enum SupportReportStatus { inReview, resolved }

/// طلب دعم أو بلاغ أرسله الطالب إلى فريق الدعم والإشراف.
class SupportReportModel extends Equatable {
  const SupportReportModel({
    required this.id,
    required this.type,
    required this.subject,
    required this.createdAt,
    this.details = '',
    this.status = SupportReportStatus.inReview,
    this.reply,
  });

  /// حدود الحقلين في النموذج.
  static const int maxSubjectLength = 60;
  static const int maxDetailsLength = 300;

  /// رقم خط مساندة الطفل في زر «تحتاج مساعدة عاجلة؟».
  static const String childHelpline = '116111';

  final String id;
  final SupportRequestType type;
  final String subject;
  final String details;
  final SupportReportStatus status;
  final DateTime createdAt;

  /// رد فريق الدعم المكتوب مع «تم الحل» (اختياري).
  final String? reply;

  factory SupportReportModel.fromMap(Map<String, dynamic> map) =>
      SupportReportModel(
        id: map['id'] as String,
        type: SupportRequestType.values.byName(map['type'] as String),
        subject: map['subject'] as String,
        details: map['details'] as String? ?? '',
        status: SupportReportStatus.values.byName(map['status'] as String),
        createdAt: DateTime.parse(map['created_at'] as String),
        reply: map['admin_reply'] as String?,
      );

  Map<String, dynamic> toMap() => {
    'id': id,
    'type': type.name,
    'subject': subject,
    'details': details,
    'status': status.name,
    'created_at': createdAt.toIso8601String(),
    'admin_reply': reply,
  };

  @override
  List<Object?> get props => [
    id,
    type,
    subject,
    details,
    status,
    createdAt,
    reply,
  ];
}

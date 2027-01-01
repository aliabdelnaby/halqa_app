import 'package:equatable/equatable.dart';

/// أنواع الإشعارات في التصميم. كل نوع له نصه وأيقونته والصفحة التي يفتحها.
enum NotificationType {
  fullMatch,
  newRequest,
  sessionReminder,
  requestAccepted,
  ratingRequired,
  pointsEarned,
  requestRejected,
  skillApproved,
  reportUpdate,
  // ألغى الزميل جلسة قادمة (يكتبه الخادم من cancel_session).
  sessionCancelled,
  // سجّل الزميل أن الطالب لم يحضر الجلسة (من report_no_show).
  sessionMissed,
  // حذف المدير مهارة مكتوبة بـ«أخرى» لا تليق (من admin_delete_skill).
  skillRemoved,
  // إعلان من المدير لكل الطلاب أو لفئة منهم، بنصه كما كتبه.
  announcement,
  // مسح المدير نبذة الطالب لأنها لا تليق.
  bioRemoved,
  // أغلق المدير بلاغ قائمة ⋮ الذي أرسله الطالب، بلا ذكر الإجراء.
  reportReviewed,
}

/// مجموعة الإشعار في القائمة حسب وقته.
enum NotificationGroup {
  today,
  thisWeek,
  older;

  /// اليوم بالتقويم، ثم آخر سبعة أيام، ثم الأقدم.
  static NotificationGroup of(DateTime createdAt, DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    if (!createdAt.isBefore(today)) return NotificationGroup.today;
    final weekStart = DateTime(now.year, now.month, now.day - 6);
    return createdAt.isBefore(weekStart)
        ? NotificationGroup.older
        : NotificationGroup.thisWeek;
  }
}

/// إشعار واحد. الحقول الاختيارية تُملأ حسب النوع (اسم الزميل، النسبة...)،
/// والنص نفسه يُصاغ في الواجهة بلغة التطبيق وجنس الطالب.
class NotificationModel extends Equatable {
  const NotificationModel({
    required this.id,
    required this.type,
    required this.createdAt,
    this.isRead = false,
    this.peerUsername,
    this.targetId,
    this.matchScore,
    this.myTeachSkill,
    this.myLearnSkill,
    this.sessionAt,
    this.points,
    this.hasReply = false,
    this.announcementTitle,
    this.announcementBody,
  });

  final String id;
  final NotificationType type;
  final DateTime createdAt;
  final bool isRead;
  final String? peerUsername;

  /// معرّف ما يفتحه الإشعار (مثل التطابق).
  final String? targetId;
  final int? matchScore;
  final String? myTeachSkill;
  final String? myLearnSkill;
  final DateTime? sessionAt;
  final int? points;

  /// «تحديث على بلاغ» معه رد من فريق الدعم في «بلاغاتي».
  final bool hasReply;

  /// عنوان الإعلان ونصه كما كتبهما المدير (بلا ترجمة).
  final String? announcementTitle;
  final String? announcementBody;

  NotificationModel copyWith({bool? isRead}) => NotificationModel(
    id: id,
    type: type,
    createdAt: createdAt,
    isRead: isRead ?? this.isRead,
    peerUsername: peerUsername,
    targetId: targetId,
    matchScore: matchScore,
    myTeachSkill: myTeachSkill,
    myLearnSkill: myLearnSkill,
    sessionAt: sessionAt,
    points: points,
    hasReply: hasReply,
    announcementTitle: announcementTitle,
    announcementBody: announcementBody,
  );

  factory NotificationModel.fromMap(Map<String, dynamic> map) =>
      NotificationModel(
        id: map['id'] as String,
        type: NotificationType.values.byName(map['type'] as String),
        createdAt: DateTime.parse(map['created_at'] as String),
        isRead: map['is_read'] as bool? ?? false,
        peerUsername: map['peer_username'] as String?,
        targetId: map['target_id'] as String?,
        matchScore: map['match_score'] as int?,
        myTeachSkill: map['my_teach_skill'] as String?,
        myLearnSkill: map['my_learn_skill'] as String?,
        sessionAt: switch (map['session_at']) {
          final String value => DateTime.parse(value),
          _ => null,
        },
        points: map['points'] as int?,
        hasReply: map['has_reply'] as bool? ?? false,
        announcementTitle: map['title'] as String?,
        announcementBody: map['body'] as String?,
      );

  Map<String, dynamic> toMap() => {
    'id': id,
    'type': type.name,
    'created_at': createdAt.toIso8601String(),
    'is_read': isRead,
    'peer_username': peerUsername,
    'target_id': targetId,
    'match_score': matchScore,
    'my_teach_skill': myTeachSkill,
    'my_learn_skill': myLearnSkill,
    'session_at': sessionAt?.toIso8601String(),
    'points': points,
    'has_reply': hasReply,
    'title': announcementTitle,
    'body': announcementBody,
  };

  @override
  List<Object?> get props => [
    id,
    type,
    createdAt,
    isRead,
    peerUsername,
    targetId,
    matchScore,
    myTeachSkill,
    myLearnSkill,
    sessionAt,
    points,
    hasReply,
    announcementTitle,
    announcementBody,
  ];
}

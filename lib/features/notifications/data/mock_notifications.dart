import '../model/notification_model.dart';

/// إشعارات وهمية بنفس التصميم (بأسماء طلاب ذكور)، أوقاتها من [now].
/// أول اثنين غير مقروءين.
List<NotificationModel> mockNotifications(DateTime now) {
  final today = DateTime(now.year, now.month, now.day);
  // إشعارات اليوم لا تسبق منتصف الليل، فتبقى في «اليوم» أياً كانت الساعة.
  DateTime ago(Duration d) {
    final time = now.subtract(d);
    return time.isBefore(today) ? today : time;
  }

  DateTime daysAgo(int days, int hour, [int minute = 0]) =>
      DateTime(now.year, now.month, now.day - days, hour, minute);

  return [
    NotificationModel(
      id: 'n-1',
      type: NotificationType.fullMatch,
      createdAt: ago(const Duration(minutes: 10)),
      peerUsername: 'fahad_design',
      targetId: 'mock-1',
      matchScore: 96,
    ),
    NotificationModel(
      id: 'n-2',
      type: NotificationType.newRequest,
      createdAt: ago(const Duration(minutes: 15)),
      peerUsername: 'omar_eng',
      myTeachSkill: 'الفيزياء',
      myLearnSkill: 'التصميم الجرافيكي',
    ),
    NotificationModel(
      id: 'n-3',
      type: NotificationType.sessionReminder,
      createdAt: ago(const Duration(hours: 2)),
      isRead: true,
      peerUsername: 'fahad_design',
      sessionAt: DateTime(now.year, now.month, now.day, 17),
    ),
    NotificationModel(
      id: 'n-4',
      type: NotificationType.requestAccepted,
      createdAt: daysAgo(1, 16, 15),
      isRead: true,
      peerUsername: 'fahad_design',
      sessionAt: DateTime(now.year, now.month, now.day + 3, 17),
    ),
    NotificationModel(
      id: 'n-5',
      type: NotificationType.ratingRequired,
      createdAt: daysAgo(2, 18),
      isRead: true,
      peerUsername: 'omar_eng',
    ),
    NotificationModel(
      id: 'n-6',
      type: NotificationType.pointsEarned,
      createdAt: daysAgo(3, 19),
      isRead: true,
      points: 100,
    ),
    NotificationModel(
      id: 'n-7',
      type: NotificationType.requestRejected,
      createdAt: daysAgo(7, 15),
      isRead: true,
      peerUsername: 'omar_eng',
    ),
    NotificationModel(
      id: 'n-8',
      type: NotificationType.skillApproved,
      createdAt: daysAgo(14, 12),
      isRead: true,
    ),
    NotificationModel(
      id: 'n-9',
      type: NotificationType.reportUpdate,
      createdAt: daysAgo(21, 10),
      isRead: true,
      hasReply: true,
    ),
    NotificationModel(
      id: 'n-10',
      type: NotificationType.sessionCancelled,
      createdAt: daysAgo(25, 18),
      isRead: true,
      peerUsername: 'saad_math',
      sessionAt: daysAgo(24, 17),
    ),
  ];
}

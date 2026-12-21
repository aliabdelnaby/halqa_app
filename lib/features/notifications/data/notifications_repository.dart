import '../model/notification_model.dart';

/// إشعارات الطالب الحالي، الأحدث أولاً، وتعليمها مقروءة.
abstract interface class NotificationsRepository {
  Future<List<NotificationModel>> fetchNotifications();

  Future<void> markRead(String id);

  Future<void> markAllRead();
}

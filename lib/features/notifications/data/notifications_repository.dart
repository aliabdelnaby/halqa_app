import '../model/notification_model.dart';

/// إشعارات الطالب الحالي، الأحدث أولاً، وتعليمها مقروءة.
abstract interface class NotificationsRepository {
  Future<List<NotificationModel>> fetchNotifications();

  Future<void> markRead(String id);

  Future<void> markAllRead();

  /// هل يوجد إشعار غير مقروء، أول قيمة فوراً ثم مع كل تغيير (وصول إشعار
  /// أو قراءته)، لنقطة الجرس في الرؤوس.
  Stream<bool> watchHasUnread();
}

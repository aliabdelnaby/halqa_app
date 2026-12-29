import '../model/notification_model.dart';
import '../model/notifications_signal_model.dart';

/// إشعارات الطالب الحالي، الأحدث أولاً، وتعليمها مقروءة.
abstract interface class NotificationsRepository {
  Future<List<NotificationModel>> fetchNotifications();

  Future<void> markRead(String id);

  Future<void> markAllRead();

  /// حال الإشعارات، أول قيمة فوراً ثم مع كل تغيير (وصول إشعار أو قراءته):
  /// نقطة الجرس في الرؤوس، وإعادة تحميل الحساب عند وصول إشعار جديد.
  Stream<NotificationsSignalModel> watchSignal();
}

import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/notification_model.dart';

/// حالة صفحة الإشعارات. [now] لحظة التحميل، ومنها تُحسب المجموعات والأوقات.
class NotificationsState extends Equatable {
  NotificationsState({
    this.status = LoadStatus.loading,
    this.notifications = const [],
    DateTime? now,
  }) : now = now ?? DateTime.now();

  final LoadStatus status;
  final List<NotificationModel> notifications;
  final DateTime now;

  bool get hasUnread => notifications.any((n) => !n.isRead);

  /// المجموعات غير الفارغة بالترتيب، وكل منها بترتيب القائمة نفسه.
  List<(NotificationGroup, List<NotificationModel>)> get groups => [
    for (final group in NotificationGroup.values)
      if (notifications
              .where((n) => NotificationGroup.of(n.createdAt, now) == group)
              .toList()
          case final items when items.isNotEmpty)
        (group, items),
  ];

  NotificationsState copyWith({
    LoadStatus? status,
    List<NotificationModel>? notifications,
    DateTime? now,
  }) => NotificationsState(
    status: status ?? this.status,
    notifications: notifications ?? this.notifications,
    now: now ?? this.now,
  );

  @override
  List<Object?> get props => [status, notifications, now];
}

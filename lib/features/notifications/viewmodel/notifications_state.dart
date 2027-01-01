import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../../../core/utils/paged_items.dart';
import '../model/notification_model.dart';

/// حالة صفحة الإشعارات. [now] لحظة التحميل، ومنها تُحسب المجموعات والأوقات.
class NotificationsState extends Equatable {
  NotificationsState({
    this.status = LoadStatus.loading,
    this.page = const PagedItems(),
    DateTime? now,
  }) : now = now ?? DateTime.now();

  final LoadStatus status;

  /// الأحدث أولاً، صفحةً بعد صفحة.
  final PagedItems<NotificationModel> page;
  final DateTime now;

  List<NotificationModel> get notifications => page.items;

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
    PagedItems<NotificationModel>? page,
    DateTime? now,
  }) => NotificationsState(
    status: status ?? this.status,
    page: page ?? this.page,
    now: now ?? this.now,
  );

  @override
  List<Object?> get props => [status, page, now];
}

import 'dart:async';

import '../../../core/utils/paged_items.dart';
import '../model/notification_model.dart';
import '../model/notifications_signal_model.dart';
import 'mock_notifications.dart';
import 'notifications_repository.dart';

/// إشعارات وهمية في الذاكرة حتى يُغلق التطبيق، وحالة القراءة تُحفظ فيها.
/// مع [notifications] فارغة تظهر حالة «لا توجد إشعارات بعد».
class MockNotificationsRepository implements NotificationsRepository {
  MockNotificationsRepository({
    this.delay = const Duration(milliseconds: 500),
    List<NotificationModel>? notifications,
  }) : _items = notifications;

  final Duration delay;

  /// تُبنى عند أول تحميل حتى تُحسب أوقاتها من لحظته.
  List<NotificationModel>? _items;

  List<NotificationModel> get _list =>
      _items ??= mockNotifications(DateTime.now());

  final _changes = StreamController<void>.broadcast();

  NotificationsSignalModel get _signal => NotificationsSignalModel(
    hasUnread: _list.any((n) => !n.isRead),
    latestId: _list.isEmpty ? null : _list.first.id,
  );

  @override
  Future<PageResult<NotificationModel>> fetchNotifications({
    int offset = 0,
    int limit = PageResult.size,
  }) async {
    await Future<void>.delayed(delay);
    return PageResult.slice(_list, offset, limit);
  }

  @override
  Future<void> markRead(String id) async {
    await Future<void>.delayed(delay);
    _items = [for (final n in _list) n.id == id ? n.copyWith(isRead: true) : n];
    _changes.add(null);
  }

  @override
  Future<void> markAllRead() async {
    await Future<void>.delayed(delay);
    _items = [for (final n in _list) n.copyWith(isRead: true)];
    _changes.add(null);
  }

  @override
  Stream<NotificationsSignalModel> watchSignal() async* {
    yield _signal;
    yield* _changes.stream.map((_) => _signal);
  }
}

import 'dart:async';

import '../model/notification_model.dart';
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

  bool get _hasUnread => _list.any((n) => !n.isRead);

  @override
  Future<List<NotificationModel>> fetchNotifications() async {
    await Future<void>.delayed(delay);
    return List.unmodifiable(_list);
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
  Stream<bool> watchHasUnread() async* {
    yield _hasUnread;
    yield* _changes.stream.map((_) => _hasUnread);
  }
}

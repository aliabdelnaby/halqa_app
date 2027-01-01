import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

import 'package:halqa_app/core/utils/paged_items.dart';
import 'package:halqa_app/features/notifications/data/mock_notifications_repository.dart';
import 'package:halqa_app/features/notifications/data/notifications_repository.dart';
import 'package:halqa_app/features/notifications/model/notification_model.dart';
import 'package:halqa_app/features/notifications/model/notifications_signal_model.dart';
import 'package:halqa_app/features/notifications/viewmodel/unread_notifications_cubit.dart';

/// مستودع نتحكم في إشاراته، كأنها تصل من Realtime.
class _SignalNotifications implements NotificationsRepository {
  final signals = StreamController<NotificationsSignalModel>();

  @override
  Future<PageResult<NotificationModel>> fetchNotifications({
    int offset = 0,
    int limit = PageResult.size,
  }) async => const PageResult([], hasMore: false);

  @override
  Future<void> markRead(String id) async {}

  @override
  Future<void> markAllRead() async {}

  @override
  Stream<NotificationsSignalModel> watchSignal() => signals.stream;
}

void main() {
  test('النقطة تظهر مع غير المقروء، وتختفي بعد «قراءة الكل»', () async {
    final repository = MockNotificationsRepository(delay: Duration.zero);
    final cubit = UnreadNotificationsCubit(repository);
    await pumpEventQueue();
    expect(cubit.state, isTrue);

    await repository.markAllRead();
    await pumpEventQueue();
    expect(cubit.state, isFalse);
    await cubit.close();
  });

  test('بلا إشعارات لا نقطة', () async {
    final cubit = UnreadNotificationsCubit(
      MockNotificationsRepository(delay: Duration.zero, notifications: []),
    );
    await pumpEventQueue();
    expect(cubit.state, isFalse);
    await cubit.close();
  });

  test('الإشعار الجديد فقط يستدعي التحديث، لا أول قيمة ولا القراءة', () async {
    final repository = _SignalNotifications();
    var arrivals = 0;
    final cubit = UnreadNotificationsCubit(repository);
    cubit.arrivals.listen((_) => arrivals++);

    repository.signals.add(
      const NotificationsSignalModel(hasUnread: false, latestId: 'n1'),
    );
    await pumpEventQueue();
    expect(arrivals, 0);

    repository.signals.add(
      const NotificationsSignalModel(hasUnread: true, latestId: 'n2'),
    );
    await pumpEventQueue();
    expect(arrivals, 1);
    expect(cubit.state, isTrue);

    // قراءته لا تغيّر أحدث إشعار، فلا تحديث.
    repository.signals.add(
      const NotificationsSignalModel(hasUnread: false, latestId: 'n2'),
    );
    await pumpEventQueue();
    expect(arrivals, 1);
    expect(cubit.state, isFalse);
    await cubit.close();
  });

  test('أول إشعار يصل لحساب بلا إشعارات يستدعي التحديث', () async {
    final repository = _SignalNotifications();
    var arrivals = 0;
    final cubit = UnreadNotificationsCubit(repository);
    cubit.arrivals.listen((_) => arrivals++);
    repository.signals.add(const NotificationsSignalModel(hasUnread: false));
    await pumpEventQueue();
    repository.signals.add(
      const NotificationsSignalModel(hasUnread: true, latestId: 'n1'),
    );
    await pumpEventQueue();
    expect(arrivals, 1);
    await cubit.close();
  });
}

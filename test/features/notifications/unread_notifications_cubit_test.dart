import 'package:flutter_test/flutter_test.dart';

import 'package:halqa_app/features/notifications/data/mock_notifications_repository.dart';
import 'package:halqa_app/features/notifications/viewmodel/unread_notifications_cubit.dart';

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
}

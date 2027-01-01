import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/core/utils/paged_items.dart';
import 'package:halqa_app/features/notifications/data/notifications_repository.dart';
import 'package:halqa_app/features/notifications/model/notification_model.dart';
import 'package:halqa_app/features/notifications/model/notifications_signal_model.dart';
import 'package:halqa_app/features/notifications/viewmodel/unread_notifications_cubit.dart';
import 'package:halqa_app/features/notifications/widgets/notification_arrival_listener.dart';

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
  testWidgets('الصفحة المفتوحة تعيد التحميل مع الإشعار الجديد فقط', (
    tester,
  ) async {
    final repository = _SignalNotifications();
    var reloads = 0;
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => UnreadNotificationsCubit(repository),
        child: NotificationArrivalListener(
          onArrival: (_) => reloads++,
          child: const SizedBox(),
        ),
      ),
    );

    repository.signals.add(
      const NotificationsSignalModel(hasUnread: false, latestId: 'n1'),
    );
    await tester.pump();
    expect(reloads, 0);

    repository.signals.add(
      const NotificationsSignalModel(hasUnread: true, latestId: 'n2'),
    );
    await tester.pump();
    expect(reloads, 1);

    // بعد إغلاق الصفحة لا استدعاء.
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => UnreadNotificationsCubit(_SignalNotifications()),
        child: const SizedBox(),
      ),
    );
    repository.signals.add(
      const NotificationsSignalModel(hasUnread: true, latestId: 'n3'),
    );
    await tester.pump();
    expect(reloads, 1);
  });
}

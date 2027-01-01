import 'package:flutter_test/flutter_test.dart';

import 'package:halqa_app/features/notifications/data/mock_notifications.dart';
import 'package:halqa_app/features/notifications/data/mock_notifications_repository.dart';
import 'package:halqa_app/features/notifications/data/notifications_repository.dart';
import 'package:halqa_app/features/notifications/model/notification_model.dart';
import 'package:halqa_app/features/notifications/viewmodel/notifications_cubit.dart';

/// يحمّل القائمة لكن يفشل في حفظ القراءة.
class _FailingMarks extends MockNotificationsRepository {
  _FailingMarks() : super(delay: Duration.zero);

  @override
  Future<void> markAllRead() async => throw Exception();
}

void main() {
  final now = DateTime(2026, 12, 21, 12);

  test('المجموعات: اليوم ثم هذا الأسبوع ثم أقدم', () {
    expect(
      NotificationGroup.of(DateTime(2026, 12, 21), now),
      NotificationGroup.today,
    );
    expect(
      NotificationGroup.of(DateTime(2026, 12, 20, 23), now),
      NotificationGroup.thisWeek,
    );
    expect(
      NotificationGroup.of(DateTime(2026, 12, 15), now),
      NotificationGroup.thisWeek,
    );
    expect(
      NotificationGroup.of(DateTime(2026, 12, 14, 23), now),
      NotificationGroup.older,
    );
  });

  test('البيانات الوهمية: ثلاث مجموعات، وأول اثنين غير مقروءين', () {
    final items = mockNotifications(now);
    final groups = items.map((n) => NotificationGroup.of(n.createdAt, now));
    expect(groups.where((g) => g == NotificationGroup.today), hasLength(3));
    expect(groups.where((g) => g == NotificationGroup.thisWeek), hasLength(3));
    expect(groups.where((g) => g == NotificationGroup.older), hasLength(4));
    expect(items.where((n) => !n.isRead).map((n) => n.id), ['n-1', 'n-2']);
  });

  test('إشعارات اليوم تبقى في «اليوم» بعد منتصف الليل مباشرة', () {
    final midnight = DateTime(2026, 12, 21, 0, 5);
    final today = mockNotifications(midnight).take(3);
    for (final n in today) {
      expect(
        NotificationGroup.of(n.createdAt, midnight),
        NotificationGroup.today,
      );
    }
  });

  test('تعليم إشعار ثم الكل مقروءاً يُحفظ في المستودع', () async {
    final NotificationsRepository repository = MockNotificationsRepository(
      delay: Duration.zero,
    );
    final cubit = NotificationsCubit(repository, clock: () => now);
    await cubit.load();
    expect(cubit.state.hasUnread, isTrue);

    await cubit.markRead('n-1');
    expect(cubit.state.notifications.first.isRead, isTrue);
    expect(cubit.state.hasUnread, isTrue);

    expect(await cubit.markAllRead(), isTrue);
    expect(cubit.state.hasUnread, isFalse);
    final reloaded = await repository.fetchNotifications();
    expect(reloaded.items.every((n) => n.isRead), isTrue);
    await cubit.close();
  });

  test('فشل «قراءة الكل» يعيد الحالة السابقة', () async {
    final cubit = NotificationsCubit(_FailingMarks(), clock: () => now);
    await cubit.load();
    expect(await cubit.markAllRead(), isFalse);
    expect(cubit.state.hasUnread, isTrue);
    await cubit.close();
  });

  test('fromMap/toMap', () {
    final n = mockNotifications(now)[3];
    expect(NotificationModel.fromMap(n.toMap()), n);
  });

  test('has_reply يصل من الخادم مع «تحديث على بلاغ»', () {
    final report = mockNotifications(now)
        .firstWhere((n) => n.type == NotificationType.reportUpdate);
    expect(report.hasReply, isTrue);
    expect(NotificationModel.fromMap(report.toMap()), report);
    final map = report.toMap()..remove('has_reply');
    expect(NotificationModel.fromMap(map).hasReply, isFalse);
  });

  test('«حذف مهارة» يصل باسم المهارة في حقل نوعها', () {
    final n = NotificationModel.fromMap({
      'id': 'n-removed',
      'type': 'skillRemoved',
      'created_at': now.toIso8601String(),
      'my_learn_skill': 'تعديل الصور',
    });
    expect(n.type, NotificationType.skillRemoved);
    expect(n.myLearnSkill, 'تعديل الصور');
    expect(n.myTeachSkill, isNull);
  });

  test('إشعار حذف النبذة من الخادم', () {
    final n = NotificationModel.fromMap({
      'id': 'n-bio',
      'type': 'bioRemoved',
      'created_at': now.toIso8601String(),
    });
    expect(n.type, NotificationType.bioRemoved);
  });

  test('إشعار مراجعة البلاغ من الخادم يُقرأ في مكانه', () {
    final n = NotificationModel.fromMap({
      'id': 'n-reviewed',
      'type': 'reportReviewed',
      'created_at': now.toIso8601String(),
    });
    expect(n.type, NotificationType.reportReviewed);
  });
}

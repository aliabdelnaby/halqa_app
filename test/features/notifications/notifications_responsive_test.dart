import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/core/utils/paged_items.dart';
import 'package:halqa_app/features/auth/model/registration_model.dart';
import 'package:halqa_app/features/notifications/data/mock_notifications_repository.dart';
import 'package:halqa_app/features/notifications/data/notifications_repository.dart';
import 'package:halqa_app/features/notifications/model/notification_model.dart';
import 'package:halqa_app/features/notifications/model/notifications_signal_model.dart';
import 'package:halqa_app/features/notifications/view/notifications_screen.dart';
import 'package:halqa_app/features/notifications/widgets/notification_tile.dart';
import 'package:halqa_app/shared/widgets/app_status_chip.dart';

import '../../helpers/responsive_test_helper.dart';

/// مستودع يفشل دائماً، لحالة «تعذّر تحميل الإشعارات».
class _FailingNotifications implements NotificationsRepository {
  @override
  Future<PageResult<NotificationModel>> fetchNotifications({
    int offset = 0,
    int limit = PageResult.size,
  }) async => throw Exception();

  @override
  Future<void> markRead(String id) async => throw Exception();

  @override
  Future<void> markAllRead() async => throw Exception();

  @override
  Stream<NotificationsSignalModel> watchSignal() => Stream.error(Exception());
}

Widget _screen({
  NotificationsRepository? repository,
  StudentGender gender = StudentGender.male,
}) {
  final screen = NotificationsScreen(gender: gender);
  if (repository == null) return screen;
  return RepositoryProvider<NotificationsRepository>.value(
    value: repository,
    child: screen,
  );
}

void main() {
  testResponsive(
    'notifications filled',
    () => _screen(),
    interact: (tester) async {
      await tester.ensureVisible(find.byType(NotificationTile).last);
      await tester.pump();
    },
  );

  testResponsive(
    'notifications all read (female)',
    () => _screen(gender: StudentGender.female),
    interact: (tester) async {
      await tester.tap(find.byType(AppStatusChip).first);
      await tester.pump(const Duration(milliseconds: 100));
    },
  );

  testResponsive(
    'notifications empty',
    () => _screen(
      repository: MockNotificationsRepository(
        delay: Duration.zero,
        notifications: const [],
      ),
    ),
  );

  testResponsive(
    'notifications error',
    () => _screen(repository: _FailingNotifications()),
  );
}

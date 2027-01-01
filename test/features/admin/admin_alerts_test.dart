import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/admin/data/admin_repository.dart';
import 'package:halqa_app/features/admin/data/mock_admin_repository.dart';
import 'package:halqa_app/features/admin/model/admin_alert_model.dart';
import 'package:halqa_app/features/admin/view/admin_alerts_screen.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_alerts_cubit.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_pending_cubit.dart';

import '../../helpers/responsive_test_helper.dart';
import 'failing_admin_repository.dart';

Widget _screen(AdminRepository repository) =>
    RepositoryProvider<AdminRepository>.value(
      value: repository,
      child: const AdminAlertsScreen(),
    );

void main() {
  test('يحمّل التنبيهات الأحدث أولاً', () async {
    final cubit = AdminAlertsCubit(MockAdminRepository(delay: Duration.zero));
    await cubit.load();
    expect(cubit.state.status, LoadStatus.success);
    expect(cubit.state.alerts.first.type, AdminAlertType.reportBeforeSession);
    expect(cubit.state.hasUnread, isTrue);
    await cubit.close();
  });

  test('فتح تنبيه يعلّمه مقروءاً وينقص نقطة الجرس', () async {
    final admin = MockAdminRepository(delay: Duration.zero);
    final pending = AdminPendingCubit(admin);
    await pending.refresh();
    expect(pending.state.unreadAlerts, 3);

    final cubit = AdminAlertsCubit(admin);
    await cubit.load();
    await cubit.markRead(cubit.state.alerts.first);
    expect(cubit.state.alerts.first.isRead, isTrue);
    await pumpEventQueue();
    expect(pending.state.unreadAlerts, 2);

    await cubit.markAllRead();
    expect(cubit.state.hasUnread, isFalse);
    await pumpEventQueue();
    expect(pending.state.unreadAlerts, 0);
    await cubit.close();
    await pending.close();
  });

  test('فشل «قراءة الكل» يعيد الحالة السابقة', () async {
    final cubit = AdminAlertsCubit(_ReadFails());
    await cubit.load();
    await cubit.markAllRead();
    expect(cubit.state.hasUnread, isTrue);
    await cubit.close();
  });

  test('يقرأ صف الخادم', () {
    final alert = AdminAlertModel.fromMap({
      'id': 'a1',
      'type': 'manyBlocks',
      'student_id': 's1',
      'username': 'saad_m',
      'display_name': 'سعد',
      'target_id': null,
      'value': 3,
      'created_at': '2027-01-01T10:00:00Z',
      'is_read': false,
    });
    expect(alert.type, AdminAlertType.manyBlocks);
    expect(alert.value, 3);
    expect(alert.username, 'saad_m');
    expect(alert.isRead, isFalse);
  });

  testResponsive(
    'admin alerts',
    () => _screen(MockAdminRepository(delay: Duration.zero)),
  );

  testResponsive(
    'admin alerts empty',
    () => _screen(MockAdminRepository(delay: Duration.zero, alerts: [])),
  );

  testResponsive('admin alerts error', () => _screen(FailingAdminRepository()));
}

/// يحمّل التنبيهات ويفشل في قراءتها.
class _ReadFails extends MockAdminRepository {
  _ReadFails() : super(delay: Duration.zero);

  @override
  Future<void> markAllAlertsRead() => Future.error(Exception('failing'));
}

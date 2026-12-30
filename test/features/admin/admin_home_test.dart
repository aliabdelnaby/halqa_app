import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/admin/data/admin_repository.dart';
import 'package:halqa_app/features/admin/data/mock_admin_repository.dart';
import 'package:halqa_app/features/admin/view/admin_home_screen.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_home_cubit.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_session_cubit.dart';
import 'package:halqa_app/features/auth/data/mock_auth_repository.dart';

import '../../helpers/responsive_test_helper.dart';
import 'failing_admin_repository.dart';

void main() {
  test('يحمّل الأرقام وما ينتظر المراجعة', () async {
    final home = AdminHomeCubit(MockAdminRepository(delay: Duration.zero));
    await home.load();
    expect(home.state.status, LoadStatus.success);
    expect(home.state.overview.openReports, 3);
    expect(home.state.overview.openSupport, 2);
    expect(home.state.overview.pendingSkills, 2);
    expect(home.state.overview.awaitingReview, 7);
    expect(home.state.overview.suspendedStudents, 1);
    await home.close();
  });

  test('فشل التحميل يظهر صفحة الخطأ', () async {
    final home = AdminHomeCubit(FailingAdminRepository());
    await home.load();
    expect(home.state.status, LoadStatus.failure);
    await home.close();
  });

  test('تسجيل الخروج يعلّم الحالة', () async {
    final session = AdminSessionCubit(
      const MockAuthRepository(delay: Duration.zero),
    );
    expect(await session.signOut(), isTrue);
    expect(session.state.signedOut, isTrue);
    await session.close();
  });

  testResponsive('admin home', () => const AdminHomeScreen());

  testResponsive(
    'admin home nothing waiting',
    () => RepositoryProvider<AdminRepository>.value(
      value: MockAdminRepository(
        delay: Duration.zero,
        reports: [],
        support: [],
      ),
      child: const AdminHomeScreen(),
    ),
  );

  testResponsive(
    'admin home error',
    () => RepositoryProvider<AdminRepository>.value(
      value: FailingAdminRepository(),
      child: const AdminHomeScreen(),
    ),
  );
}

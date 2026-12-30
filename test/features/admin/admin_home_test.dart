import 'package:flutter_test/flutter_test.dart';

import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/admin/data/admin_repository.dart';
import 'package:halqa_app/features/admin/data/mock_admin_repository.dart';
import 'package:halqa_app/features/admin/model/admin_overview_model.dart';
import 'package:halqa_app/features/admin/model/admin_report_model.dart';
import 'package:halqa_app/features/admin/view/admin_home_screen.dart';
import 'package:halqa_app/features/admin/view/admin_placeholder_screen.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_home_cubit.dart';
import 'package:halqa_app/features/auth/data/mock_auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../helpers/responsive_test_helper.dart';

class _FailingAdmin implements AdminRepository {
  @override
  Future<AdminOverviewModel> fetchOverview() async => throw Exception();

  @override
  Future<List<AdminReportModel>> fetchReports() async => throw Exception();

  @override
  Future<void> closeReport(String reportId) async {}

  @override
  Future<void> setSuspended(
    String studentId, {
    required bool suspended,
  }) async {}
}

void main() {
  test('يحمّل الأرقام وما ينتظر المراجعة', () async {
    final home = AdminHomeCubit(
      MockAdminRepository(delay: Duration.zero),
      MockAuthRepository(delay: Duration.zero),
    );
    await home.load();
    expect(home.state.status, LoadStatus.success);
    expect(home.state.overview.openReports, 2);
    expect(home.state.overview.awaitingReview, 4);
    await home.close();
  });

  test('تسجيل الخروج يعلّم الحالة', () async {
    final home = AdminHomeCubit(
      MockAdminRepository(delay: Duration.zero),
      MockAuthRepository(delay: Duration.zero),
    );
    expect(await home.signOut(), isTrue);
    expect(home.state.signedOut, isTrue);
    await home.close();
  });

  test('فشل التحميل يظهر صفحة الخطأ', () async {
    final home = AdminHomeCubit(
      _FailingAdmin(),
      MockAuthRepository(delay: Duration.zero),
    );
    await home.load();
    expect(home.state.status, LoadStatus.failure);
    await home.close();
  });

  testResponsive('admin home', () => const AdminHomeScreen());

  testResponsive(
    'admin home nothing waiting',
    () => RepositoryProvider<AdminRepository>.value(
      value: MockAdminRepository(
        delay: Duration.zero,
        reports: [],
        openSupport: 0,
      ),
      child: const AdminHomeScreen(),
    ),
  );

  testResponsive(
    'admin home error',
    () => RepositoryProvider<AdminRepository>.value(
      value: _FailingAdmin(),
      child: const AdminHomeScreen(),
    ),
  );

  testResponsive(
    'admin students placeholder',
    () => const AdminPlaceholderScreen(section: AdminSection.students),
  );
}

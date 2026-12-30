import 'package:flutter_test/flutter_test.dart';

import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/admin/data/admin_repository.dart';
import 'package:halqa_app/features/admin/data/mock_admin_repository.dart';
import 'package:halqa_app/features/admin/model/admin_overview_model.dart';
import 'package:halqa_app/features/admin/model/admin_report_model.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_reports_cubit.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_reports_state.dart';

/// مستودع يفشل في الإجراءات فقط.
class _FailingActions extends MockAdminRepository {
  _FailingActions() : super(delay: Duration.zero);

  @override
  Future<void> closeReport(String reportId) async => throw Exception();
}

class _FailingLoad implements AdminRepository {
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
  AdminReportsCubit cubit([AdminRepository? repository]) => AdminReportsCubit(
    repository ?? MockAdminRepository(delay: Duration.zero),
  );

  test('يحمّل البلاغات ويبدأ بالمفتوحة', () async {
    final admin = cubit();
    await admin.load();
    expect(admin.state.status, LoadStatus.success);
    expect(admin.state.countOf(AdminReportStatus.open), 2);
    expect(admin.state.countOf(AdminReportStatus.closed), 1);
    expect(admin.state.visible.every((r) => r.isOpen), isTrue);
    admin.selectTab(AdminReportStatus.closed);
    expect(admin.state.visible, hasLength(1));
    await admin.close();
  });

  test('إغلاق البلاغ ينقله للمغلقة وينقص عدد بلاغات الطالب', () async {
    final admin = cubit();
    await admin.load();
    final report = admin.state.visible.first;
    final action = await admin.closeReport(report);
    expect(action, AdminReportAction.closed);
    expect(admin.state.countOf(AdminReportStatus.open), 1);
    expect(admin.state.visible.single.reportedOpenReports, 1);
    expect(admin.state.busyId, isNull);
    await admin.close();
  });

  test('الإيقاف يظهر في كل بلاغات الطالب، ثم يُلغى', () async {
    final admin = cubit();
    await admin.load();
    final report = admin.state.visible.first;
    expect(await admin.toggleSuspension(report), AdminReportAction.suspended);
    expect(admin.state.visible.every((r) => r.reportedSuspended), isTrue);
    expect(
      await admin.toggleSuspension(admin.state.visible.first),
      AdminReportAction.unsuspended,
    );
    expect(admin.state.visible.any((r) => r.reportedSuspended), isFalse);
    await admin.close();
  });

  test('فشل الإجراء يرجع null ويبقي البلاغ', () async {
    final admin = cubit(_FailingActions());
    await admin.load();
    expect(await admin.closeReport(admin.state.visible.first), isNull);
    expect(admin.state.countOf(AdminReportStatus.open), 2);
    expect(admin.state.busyId, isNull);
    await admin.close();
  });

  test('فشل التحميل يظهر صفحة الخطأ', () async {
    final admin = cubit(_FailingLoad());
    await admin.load();
    expect(admin.state.status, LoadStatus.failure);
    await admin.close();
  });
}

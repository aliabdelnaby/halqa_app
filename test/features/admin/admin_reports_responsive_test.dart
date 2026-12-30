import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/features/admin/data/admin_repository.dart';
import 'package:halqa_app/features/admin/data/mock_admin_repository.dart';
import 'package:halqa_app/features/admin/model/admin_overview_model.dart';
import 'package:halqa_app/features/admin/model/admin_report_model.dart';
import 'package:halqa_app/features/moderation/model/student_report_model.dart';
import 'package:halqa_app/features/admin/view/admin_reports_screen.dart';
import 'package:halqa_app/shared/widgets/app_segmented_tabs.dart';

import '../../helpers/responsive_test_helper.dart';

class _FailingReports implements AdminRepository {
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

Widget _screen([AdminRepository? repository]) {
  const screen = AdminReportsScreen();
  if (repository == null) return screen;
  return RepositoryProvider<AdminRepository>.value(
    value: repository,
    child: screen,
  );
}

/// بلاغ مفتوح بأطول محتوى: نص مكتوب، وطالب موقوف عليه بلاغات كثيرة،
/// ومُبلِّغ حذف حسابه.
final _longReport = AdminReportModel(
  id: 'long',
  reason: ReportReason.other,
  status: AdminReportStatus.open,
  createdAt: DateTime.now().subtract(const Duration(days: 8)),
  note:
      'يطلب رقم الجوال وحساب التواصل الاجتماعي في كل جلسة ويكرر ذلك '
      'رغم التنبيه، ويرسل روابط خارج المنصة.',
  reportedId: 'student-1',
  reportedUsername: 'abdulrahman_engineering_2026',
  reportedName: 'عبدالرحمن محمد العتيبي',
  reportedSuspended: true,
  reportedOpenReports: 12,
);

void main() {
  testResponsive('admin reports open', () => _screen());

  testResponsive(
    'admin reports closed',
    () => _screen(),
    interact: (tester) async {
      final tabs = find.descendant(
        of: find.byType(AppSegmentedTabs),
        matching: find.byType(InkWell),
      );
      await tester.tap(tabs.at(1));
      await tester.pump();
    },
  );

  testResponsive(
    'admin reports long suspended',
    () => _screen(
      MockAdminRepository(delay: Duration.zero, reports: [_longReport]),
    ),
  );

  testResponsive(
    'admin reports empty',
    () => _screen(MockAdminRepository(delay: Duration.zero, reports: [])),
  );

  testResponsive('admin reports error', () => _screen(_FailingReports()));
}

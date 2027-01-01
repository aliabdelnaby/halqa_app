import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/app/admin_shell.dart';
import 'package:halqa_app/core/utils/l10n_extension.dart';
import 'package:halqa_app/features/admin/data/mock_admin_repository.dart';
import 'package:halqa_app/features/admin/model/admin_report_model.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_pending_cubit.dart';
import 'package:halqa_app/features/moderation/model/support_report_model.dart';
import 'package:halqa_app/shared/widgets/app_bottom_nav_bar.dart';

import '../../helpers/responsive_test_helper.dart';
import 'failing_admin_repository.dart';

void main() {
  test(
    'العدّاد = البلاغات المفتوحة + طلبات الدعم + المهارات، ويتحدث بعد الإجراء',
    () async {
      final admin = MockAdminRepository(delay: Duration.zero);
      final pending = AdminPendingCubit(admin);
      await pending.refresh();
      expect(pending.state.awaitingReview, 7);

      final report = (await admin.fetchReports(AdminReportStatus.open))
          .items
          .first;
      await admin.closeReport(report.id);
      await pumpEventQueue();
      expect(pending.state.awaitingReview, 6);

      final support = (await admin.fetchSupportRequests(
        SupportReportStatus.inReview,
      )).items.first;
      await admin.resolveSupport(support.id);
      await pumpEventQueue();
      expect(pending.state.awaitingReview, 5);

      await admin.approveSkill('skill-6');
      await pumpEventQueue();
      expect(pending.state.awaitingReview, 4);
      await pending.close();
    },
  );

  test('لا شيء ينتظر: صفر فيختفي العدّاد', () async {
    final pending = AdminPendingCubit(
      MockAdminRepository(
        delay: Duration.zero,
        reports: [],
        support: [],
        skillReviews: [],
      ),
    );
    await pending.refresh();
    expect(pending.state.awaitingReview, 0);
    await pending.close();
  });

  test('الفشل يبقي العدد السابق', () async {
    final pending = AdminPendingCubit(FailingAdminRepository());
    await pending.refresh();
    expect(pending.state.awaitingReview, 0);
    await pending.close();
  });

  Widget bar(int count) => Builder(
    builder: (context) => Scaffold(
      bottomNavigationBar: AppBottomNavBar(
        raisedCenter: false,
        selectedIndex: 0,
        onSelected: (_) {},
        destinations: AdminShell.destinations(context.l10n, pending: count),
      ),
    ),
  );

  testResponsive(
    'شريط المدير بعدّاد',
    () => bar(3),
    interact: (tester) async => expect(find.text('3'), findsOneWidget),
  );

  testResponsive(
    'شريط المدير بعدّاد كبير',
    () => bar(120),
    interact: (tester) async => expect(find.text('99+'), findsOneWidget),
  );

  testResponsive(
    'شريط المدير بلا عدّاد',
    () => bar(0),
    interact: (tester) async => expect(find.text('0'), findsNothing),
  );
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/features/admin/data/admin_repository.dart';
import 'package:halqa_app/features/admin/data/mock_admin_repository.dart';
import 'package:halqa_app/features/admin/model/admin_report_model.dart';
import 'package:halqa_app/features/admin/model/admin_skill_review_model.dart';
import 'package:halqa_app/features/admin/model/admin_support_request_model.dart';
import 'package:halqa_app/features/admin/view/admin_reports_screen.dart';
import 'package:halqa_app/features/admin/widgets/admin_sub_tabs.dart';
import 'package:halqa_app/features/moderation/model/student_report_model.dart';
import 'package:halqa_app/features/moderation/model/support_report_model.dart';
import 'package:halqa_app/features/skills/model/my_skill_model.dart';

import '../../helpers/responsive_test_helper.dart';
import 'failing_admin_repository.dart';

Widget _screen({
  AdminRepository? repository,
  bool support = false,
  bool skills = false,
}) {
  final screen = AdminReportsScreen(
    section: skills
        ? AdminReportsTab.skills
        : support
        ? AdminReportsTab.support
        : AdminReportsTab.reports,
  );
  if (repository == null) return screen;
  return RepositoryProvider<AdminRepository>.value(
    value: repository,
    child: screen,
  );
}

Future<void> _secondSubTab(WidgetTester tester) async {
  final tabs = find.descendant(
    of: find.byType(AdminSubTabs),
    matching: find.byType(InkWell),
  );
  await tester.tap(tabs.at(1));
  // التبويب يحمّل صفحته الأولى من المستودع.
  await tester.pumpAndSettle();
}

/// بلاغ مفتوح بأطول محتوى: نص مكتوب، وطالب موقوف عليه بلاغات كثيرة،
/// ومُبلِّغ حذف حسابه.
final _longReport = AdminReportModel(
  id: 'long',
  reason: ReportReason.personalDataRequest,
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

final _longSupport = AdminSupportRequestModel(
  id: 'long',
  type: SupportRequestType.reportStudent,
  subject: 'أريد الإبلاغ عن طالب يتغيب عن الجلسات دائمًا دون أي عذر',
  details: 'تفاصيل طويلة جدًا ' * 20,
  status: SupportReportStatus.inReview,
  createdAt: DateTime.now().subtract(const Duration(days: 20)),
  requesterId: 'student-1',
  requesterUsername: 'abdulrahman_engineering_2026',
  requesterName: 'عبدالرحمن محمد العتيبي',
);

/// مهارة للمراجعة بأطول محتوى: اسم من 40 حرفاً، وصاحب باسم واسم مستخدم طويلين.
final _longSkill = AdminSkillReviewModel(
  id: 'long',
  title: 'مهارة مكتوبة طويلة جدا حتى أربعين حرفا',
  kind: SkillKind.teach,
  createdAt: DateTime.now().subtract(const Duration(days: 20)),
  ownerId: 'student-1',
  ownerUsername: 'abdulrahman_engineering_2026',
  ownerName: 'عبدالرحمن محمد العتيبي',
);

void main() {
  testResponsive('admin reports open', () => _screen());

  testResponsive(
    'admin reports closed',
    () => _screen(),
    interact: _secondSubTab,
  );

  testResponsive(
    'admin reports long suspended',
    () => _screen(
      repository: MockAdminRepository(
        delay: Duration.zero,
        reports: [_longReport],
      ),
    ),
  );

  testResponsive(
    'admin reports empty',
    () => _screen(
      repository: MockAdminRepository(delay: Duration.zero, reports: []),
    ),
  );

  testResponsive(
    'admin reports error',
    () => _screen(repository: FailingAdminRepository()),
  );

  testResponsive('admin support open', () => _screen(support: true));

  testResponsive(
    'admin support resolved',
    () => _screen(support: true),
    interact: _secondSubTab,
  );

  testResponsive(
    'admin support long expanded',
    () => _screen(
      support: true,
      repository: MockAdminRepository(
        delay: Duration.zero,
        support: [_longSupport],
      ),
    ),
    interact: (tester) async {
      await tester.tap(find.textContaining(RegExp('عرض المزيد|Show more')));
      await tester.pump();
    },
  );

  testResponsive(
    'admin support resolve sheet',
    () => _screen(support: true),
    interact: (tester) async {
      // زر الحل نفسه، لا تبويب «تم الحل» الذي يحمل النص ذاته بالعربية.
      final button = find.byType(FilledButton).first;
      await tester.ensureVisible(button);
      await tester.pump();
      await tester.tap(button);
      await tester.pump(const Duration(milliseconds: 400));
      await tester.enterText(find.byType(TextField).last, 'تم التحديث');
      await tester.pump();
    },
  );

  testResponsive(
    'admin support empty',
    () => _screen(
      support: true,
      repository: MockAdminRepository(delay: Duration.zero, support: []),
    ),
  );

  testResponsive('admin skill reviews', () => _screen(skills: true));

  testResponsive(
    'admin skill reviews long',
    () => _screen(
      skills: true,
      repository: MockAdminRepository(
        delay: Duration.zero,
        skillReviews: [_longSkill],
      ),
    ),
  );

  testResponsive(
    'admin skill reviews empty',
    () => _screen(
      skills: true,
      repository: MockAdminRepository(delay: Duration.zero, skillReviews: []),
    ),
  );

  testResponsive(
    'admin skill reviews error',
    () => _screen(skills: true, repository: FailingAdminRepository()),
  );
}

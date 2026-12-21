import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/features/auth/model/registration_model.dart';
import 'package:halqa_app/features/moderation/data/help_repository.dart';
import 'package:halqa_app/features/moderation/model/help_faq.dart';
import 'package:halqa_app/features/moderation/model/support_report_model.dart';
import 'package:halqa_app/features/moderation/view/help_safety_screen.dart';
import 'package:halqa_app/features/moderation/widgets/my_reports_card.dart';
import 'package:halqa_app/features/moderation/widgets/support_sent_card.dart';
import 'package:halqa_app/shared/widgets/app_primary_button.dart';
import 'package:halqa_app/shared/widgets/app_segmented_tabs.dart';

import '../../helpers/responsive_test_helper.dart';

/// مستودع يفشل دائماً، لحالة «تعذّر التحميل».
class _FailingHelp implements HelpRepository {
  @override
  Future<List<HelpFaq>> fetchFaqs() async => throw Exception();

  @override
  Future<List<SupportReportModel>> fetchMyReports() async => throw Exception();

  @override
  Future<SupportReportModel> submitRequest({
    required SupportRequestType type,
    required String subject,
    required String details,
  }) async => throw Exception();
}

Widget _screen({
  HelpRepository? repository,
  StudentGender gender = StudentGender.male,
}) {
  final screen = HelpSafetyScreen(gender: gender);
  if (repository == null) return screen;
  return RepositoryProvider<HelpRepository>.value(
    value: repository,
    child: screen,
  );
}

/// يضغط تبويباً بترتيبه (0 المساعدة، 1 الدعم، 2 الميثاق).
Future<void> _openTab(WidgetTester tester, int index) async {
  final tabs = find.descendant(
    of: find.byType(AppSegmentedTabs),
    matching: find.byType(InkWell),
  );
  await tester.tap(tabs.at(index));
  await tester.pump(const Duration(milliseconds: 100));
}

void main() {
  testResponsive('help center', () => _screen());

  testResponsive(
    'help center search without results (female)',
    () => _screen(gender: StudentGender.female),
    interact: (tester) async {
      await tester.enterText(find.byType(TextFormField), 'zzzz');
      await tester.pump();
    },
  );

  testResponsive(
    'help support form',
    () => _screen(),
    interact: (tester) async {
      await _openTab(tester, 1);
      await tester.ensureVisible(find.byType(MyReportsCard));
      await tester.pump();
    },
  );

  testResponsive(
    'help support sent (female)',
    () => _screen(gender: StudentGender.female),
    interact: (tester) async {
      await _openTab(tester, 1);
      final fields = find.byType(EditableText);
      await tester.enterText(fields.at(0), 'سؤال');
      await tester.enterText(fields.at(1), 'تفاصيل السؤال');
      await tester.pump();
      final send = find.byType(AppPrimaryButton);
      await tester.ensureVisible(send);
      await tester.tap(send);
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byType(SupportSentCard), findsOneWidget);
    },
  );

  testResponsive(
    'help charter',
    () => _screen(),
    interact: (tester) => _openTab(tester, 2),
  );

  testResponsive('help error', () => _screen(repository: _FailingHelp()));

  testResponsive(
    'help support error',
    () => _screen(repository: _FailingHelp()),
    interact: (tester) => _openTab(tester, 1),
  );
}

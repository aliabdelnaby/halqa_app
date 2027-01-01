import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/core/theme/app_theme.dart';
import 'package:halqa_app/features/auth/model/registration_model.dart';
import 'package:halqa_app/features/requests/widgets/exchange_goals_card.dart';
import 'package:halqa_app/l10n/app_localizations.dart';

void main() {
  testWidgets('إضافة الأهداف حتى ثلاثة، والحذف يُبلغ النصوص الباقية', (
    tester,
  ) async {
    List<String>? reported;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        locale: const Locale('ar'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
          body: SingleChildScrollView(
            child: ExchangeGoalsCard(
              gender: StudentGender.male,
              contactIndexes: const {},
              onChanged: (goals) => reported = goals,
            ),
          ),
        ),
      ),
    );

    // حقل واحد بلا زر حذف.
    expect(find.byType(TextField), findsOneWidget);
    expect(find.byIcon(Icons.close), findsNothing);
    await tester.enterText(find.byType(TextField), 'قوانين نيوتن');
    expect(reported, ['قوانين نيوتن']);

    await tester.tap(find.text('إضافة هدف'));
    await tester.pump();
    await tester.tap(find.text('إضافة هدف'));
    await tester.pump();
    expect(find.byType(TextField), findsNWidgets(3));
    // الحد ثلاثة أهداف، فيختفي زر الإضافة.
    expect(find.text('إضافة هدف'), findsNothing);

    await tester.enterText(find.byType(TextField).at(2), 'الخط الكوفي');
    // حذف الأول يُبقي الثاني الفارغ والثالث بنصه.
    await tester.tap(find.byIcon(Icons.close).first);
    await tester.pump();
    expect(reported, ['', 'الخط الكوفي']);
    expect(find.text('الخط الكوفي'), findsOneWidget);
    expect(find.text('إضافة هدف'), findsOneWidget);
  });
}

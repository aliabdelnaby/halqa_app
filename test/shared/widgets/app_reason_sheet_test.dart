import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/l10n/app_localizations.dart';
import 'package:halqa_app/shared/widgets/app_reason_sheet.dart';
import 'package:material_ui/material_ui.dart';

enum _Reason { busy, other }

void main() {
  testWidgets('نص «سبب آخر» برقم جوال يُظهر خطأ ويعطّل التأكيد', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ar'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => showAppReasonSheet<_Reason>(
                context,
                title: 'title',
                subtitle: 'subtitle',
                reasons: _Reason.values,
                labelOf: (r) => r.name,
                other: _Reason.other,
                noteHint: 'hint',
                maxNoteLength: 150,
                confirmLabel: 'confirm',
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('other'));
    await tester.pumpAndSettle();

    FilledButton confirm() =>
        tester.widget<FilledButton>(find.byType(FilledButton));

    await tester.enterText(find.byType(TextField), 'تواصل معي 0551234567');
    await tester.pump();
    final l10n = AppLocalizations.of(
      tester.element(find.byType(TextField)),
    )!;
    expect(find.text(l10n.contactInfoFieldError), findsOneWidget);
    expect(confirm().onPressed, isNull);

    await tester.enterText(find.byType(TextField), 'عندي اختبار');
    await tester.pump();
    expect(find.text(l10n.contactInfoFieldError), findsNothing);
    expect(confirm().onPressed, isNotNull);
  });
}

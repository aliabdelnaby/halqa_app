import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/core/utils/rating_text.dart';
import 'package:halqa_app/l10n/app_localizations.dart';

Widget _app(String locale, double? rating) => MaterialApp(
  locale: Locale(locale),
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: Builder(builder: (context) => Text(context.ratingText(rating))),
);

void main() {
  testWidgets('الطالب بلا تقييم يظهر «جديد» لا 0.0', (tester) async {
    await tester.pumpWidget(_app('ar', null));
    expect(find.text('جديد'), findsOneWidget);
    await tester.pumpWidget(_app('en', null));
    await tester.pumpAndSettle();
    expect(find.text('New'), findsOneWidget);
  });

  testWidgets('التقييم الموجود برقم عشري واحد', (tester) async {
    await tester.pumpWidget(_app('en', 4.5));
    await tester.pumpAndSettle();
    expect(find.text('4.5'), findsOneWidget);
  });
}

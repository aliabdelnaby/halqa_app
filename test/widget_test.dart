import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:halqa_app/app/app.dart';
import 'package:halqa_app/app/app_providers.dart';
import 'package:halqa_app/features/settings/data/local_settings_repository.dart';

void main() {
  testWidgets('تبديل اللغة يغيّر النص المترجم', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      AppProviders(
        settingsRepository: LocalSettingsRepository(prefs),
        child: const MyApp(),
      ),
    );
    await tester.pump();

    // التطبيق يبدأ بشاشة البداية (حركتها مستمرة، فلا نستخدم pumpAndSettle)،
    // وبعد ثانيتين ونصف ينتقل وحده لصفحة الترحيب.
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // العربية افتراضياً.
    expect(find.text('مرحباً بك في حلقة'), findsOneWidget);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Halqa'), findsOneWidget);
    expect(prefs.getString('locale'), 'en');
  });
}

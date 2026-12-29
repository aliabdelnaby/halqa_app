import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:halqa_app/core/theme/app_theme.dart';
import 'package:halqa_app/features/settings/data/local_settings_repository.dart';
import 'package:halqa_app/features/settings/viewmodel/settings_cubit.dart';
import 'package:halqa_app/features/settings/viewmodel/settings_state.dart';
import 'package:halqa_app/features/settings/widgets/language_sheet.dart';
import 'package:halqa_app/l10n/app_localizations.dart';

Future<LocalSettingsRepository> _repository(
  String device, [
  Map<String, Object> saved = const {},
]) async {
  SharedPreferences.setMockInitialValues(saved);
  return LocalSettingsRepository(
    await SharedPreferences.getInstance(),
    deviceLanguage: device,
  );
}

void main() {
  group('لغة أول فتح', () {
    test('جهاز إنجليزي يبدأ بالإنجليزية', () async {
      expect((await _repository('en')).loadLocale(), const Locale('en'));
    });

    test('جهاز عربي يبدأ بالعربية', () async {
      expect((await _repository('ar')).loadLocale(), const Locale('ar'));
    });

    test('لغة غير مدعومة تبدأ بالعربية', () async {
      expect((await _repository('fr')).loadLocale(), const Locale('ar'));
    });

    test('اختيار الطالب يغلب لغة الجهاز', () async {
      final repository = await _repository('en', {'locale': 'ar'});
      expect(repository.loadLocale(), const Locale('ar'));
    });
  });

  testWidgets('لوحة اللغة تبدّل التطبيق وتحفظ الاختيار', (tester) async {
    final repository = await _repository('ar');
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => SettingsCubit(repository),
        child: BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, settings) => MaterialApp(
            theme: AppTheme.light(),
            locale: settings.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: Builder(
              builder: (context) => Scaffold(
                body: TextButton(
                  onPressed: () => showLanguageSheet(context),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('لغة التطبيق'), findsOneWidget);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('لغة التطبيق'), findsNothing);
    expect(repository.loadLocale(), const Locale('en'));

    // اللوحة نفسها بالإنجليزية بعد التبديل، والاختيار الحالي معلّم.
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('App language'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
  });
}

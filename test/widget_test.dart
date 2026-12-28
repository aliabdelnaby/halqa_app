import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:halqa_app/features/sessions/data/mock_session_room_repository.dart';

import 'helpers/fake_chat_media.dart';

import 'package:halqa_app/features/achievements/data/mock_achievements_repository.dart';
import 'package:halqa_app/features/notifications/data/mock_notifications_repository.dart';
import 'package:halqa_app/features/moderation/data/mock_help_repository.dart';
import 'package:halqa_app/features/moderation/data/mock_moderation_repository.dart';
import 'package:halqa_app/features/moderation/data/mock_moderation_store.dart';
import 'package:halqa_app/app/app.dart';
import 'package:halqa_app/app/app_providers.dart';
import 'package:halqa_app/features/auth/data/mock_auth_repository.dart';
import 'package:halqa_app/features/matching/data/mock_matching_repository.dart';
import 'package:halqa_app/features/profile/data/mock_profile_repository.dart';
import 'package:halqa_app/features/settings/data/mock_account_preferences_repository.dart';
import 'package:halqa_app/features/skills/data/mock_skills_catalog_repository.dart';
import 'package:halqa_app/features/requests/data/mock_exchange_requests_repository.dart';
import 'package:halqa_app/features/sessions/data/mock_sessions_repository.dart';
import 'package:halqa_app/features/skills/data/mock_my_skills_repository.dart';
import 'package:halqa_app/features/onboarding/data/local_onboarding_repository.dart';
import 'package:halqa_app/features/settings/data/local_settings_repository.dart';

/// يشغّل التطبيق كاملاً فوق تخزين وهمي، وينتظر انتهاء شاشة البداية.
/// (حركتها مستمرة، فلا نستخدم pumpAndSettle قبل أن تنتقل.)
Future<SharedPreferences> _startApp(
  WidgetTester tester, [
  Map<String, Object> saved = const {},
]) async {
  SharedPreferences.setMockInitialValues(saved);
  final prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    AppProviders(
      settingsRepository: LocalSettingsRepository(prefs),
      onboardingRepository: LocalOnboardingRepository(prefs),
      authRepository: const MockAuthRepository(delay: Duration.zero),
      profileRepository: MockProfileRepository(delay: Duration.zero),
      matchingRepository: const MockMatchingRepository(delay: Duration.zero),
      accountPreferencesRepository: MockAccountPreferencesRepository(
        delay: Duration.zero,
      ),
      skillsCatalogRepository: const MockSkillsCatalogRepository(
        delay: Duration.zero,
      ),
      exchangeRequestsRepository: MockExchangeRequestsRepository(
        delay: Duration.zero,
      ),
      sessionRoomRepository: MockSessionRoomRepository(delay: Duration.zero),
      chatMedia: const FakeChatMedia(),
      sessionsRepository: MockSessionsRepository(delay: Duration.zero),
      notificationsRepository: MockNotificationsRepository(
        delay: Duration.zero,
      ),
      helpRepository: MockHelpRepository(delay: Duration.zero),
      achievementsRepository: MockAchievementsRepository(delay: Duration.zero),
      moderationRepository: MockModerationRepository(
        store: MockModerationStore(),
        delay: Duration.zero,
      ),
      mySkillsRepository: MockMySkillsRepository(delay: Duration.zero),
      child: const MyApp(),
    ),
  );
  await tester.pump(const Duration(seconds: 3));
  await tester.pumpAndSettle();
  return prefs;
}

void main() {
  testWidgets('أول فتح: الترحيب ثم البوابة، وتُحفظ المشاهدة', (tester) async {
    final prefs = await _startApp(tester);

    // صفحات الترحيب بالعربية افتراضياً: «التالي» مرتين ثم «ابدأ الآن».
    expect(find.text('تعلّم مهارة وعلّم غيرك'), findsOneWidget);
    await tester.tap(find.text('التالي'));
    await tester.pumpAndSettle();
    expect(find.text('مهارتك مقابل مهارته'), findsOneWidget);
    await tester.tap(find.text('التالي'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ابدأ الآن'));
    await tester.pumpAndSettle();

    expect(find.text('مرحبًا بك في حلقة'), findsOneWidget);
    expect(prefs.getBool('onboarding_seen'), isTrue);
  });

  testWidgets('«تخطي» يحفظ المشاهدة ويفتح البوابة', (tester) async {
    final prefs = await _startApp(tester);

    await tester.tap(find.text('تخطي'));
    await tester.pumpAndSettle();

    expect(find.text('مرحبًا بك في حلقة'), findsOneWidget);
    expect(prefs.getBool('onboarding_seen'), isTrue);
  });

  testWidgets('من شاهد الترحيب يذهب للبوابة مباشرة', (tester) async {
    await _startApp(tester, {'onboarding_seen': true});

    expect(find.text('تعلّم مهارة وعلّم غيرك'), findsNothing);
    expect(find.text('مرحبًا بك في حلقة'), findsOneWidget);
  });

  testWidgets('زر اللغة في الترحيب يبدّل للإنجليزية ويحفظها', (tester) async {
    final prefs = await _startApp(tester);

    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();

    expect(find.text('Skip'), findsOneWidget);
    expect(prefs.getString('locale'), 'en');
  });

  testWidgets('البوابة ← الدخول ← الرجوع للبوابة', (tester) async {
    await _startApp(tester, {'onboarding_seen': true});

    await tester.tap(find.text('تسجيل الدخول').last);
    await tester.pumpAndSettle();
    expect(find.text('مرحبًا بعودتك!'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    expect(find.text('مرحبًا بك في حلقة'), findsOneWidget);
  });

  testWidgets('«لدي حساب» في الترحيب يفتح الدخول، والرجوع يذهب للبوابة', (
    tester,
  ) async {
    await _startApp(tester);

    await tester.tap(find.text('لدي حساب مسبق • تسجيل الدخول'));
    await tester.pumpAndSettle();
    expect(find.text('مرحبًا بعودتك!'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    expect(find.text('مرحبًا بك في حلقة'), findsOneWidget);
  });
}

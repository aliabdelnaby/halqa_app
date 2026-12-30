import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:halqa_app/features/sessions/data/mock_session_room_repository.dart';

import '../../helpers/fake_chat_media.dart';

import 'package:halqa_app/features/achievements/data/mock_achievements_repository.dart';
import 'package:halqa_app/features/notifications/data/mock_notifications_repository.dart';
import 'package:halqa_app/features/admin/data/mock_admin_repository.dart';
import 'package:halqa_app/features/moderation/data/mock_help_repository.dart';
import 'package:halqa_app/features/moderation/data/mock_moderation_repository.dart';
import 'package:halqa_app/features/moderation/data/mock_moderation_store.dart';
import 'package:halqa_app/app/app.dart';
import 'package:halqa_app/app/app_providers.dart';
import 'package:halqa_app/features/auth/data/mock_auth_repository.dart';
import 'package:halqa_app/features/matching/data/mock_matching_repository.dart';
import 'package:halqa_app/features/profile/data/mock_profile_repository.dart';
import 'package:halqa_app/features/settings/data/mock_account_preferences_repository.dart';
import 'package:halqa_app/features/requests/data/mock_exchange_requests_repository.dart';
import 'package:halqa_app/features/sessions/data/mock_sessions_repository.dart';
import 'package:halqa_app/features/skills/data/mock_my_skills_repository.dart';
import 'package:halqa_app/features/onboarding/data/local_onboarding_repository.dart';
import 'package:halqa_app/features/settings/data/local_settings_repository.dart';
import 'package:halqa_app/shared/widgets/app_primary_button.dart';

Future<void> _tapPrimary(WidgetTester tester) async {
  await tester.ensureVisible(find.byType(AppPrimaryButton));
  await tester.tap(find.byType(AppPrimaryButton));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'الاستعادة كاملة: الدخول ← الوسيلة ← الرمز ← كلمة جديدة ← النجاح',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      SharedPreferences.setMockInitialValues({'onboarding_seen': true});
      final prefs = await SharedPreferences.getInstance();
      await tester.pumpWidget(
        AppProviders(
          settingsRepository: LocalSettingsRepository(
            prefs,
            deviceLanguage: 'ar',
          ),
          onboardingRepository: LocalOnboardingRepository(prefs),
          authRepository: const MockAuthRepository(delay: Duration.zero),
          profileRepository: MockProfileRepository(delay: Duration.zero),
          matchingRepository: const MockMatchingRepository(
            delay: Duration.zero,
          ),
          accountPreferencesRepository: MockAccountPreferencesRepository(
            delay: Duration.zero,
          ),
          exchangeRequestsRepository: MockExchangeRequestsRepository(
            delay: Duration.zero,
          ),
          sessionRoomRepository: MockSessionRoomRepository(
            delay: Duration.zero,
          ),
          chatMedia: const FakeChatMedia(),
          sessionsRepository: MockSessionsRepository(delay: Duration.zero),
          notificationsRepository: MockNotificationsRepository(
            delay: Duration.zero,
          ),
          helpRepository: MockHelpRepository(delay: Duration.zero),
          adminRepository: MockAdminRepository(
            delay: Duration.zero,
          ),
          achievementsRepository: MockAchievementsRepository(
            delay: Duration.zero,
          ),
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

      // البوابة ← الدخول ← «نسيت».
      await tester.tap(find.text('تسجيل الدخول').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('نسيت اسم المستخدم أو كلمة المرور؟'));
      await tester.pumpAndSettle();
      expect(find.text('استعادة الحساب'), findsOneWidget);

      // بريد بصيغة خاطئة يُرفض، والصحيح يرسل الرمز.
      await tester.enterText(find.byType(TextFormField), 'khaled@mail');
      await _tapPrimary(tester);
      expect(find.text('أدخل بريدًا إلكترونيًا صحيحًا'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField), 'khaled@example.com');
      await _tapPrimary(tester);
      expect(find.text('أدخل رمز الاستعادة'), findsOneWidget);

      // اكتمال الخانات الست يتحقق تلقائياً.
      await tester.enterText(find.byType(TextField), '735294');
      await tester.pumpAndSettle();
      expect(find.text('تعيين كلمة مرور جديدة'), findsOneWidget);

      // كلمة ضعيفة ثم عدم تطابق ثم صحيحة.
      final fields = find.byType(TextFormField);
      await tester.enterText(fields.first, 'abcdefgh');
      await tester.enterText(fields.last, 'abcdefgh');
      await _tapPrimary(tester);
      expect(
        find.text('8 أحرف على الأقل وتتضمن حروفًا وأرقامًا.'),
        findsNWidgets(2),
      );
      await tester.enterText(fields.first, 'abcd1234');
      await tester.enterText(fields.last, 'abcd12345');
      await _tapPrimary(tester);
      expect(find.text('كلمتا المرور غير متطابقتين'), findsOneWidget);
      await tester.enterText(fields.last, 'abcd1234');
      await _tapPrimary(tester);

      expect(find.text('تم تحديث بيانات حسابك بنجاح'), findsOneWidget);
      expect(find.byIcon(Icons.arrow_back), findsNothing);

      await _tapPrimary(tester);
      expect(find.text('مرحبًا بعودتك!'), findsOneWidget);
    },
  );
}

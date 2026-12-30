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
import 'package:halqa_app/features/auth/model/contact_target_model.dart';
import 'package:halqa_app/features/auth/model/legal_document.dart';
import 'package:halqa_app/features/onboarding/data/local_onboarding_repository.dart';
import 'package:halqa_app/features/settings/data/local_settings_repository.dart';
import 'package:halqa_app/shared/widgets/app_primary_button.dart';

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> _tapPrimary(WidgetTester tester) =>
    _tap(tester, find.byType(AppPrimaryButton));

void main() {
  test('إخفاء الوجهة جزئياً', () {
    const phone = ContactTargetModel(
      channel: ContactChannel.phone,
      destination: '+966512345890',
    );
    const email = ContactTargetModel(
      channel: ContactChannel.email,
      destination: 'khaled@mail.com',
    );
    expect(phone.masked, '+966 ••••••890');
    expect(email.masked, 'k•••@mail.com');
  });

  test('تحليل نص الوثيقة', () {
    final blocks = LegalBlock.parse(
      '> ملاحظة\n## عنوان\n- **مصطلح:** شرح\n- بند\nفقرة',
    );
    expect(blocks[0], isA<LegalNote>());
    expect(blocks[1], isA<LegalHeading>());
    expect((blocks[2] as LegalItem).term, 'مصطلح:');
    expect((blocks[2] as LegalItem).text, 'شرح');
    expect((blocks[3] as LegalItem).term, isNull);
    expect(blocks[4], isA<LegalParagraph>());
  });

  testWidgets(
    'التسجيل كاملاً: البوابة ← الحساب ← الرمز ← الملف ← الموافقات ← الرئيسية',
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

      // البوابة ← إنشاء حساب.
      await _tap(tester, find.text('إنشاء حساب'));
      expect(find.text('إنشاء حساب جديد'), findsOneWidget);

      // بلا بيانات: أخطاء اسم المستخدم والجنس.
      await _tapPrimary(tester);
      expect(
        find.text('من 3 إلى 20 حرفًا إنجليزيًا أو رقمًا أو _ بدون مسافات'),
        findsOneWidget,
      );
      expect(find.text('اختر الجنس للمتابعة'), findsOneWidget);

      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'khaled_learn');
      await tester.enterText(fields.at(1), 'abcd1234');
      await tester.enterText(fields.at(2), 'abcd1234');
      await tester.enterText(fields.at(3), 'khaled@example.com');
      await _tap(tester, find.text('أنثى'));
      await _tapPrimary(tester);

      // الرمز: الوجهة مخفية، والخانات الست تتحقق تلقائياً.
      expect(find.text('تحقق من حسابك'), findsOneWidget);
      expect(find.text('k•••@example.com'), findsOneWidget);
      await tester.enterText(find.byType(TextField), '482916');
      await tester.pumpAndSettle();

      // نجاح التحقق بلا رجوع ← الملف التعليمي.
      expect(find.text('تم التحقق من وسيلة التواصل بنجاح'), findsOneWidget);
      expect(find.byIcon(Icons.arrow_back), findsNothing);
      await _tapPrimary(tester);
      expect(find.text('البيانات الأساسية والأهلية'), findsOneWidget);

      // الحقول المطلوبة فارغة.
      await _tapPrimary(tester);
      expect(find.text('اختر تاريخ الميلاد'), findsOneWidget);
      expect(find.text('مطلوب'), findsNWidgets(2));

      await tester.enterText(find.byType(TextFormField).first, 'خالد');
      await _tap(tester, find.text('يوم/شهر/سنة'));
      await _tap(tester, find.text('15'));
      await _tap(
        tester,
        find.text('OK').evaluate().isEmpty
            ? find.text('حسنًا')
            : find.text('OK'),
      );
      await _tap(tester, find.text('اختر المرحلة'));
      await _tap(tester, find.text('المرحلة الثانوية').last);
      await _tap(tester, find.text('اختر الصف'));
      await _tap(tester, find.text('الثاني ثانوي').last);
      await _tapPrimary(tester);

      // الموافقات: الزر معطّل حتى يُحدد المربعان.
      expect(find.text('الوثائق والسياسات'), findsOneWidget);
      await _tap(tester, find.text('قراءة سياسة الخصوصية'));
      expect(
        find.text('سياسة الخصوصية وحماية البيانات — منصة حلقة'),
        findsOneWidget,
      );
      await _tap(tester, find.byIcon(Icons.arrow_back));

      await _tapPrimary(tester);
      expect(find.text('الإقرارات والموافقات'), findsOneWidget);
      await _tap(tester, find.text('موافقة ولي الأمر'));
      await _tap(tester, find.text('إقرار الطالب'));
      await _tapPrimary(tester);

      expect(find.text('تم التسجيل بنجاح!'), findsOneWidget);

      // «ابدأ رحلتك» يفتح الرئيسية.
      await _tapPrimary(tester);
      expect(find.text('أهلاً، خالد الشهري'), findsOneWidget);
    },
  );
}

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
import 'package:halqa_app/features/onboarding/data/local_onboarding_repository.dart';
import 'package:halqa_app/features/profile/data/mock_profile_repository.dart';
import 'package:halqa_app/features/requests/data/mock_exchange_requests_repository.dart';
import 'package:halqa_app/features/sessions/data/mock_sessions_repository.dart';
import 'package:halqa_app/features/settings/data/local_settings_repository.dart';
import 'package:halqa_app/features/settings/data/mock_account_preferences_repository.dart';
import 'package:halqa_app/features/skills/data/mock_my_skills_repository.dart';
import 'package:halqa_app/features/skills/data/mock_my_skills_store.dart';
import 'package:halqa_app/features/skills/widgets/skill_custom_title_field.dart';
import 'package:halqa_app/features/skills/widgets/skill_lessons_field.dart';
import 'package:halqa_app/features/skills/widgets/skill_subject_field.dart';
import 'package:halqa_app/features/skills/widgets/skill_subject_sheet.dart';
import 'package:halqa_app/shared/widgets/app_bottom_nav_bar.dart';
import 'package:halqa_app/shared/widgets/app_primary_button.dart';

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

/// ينتظر اختفاء رسالة سابقة حتى لا تغطي الأزرار.
Future<void> _waitSnackBar(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 10));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('مهاراتي: إضافة ← تعديل النوع ← حذف، والرئيسية تتحدث', (
    tester,
  ) async {
    // شعار الرأس يتحرك إن لم يتسع، و«تقليل الحركة» يثبّته حتى لا يقدّم
    // pumpAndSettle الوقت فتختفي رسائل التأكيد قبل فحصها.
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({'onboarding_seen': true});
    final prefs = await SharedPreferences.getInstance();
    // مخزن مهارات مشترك كما في التطبيق.
    final skills = MockMySkillsStore();
    await tester.pumpWidget(
      AppProviders(
        settingsRepository: LocalSettingsRepository(
          prefs,
          deviceLanguage: 'ar',
        ),
        onboardingRepository: LocalOnboardingRepository(prefs),
        authRepository: const MockAuthRepository(delay: Duration.zero),
        profileRepository: MockProfileRepository(
          delay: Duration.zero,
          skillsStore: skills,
        ),
        matchingRepository: const MockMatchingRepository(delay: Duration.zero),
        accountPreferencesRepository: MockAccountPreferencesRepository(
          delay: Duration.zero,
        ),
        exchangeRequestsRepository: MockExchangeRequestsRepository(
          delay: Duration.zero,
          skillsStore: skills,
        ),
        sessionRoomRepository: MockSessionRoomRepository(delay: Duration.zero),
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
        mySkillsRepository: MockMySkillsRepository(
          delay: Duration.zero,
          store: skills,
        ),
        child: const MyApp(),
      ),
    );
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // الدخول ثم تبويب مهاراتي.
    await _tap(tester, find.text('تسجيل الدخول').last);
    await tester.enterText(find.byType(TextFormField).first, 'khaled');
    await tester.enterText(find.byType(TextFormField).last, 'secret');
    await _tap(tester, find.byIcon(Icons.login));
    await _tap(
      tester,
      find.descendant(
        of: find.byType(AppBottomNavBar),
        matching: find.text('مهاراتي'),
      ),
    );
    expect(find.text('برمجة Python'), findsOneWidget);
    expect(find.text('مهارات الإلقاء'), findsOneWidget);
    // Python مكتوبة بـ«أخرى» فتصنيفها «أخرى».
    expect(find.text('أخرى • متقدم'), findsOneWidget);

    // «إضافة» تفتح النموذج فوق الشريط، والحفظ معطّل حتى المادة والمستوى.
    await _tap(tester, find.text('إضافة'));
    expect(find.text('إضافة مهارة'), findsOneWidget);
    expect(find.byType(AppBottomNavBar), findsNothing);
    final save = find.widgetWithText(AppPrimaryButton, 'حفظ المهارة');
    expect(tester.widget<AppPrimaryButton>(save).onPressed, isNull);
    expect(find.text('اختر المادة'), findsOneWidget);
    // لوحة المواد: المضافة سابقاً لا تظهر، والبحث يصفّي.
    await _tap(tester, find.byType(SkillSubjectField));
    expect(find.text('مواد أساسية'), findsOneWidget);
    expect(find.text('الفيزياء'), findsNothing);
    await tester.enterText(
      find.descendant(
        of: find.byType(SkillSubjectSheet),
        matching: find.byType(TextField),
      ),
      'كيم',
    );
    await tester.pumpAndSettle();
    expect(find.text('الرياضيات'), findsNothing);
    await _tap(tester, find.text('الكيمياء').last);
    expect(find.byType(SkillSubjectSheet), findsNothing);
    await _tap(tester, find.text('متوسط'));
    await tester.enterText(find.byType(TextField).last, 'الروابط');
    await tester.pump();
    expect(find.text('7/150'), findsOneWidget);
    await _tap(tester, save);

    // رجوع لمهاراتي بالمهارة الجديدة ورسالة.
    expect(find.text('تمت إضافة المهارة'), findsOneWidget);
    expect(find.text('الكيمياء'), findsOneWidget);
    // الفيزياء أيضاً من العلوم بمستوى متوسط.
    expect(find.text('العلوم • متوسط'), findsNWidgets(2));
    await _waitSnackBar(tester);

    // تعديل الفيزياء ونقلها لـ«أريد تعلمها».
    await _tap(tester, find.text('الفيزياء'));
    expect(find.text('تعديل المهارة'), findsOneWidget);
    expect(find.text('قوانين نيوتن للحركة والزخم الخطي'), findsOneWidget);
    await _tap(tester, find.text('أريد تعلمها'));
    expect(find.text('تبدأ كمتعلم مبتدئ في هذه المهارة.'), findsOneWidget);
    await _tap(tester, save);
    expect(find.text('تم حفظ التعديلات'), findsOneWidget);
    expect(find.text('الفيزياء'), findsNothing);
    await _waitSnackBar(tester);
    await _tap(tester, find.text('مهارات أريد تعلمها'));
    expect(find.text('الفيزياء'), findsOneWidget);

    // حذف الروبوتات بعد التأكيد.
    await _tap(tester, find.text('الروبوتات'));
    await _tap(tester, find.text('حذف المهارة'));
    expect(find.text('حذف المهارة؟'), findsOneWidget);
    await _tap(tester, find.text('حذف المهارة').last);
    expect(find.text('تم حذف المهارة'), findsOneWidget);
    expect(find.text('الروبوتات'), findsNothing);
    await _waitSnackBar(tester);

    // «أخرى»: الخطأ يظهر بعد مغادرة الحقل فارغاً، ثم تُحفظ المهارة المكتوبة.
    await _tap(tester, find.text('إضافة'));
    await _tap(tester, find.byType(SkillSubjectField));
    await _tap(tester, find.text('أخرى').last);
    expect(find.text('اسم المهارة *', findRichText: true), findsOneWidget);
    expect(find.text('اكتب اسم المهارة'), findsNothing);
    final name = find.descendant(
      of: find.byType(SkillCustomTitleField),
      matching: find.byType(TextField),
    );
    // تبويب التعلم مفتوح فالمهارة للتعلم؛ ننتقل لحقل الدروس فيُغادَر الاسم.
    await _tap(tester, name);
    await _tap(
      tester,
      find.descendant(
        of: find.byType(SkillLessonsField),
        matching: find.byType(TextField),
      ),
    );
    expect(find.text('اكتب اسم المهارة'), findsOneWidget);
    await tester.enterText(name, 'مهارات الإلقاء');
    await tester.pump();
    expect(find.text('هذه المهارة مضافة في مهاراتك.'), findsOneWidget);
    await tester.enterText(name, 'الخط العربي');
    await tester.pump();
    expect(find.text('11/40'), findsOneWidget);
    await _tap(tester, save);
    expect(find.text('تمت إضافة المهارة'), findsOneWidget);
    expect(find.text('الخط العربي'), findsOneWidget);
    await _waitSnackBar(tester);

    // الرئيسية تقرأ المهارات المحدّثة من الحساب.
    await _tap(
      tester,
      find.descendant(
        of: find.byType(AppBottomNavBar),
        matching: find.text('الرئيسية'),
      ),
    );
    expect(find.text('الكيمياء'), findsOneWidget);
    expect(find.text('الفيزياء'), findsOneWidget);
    expect(find.text('الروبوتات'), findsNothing);
    expect(find.text('الخط العربي'), findsOneWidget);
  });
}

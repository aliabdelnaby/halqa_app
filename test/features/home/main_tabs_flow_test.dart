import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:halqa_app/app/app.dart';
import 'package:halqa_app/app/app_providers.dart';
import 'package:halqa_app/core/theme/app_sizes.dart';
import 'package:halqa_app/features/auth/data/mock_auth_repository.dart';
import 'package:halqa_app/features/matching/data/mock_matching_repository.dart';
import 'package:halqa_app/features/onboarding/data/local_onboarding_repository.dart';
import 'package:halqa_app/features/profile/data/mock_profile_repository.dart';
import 'package:halqa_app/features/settings/data/local_settings_repository.dart';
import 'package:halqa_app/features/settings/data/mock_account_preferences_repository.dart';
import 'package:halqa_app/features/skills/data/mock_skills_catalog_repository.dart';
import 'package:halqa_app/features/requests/data/mock_exchange_requests_repository.dart';
import 'package:halqa_app/features/requests/data/mock_exchange_store.dart';
import 'package:halqa_app/features/sessions/data/mock_sessions_repository.dart';
import 'package:halqa_app/features/skills/data/mock_my_skills_repository.dart';
import 'package:halqa_app/features/skills/data/mock_my_skills_store.dart';
import 'package:halqa_app/shared/widgets/app_bottom_nav_bar.dart';
import 'package:halqa_app/shared/widgets/app_primary_button.dart';

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('الدخول ← الرئيسية ← حسابي ← الإعدادات (خيار ووثيقة) ← الخروج', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({'onboarding_seen': true});
    final prefs = await SharedPreferences.getInstance();
    // مخزن مشترك كما في التطبيق، حتى نتحقق من ترابط الصفحات.
    final store = MockExchangeStore();
    final skillsStore = MockMySkillsStore();
    await tester.pumpWidget(
      AppProviders(
        settingsRepository: LocalSettingsRepository(prefs),
        onboardingRepository: LocalOnboardingRepository(prefs),
        authRepository: const MockAuthRepository(delay: Duration.zero),
        profileRepository: MockProfileRepository(
          delay: Duration.zero,
          store: store,
          skillsStore: skillsStore,
        ),
        matchingRepository: const MockMatchingRepository(delay: Duration.zero),
        accountPreferencesRepository: MockAccountPreferencesRepository(
          delay: Duration.zero,
        ),
        skillsCatalogRepository: const MockSkillsCatalogRepository(
          delay: Duration.zero,
        ),
        exchangeRequestsRepository: MockExchangeRequestsRepository(
          delay: Duration.zero,
          store: store,
          skillsStore: skillsStore,
        ),
        sessionsRepository: MockSessionsRepository(
          delay: Duration.zero,
          store: store,
        ),
        mySkillsRepository: MockMySkillsRepository(
          delay: Duration.zero,
          store: skillsStore,
        ),
        child: const MyApp(),
      ),
    );
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // البوابة ← تسجيل الدخول ← الرئيسية.
    await _tap(tester, find.text('تسجيل الدخول').last);
    await tester.enterText(find.byType(TextFormField).first, 'khaled');
    await tester.enterText(find.byType(TextFormField).last, 'secret');
    await _tap(tester, find.byIcon(Icons.login));
    expect(find.text('أهلاً، خالد الشهري'), findsOneWidget);
    expect(find.text('تبادل ثنائي متوافق معك'), findsOneWidget);
    expect(find.text('فهد العتيبي'), findsOneWidget);
    // الشريط بارتفاعه فقط، لا يغطي الصفحة.
    expect(
      tester.getSize(find.byType(AppBottomNavBar)).height,
      lessThan(AppSizes.bottomNavHeight * 2),
    );

    // «اكتشف فرص التبادل» يفتح الاكتشاف على تبويب الطلاب.
    await _tap(tester, find.text('اكتشف فرص التبادل'));
    expect(find.text('اكتشف الطلاب'), findsOneWidget);
    expect(find.text('فهد العتيبي'), findsOneWidget);

    // البحث يصفّي الطلاب بالاسم أو المهارة.
    await tester.enterText(find.byType(TextField), 'الجبر');
    await tester.pumpAndSettle();
    expect(find.text('عمر الزهراني'), findsOneWidget);
    expect(find.text('فهد العتيبي'), findsNothing);

    // «عرض الملف» يفتح الملف العام للطالب، والرجوع يحفظ البحث.
    await _tap(tester, find.text('عرض الملف'));
    expect(find.text('الملف الشخصي للطالب'), findsOneWidget);
    expect(find.text('عمر الزهراني'), findsOneWidget);
    expect(find.text('الرياضيات والجبر'), findsOneWidget);
    expect(find.text('290'), findsOneWidget);
    // «إرسال طلب تبادل» يفتح النموذج بأول مهارة من كل جهة، والزر معطّل
    // حتى يُختار الموعد.
    await _tap(tester, find.text('إرسال طلب تبادل'));
    expect(find.text('المهارة التي سأعلّمها'), findsOneWidget);
    expect(find.text('أنا أعلّم زميلي (عمر)'), findsOneWidget);
    // مهارات «أعلّمها» من مهاراتي، واختيار غير الأولى يحدّث الملخص.
    await _tap(tester, find.text('الفيزياء'));
    expect(find.text('الفيزياء'), findsNWidgets(2));
    final submit = find.widgetWithText(AppPrimaryButton, 'إرسال طلب التبادل');
    await tester.ensureVisible(submit);
    expect(tester.widget<AppPrimaryButton>(submit).onPressed, isNull);
    await _tap(tester, find.byIcon(Icons.arrow_back));
    expect(find.text('الملف الشخصي للطالب'), findsOneWidget);
    await _tap(tester, find.byIcon(Icons.arrow_back));
    expect(find.text('اكتشف الطلاب'), findsOneWidget);
    expect(find.text('عمر الزهراني'), findsOneWidget);

    // تبويب المهارات بنفس نص البحث، ثم مسحه.
    await _tap(tester, find.text('المهارات'));
    expect(find.text('لا توجد نتائج مطابقة لبحثك'), findsOneWidget);
    await _tap(tester, find.byTooltip('مسح البحث'));
    expect(find.text('8 مجالات'), findsOneWidget);
    expect(find.text('البرمجة والتقنية'), findsOneWidget);

    // تبويب لم يُبنَ بعد يعرض «قيد الإنشاء».
    await _tap(tester, find.text('إنجازاتي'));
    expect(find.text('هذه الصفحة قيد الإنشاء'), findsOneWidget);

    // حسابي ← الإعدادات.
    await _tap(tester, find.text('حسابي'));
    expect(find.text('420'), findsOneWidget);

    // حسابي ← طلبات التبادل: قبول طلب، ورفض آخر بسبب من اللوحة.
    await _tap(tester, find.text('طلبات التبادل (2 واردة)'));
    expect(find.text('سيعلّمك'), findsNWidgets(2));
    expect(find.text('بانتظار ردك'), findsNWidgets(2));
    await _tap(tester, find.text('قبول التبادل والموعد').first);
    expect(find.text('تم قبول الطلب والموعد'), findsOneWidget);
    expect(find.text('بانتظار ردك'), findsOneWidget);
    await _tap(tester, find.text('رفض الطلب'));
    final confirm = find.widgetWithText(FilledButton, 'تأكيد الرفض');
    expect(tester.widget<FilledButton>(confirm).onPressed, isNull);
    await _tap(tester, find.text('الموعد المقترح لا يناسبني'));
    await _tap(tester, confirm);
    expect(find.text('سبب الرفض: الموعد المقترح لا يناسبني'), findsOneWidget);
    // ننتظر اختفاء رسائل الرد.
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();

    // المرسلة بحالاتها الثلاث، و«عرض في جلساتي» يفتح الجلسات.
    await _tap(tester, find.text('المرسلة'));
    expect(find.text('الطلبات التي أرسلتها'), findsOneWidget);
    expect(find.text('بانتظار الرد'), findsOneWidget);
    expect(find.text('تم رفض الطلب'), findsOneWidget);
    await _tap(tester, find.text('عرض في جلساتي'));
    expect(find.text('جلساتي'), findsOneWidget);
    expect(find.text('الفيزياء ↔ التصميم'), findsOneWidget);
    // الطلب الوارد المقبول صار جلسة قادمة، وهو الأقرب موعداً فصار المفصّل
    // بأهداف المرسل نفسها.
    expect(find.text('التصميم الجرافيكي ↔ برمجة Python'), findsOneWidget);
    expect(find.text('دخول الغرفة الأونلاين'), findsOneWidget);
    expect(
      find.text('• مبادئ اختيار الألوان والخطوط في التصميم'),
      findsOneWidget,
    );
    await _tap(tester, find.text('السابقة'));
    expect(find.text('مكتملة'), findsNWidgets(2));
    await _tap(tester, find.byIcon(Icons.arrow_back));
    expect(find.text('420'), findsOneWidget);
    // عدّاد الواردة في حسابي نقص بعد الرد على الطلبين.
    expect(find.text('طلبات التبادل (0 واردة)'), findsOneWidget);
    await _tap(tester, find.text('الإعدادات والخصوصية'));
    expect(find.text('+966 ••••••890'), findsOneWidget);

    // إيقاف خيار إشعار.
    expect(find.byIcon(Icons.radio_button_unchecked), findsNothing);
    await _tap(tester, find.text('توصيات التطابق الذكي'));
    expect(find.byIcon(Icons.radio_button_unchecked), findsOneWidget);

    // الوثائق من اللوحة السفلية ثم الرجوع للإعدادات.
    await _tap(tester, find.text('الوثائق والسياسات المعتمدة'));
    await _tap(tester, find.text('سياسة الخصوصية وحماية البيانات'));
    expect(
      find.text('سياسة الخصوصية وحماية البيانات — منصة حلقة'),
      findsOneWidget,
    );
    await _tap(tester, find.byIcon(Icons.arrow_back));
    expect(find.text('وسيلة التواصل الموثقة'), findsOneWidget);

    // الخروج يعود للبوابة.
    await _tap(tester, find.text('تسجيل الخروج'));
    expect(find.text('مرحبًا بك في حلقة'), findsOneWidget);
  });
}

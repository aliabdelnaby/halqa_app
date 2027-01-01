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
import 'package:halqa_app/core/theme/app_sizes.dart';
import 'package:halqa_app/features/auth/data/mock_auth_repository.dart';
import 'package:halqa_app/features/matching/data/mock_matching_repository.dart';
import 'package:halqa_app/features/onboarding/data/local_onboarding_repository.dart';
import 'package:halqa_app/features/profile/data/mock_profile_repository.dart';
import 'package:halqa_app/features/settings/data/local_settings_repository.dart';
import 'package:halqa_app/features/settings/data/mock_account_preferences_repository.dart';
import 'package:halqa_app/features/requests/data/mock_exchange_requests_repository.dart';
import 'package:halqa_app/features/requests/data/mock_exchange_store.dart';
import 'package:halqa_app/features/sessions/data/mock_sessions_repository.dart';
import 'package:halqa_app/features/skills/data/mock_my_skills_repository.dart';
import 'package:halqa_app/features/skills/data/mock_my_skills_store.dart';
import 'package:halqa_app/shared/widgets/app_back_button.dart';
import 'package:halqa_app/shared/widgets/app_bottom_nav_bar.dart';
import 'package:halqa_app/shared/widgets/app_primary_button.dart';

/// القوائم الطويلة تبني العنصر عند اقترابه فقط: نمرّر حتى يُبنى ثم نُظهره.
Future<void> _scrollTo(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(
    finder,
    200,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('الدخول ← الرئيسية ← حسابي ← الإعدادات (خيار ووثيقة) ← الخروج', (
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
    // مخزن مشترك كما في التطبيق، حتى نتحقق من ترابط الصفحات.
    final store = MockExchangeStore();
    final skillsStore = MockMySkillsStore();
    final moderationStore = MockModerationStore();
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
          store: store,
          skillsStore: skillsStore,
        ),
        matchingRepository: MockMatchingRepository(
          delay: Duration.zero,
          moderationStore: moderationStore,
        ),
        accountPreferencesRepository: MockAccountPreferencesRepository(
          delay: Duration.zero,
        ),
        exchangeRequestsRepository: MockExchangeRequestsRepository(
          delay: Duration.zero,
          store: store,
          skillsStore: skillsStore,
        ),
        sessionRoomRepository: MockSessionRoomRepository(
          delay: Duration.zero,
          store: store,
        ),
        chatMedia: const FakeChatMedia(),
        sessionsRepository: MockSessionsRepository(
          delay: Duration.zero,
          store: store,
        ),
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
          store: moderationStore,
          delay: Duration.zero,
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

    // «عرض تفاصيل التطابق» في الرئيسية يفتح تفاصيل التطابق نفسها.
    await _tap(tester, find.text('عرض تفاصيل التطابق').first);
    expect(find.text('تفاصيل التطابق الذكي'), findsOneWidget);
    expect(find.text('تحليل نسبة التوافق (96%)'), findsOneWidget);
    await _tap(tester, find.byType(AppBackButton));
    await _tap(tester, find.text('الرئيسية'));
    expect(find.text('أهلاً، خالد الشهري'), findsOneWidget);

    // «اكتشف فرص التبادل» يفتح التطابقات الذكية مرتبة بالنسبة.
    await _tap(tester, find.text('اكتشف فرص التبادل'));
    expect(find.text('التطابقات الذكية'), findsOneWidget);
    expect(find.text('fahad_design'), findsOneWidget);
    expect(find.text('الكل (5)'), findsOneWidget);

    // شريحة «تبادل أحادي» تخفي المتبادل.
    await _tap(tester, find.text('تبادل أحادي').first);
    expect(find.text('fahad_design'), findsNothing);
    expect(find.text('abdulrahman_eng'), findsOneWidget);
    await _tap(tester, find.text('الكل (5)'));

    // «كيف نحسب؟» يعرض الأوزان ثم يُغلق.
    await _tap(tester, find.text('كيف نحسب نسبة التطابق؟'));
    expect(find.text('توافق المهارات'), findsOneWidget);
    expect(find.text('50%'), findsOneWidget);
    await _tap(tester, find.byTooltip('إغلاق'));
    expect(find.text('توافق المهارات'), findsNothing);

    // التصفية: العدد حي في الزر، والإغلاق بالزر يطبّقها.
    await _tap(tester, find.byTooltip('تصفية التطابقات'));
    await tester.enterText(find.byType(TextField), 'الجبر');
    await tester.pumpAndSettle();
    await _tap(tester, find.text('عرض النتائج (1)'));
    expect(find.text('omar_math'), findsOneWidget);
    expect(find.text('fahad_design'), findsNothing);
    expect(find.text('الكل (1)'), findsOneWidget);

    // «عرض تفاصيل التطابق» يفتح التفاصيل: الأحادي بمهارة واحدة وصفر في
    // التبادل المتبادل.
    await _tap(tester, find.text('عرض تفاصيل التطابق'));
    expect(find.text('تفاصيل التطابق الذكي'), findsOneWidget);
    expect(find.text('المهارة المتاحة للتعلم'), findsOneWidget);
    expect(find.text('تحليل نسبة التوافق (58%)'), findsOneWidget);
    expect(find.text('42 / 50'), findsOneWidget);
    expect(find.text('0 / 30'), findsOneWidget);
    expect(
      find.text('لم يطلب هذا الطالب مهارة تعلّمها أنت بعد.'),
      findsOneWidget,
    );
    // رابط الملف العام، ثم الرجوع للتفاصيل.
    await _tap(tester, find.text('عرض الملف العام للطالب'));
    expect(find.text('الملف الشخصي للطالب'), findsOneWidget);
    expect(find.text('عمر الزهراني'), findsOneWidget);
    expect(find.text('290'), findsOneWidget);
    await _tap(tester, find.byIcon(Icons.arrow_back));
    expect(find.text('تفاصيل التطابق الذكي'), findsOneWidget);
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
    expect(find.text('تفاصيل التطابق الذكي'), findsOneWidget);
    // في التفاصيل سهم الأحادي أيضاً، فنضغط زر الرجوع نفسه.
    await _tap(tester, find.byType(AppBackButton));
    expect(find.text('omar_math'), findsOneWidget);

    // إعادة الضبط من اللوحة تعيد الكل.
    await _tap(tester, find.byTooltip('تصفية التطابقات'));
    await _tap(tester, find.text('إعادة ضبط'));
    await _tap(tester, find.text('عرض النتائج (5)'));
    expect(find.text('الكل (5)'), findsOneWidget);

    // تفاصيل المتبادل (الأول محدد)، ثم البلاغ بـ«أخرى» والحظر من قائمة ⋮.
    await _tap(tester, find.text('عرض تفاصيل التطابق').first);
    expect(find.text('ملخص المهارات المتبادلة'), findsOneWidget);
    expect(find.text('30 / 30'), findsOneWidget);
    await _tap(tester, find.byTooltip('خيارات أخرى'));
    await _tap(tester, find.text('إبلاغ عن هذا الطالب'));
    final send = find.widgetWithText(FilledButton, 'إرسال البلاغ');
    await _tap(tester, find.text('أخرى'));
    expect(tester.widget<FilledButton>(send).onPressed, isNull);
    await tester.enterText(find.byType(TextField), 'رسائل مزعجة');
    await tester.pump();
    await _tap(tester, send);
    expect(find.text('تم استلام البلاغ'), findsOneWidget);
    await _tap(tester, find.byTooltip('خيارات أخرى'));
    await _tap(tester, find.text('حظر'));
    expect(find.text('حظر fahad_design؟'), findsOneWidget);
    await _tap(tester, find.widgetWithText(FilledButton, 'حظر'));
    // يعود للتطابقات بدون المحظور.
    expect(find.text('تم حظر fahad_design'), findsOneWidget);
    expect(find.text('الكل (4)'), findsOneWidget);
    expect(find.text('fahad_design'), findsNothing);
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();

    // إنجازاتي: النقاط = مجموع السجل، والأوسمة والسجل.
    await _tap(tester, find.text('إنجازاتي'));
    expect(find.text('إنجازاتي والتقدم'), findsOneWidget);
    expect(find.text('400 نقطة إنجاز'), findsOneWidget);
    expect(find.text('تقييمك: 4.9'), findsOneWidget);
    expect(find.text('الفيزياء ↔ التصميم الجرافيكي'), findsOneWidget);
    // تعديل الهدف الشهري من اللوحة.
    await _tap(tester, find.byTooltip('تعديل الهدف الشهري'));
    expect(find.text('5 تبادلات'), findsOneWidget);
    await _tap(tester, find.byTooltip('زيادة الهدف'));
    expect(find.text('6 تبادلات'), findsOneWidget);
    await _tap(tester, find.text('حفظ الهدف'));
    expect(find.text('تم حفظ هدفك الشهري'), findsOneWidget);
    expect(find.textContaining('من 6 ('), findsOneWidget);
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();
    // «عرض كل الأوسمة» ثم سجل النقاط.
    await _tap(tester, find.text('عرض كل الأوسمة'));
    expect(find.text('الأوسمة وسجل النقاط'), findsOneWidget);
    expect(find.text('400 نقطة'), findsOneWidget);
    expect(find.text('مكتسب'), findsNWidgets(3));
    await _tap(tester, find.text('سجل النقاط'));
    expect(find.text('+100'), findsNWidgets(4));
    await _tap(tester, find.byType(AppBackButton));
    expect(find.text('إنجازاتي والتقدم'), findsOneWidget);

    // الجرس يفتح الإشعارات فوق الشريط: «قراءة الكل» ثم إشعار النقاط.
    await _tap(tester, find.byTooltip('الإشعارات'));
    expect(find.text('تطابق كامل جديد'), findsOneWidget);
    expect(find.byType(AppBottomNavBar), findsNothing);
    await _tap(tester, find.text('قراءة الكل'));
    expect(find.text('تمت القراءة'), findsOneWidget);
    await _scrollTo(tester, find.text('نقاط جديدة'));
    await _tap(tester, find.text('نقاط جديدة'));
    expect(find.text('+100'), findsNWidgets(4));
    await _tap(tester, find.byType(AppBackButton));
    expect(find.text('إنجازاتي والتقدم'), findsOneWidget);

    // القراءة محفوظة، وإشعار الرفض يفتح الطلبات على «المرسلة».
    await _tap(tester, find.byTooltip('الإشعارات'));
    expect(find.text('تمت القراءة'), findsOneWidget);
    await _scrollTo(tester, find.text('تم رفض طلبك'));
    await _tap(tester, find.text('تم رفض طلبك'));
    expect(find.text('طلبات التبادل'), findsOneWidget);
    expect(find.text('بانتظار الرد'), findsOneWidget);
    await _tap(tester, find.byType(AppBackButton));

    // حسابي ← الإعدادات.
    await _tap(tester, find.text('حسابي'));
    expect(find.text('400'), findsOneWidget);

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
    // الطلب الوارد المقبول صار جلسة قادمة مختصرة، والمفصّلة الأولى هي
    // المنتهية بلا تقييم بأهدافها.
    expect(find.text('التصميم الجرافيكي ↔ برمجة Python'), findsOneWidget);
    expect(find.text('دخول الغرفة الأونلاين'), findsOneWidget);
    expect(find.text('بانتظار تقييمك'), findsOneWidget);
    expect(find.text('• تنظيم أفكار العرض'), findsOneWidget);
    await _tap(tester, find.text('السابقة'));
    expect(find.text('مكتملة'), findsNWidgets(2));
    await _tap(tester, find.byIcon(Icons.arrow_back));
    expect(find.text('400'), findsOneWidget);
    // عدّاد الواردة في حسابي نقص بعد الرد على الطلبين.
    expect(find.text('طلبات التبادل (0 واردة)'), findsOneWidget);
    await _tap(tester, find.text('الإعدادات والخصوصية'));
    expect(find.text('k•••@example.com'), findsOneWidget);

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

    // زر ؟ يفتح المساعدة والأمان فوق الشريط: السؤال الأول مفتوح، ثم إرسال
    // طلب يظهر أول «بلاغاتي»، ثم وثيقة من «الميثاق والسياسة».
    await _tap(tester, find.byTooltip('المساعدة'));
    expect(find.text('المساعدة والأمان'), findsOneWidget);
    expect(find.byType(AppBottomNavBar), findsNothing);
    expect(find.textContaining('مدة كل جلسة 60 دقيقة'), findsOneWidget);
    await _tap(tester, find.text('الإبلاغ والدعم'));
    final fields = find.byType(EditableText);
    await tester.enterText(fields.at(0), 'سؤال');
    await tester.enterText(fields.at(1), 'تفاصيل السؤال');
    await tester.pump();
    await tester.ensureVisible(find.text('إرسال'));
    await _tap(tester, find.text('إرسال'));
    expect(find.text('تم إرسال طلبك، وسنُعلمك بالنتيجة.'), findsOneWidget);
    expect(find.text('إبلاغ عن طالب — سؤال'), findsOneWidget);
    await _tap(tester, find.text('الميثاق والسياسة'));
    await _tap(tester, find.text('شروط وأحكام الاستخدام'));
    expect(find.text('آخر تحديث: يناير 2027'), findsOneWidget);
    await _tap(tester, find.byIcon(Icons.arrow_back));
    await _tap(tester, find.byType(AppBackButton));
    expect(find.text('وسيلة التواصل الموثقة'), findsOneWidget);

    // المحظورون: إلغاء حظر فهد يعيده للتطابقات.
    await _tap(tester, find.text('الطلاب المحظورون'));
    expect(find.text('fahad_design'), findsOneWidget);
    await _tap(tester, find.text('إلغاء الحظر'));
    expect(find.text('تم إلغاء حظر fahad_design'), findsOneWidget);
    expect(find.text('لا يوجد طلاب محظورون'), findsOneWidget);
    await _tap(tester, find.byIcon(Icons.arrow_back));
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();

    // الخروج يعود للبوابة.
    await _tap(tester, find.text('تسجيل الخروج'));
    expect(find.text('مرحبًا بك في حلقة'), findsOneWidget);
  });
}

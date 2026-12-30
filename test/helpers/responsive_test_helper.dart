import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:halqa_app/features/sessions/data/mock_session_room_repository.dart';

import 'fake_chat_media.dart';

import 'package:halqa_app/features/achievements/data/mock_achievements_repository.dart';
import 'package:halqa_app/features/notifications/data/mock_notifications_repository.dart';
import 'package:halqa_app/features/admin/data/mock_admin_repository.dart';
import 'package:halqa_app/features/moderation/data/mock_help_repository.dart';
import 'package:halqa_app/features/moderation/data/mock_moderation_repository.dart';
import 'package:halqa_app/features/moderation/data/mock_moderation_store.dart';
import 'package:halqa_app/app/app_providers.dart';
import 'package:halqa_app/core/theme/app_breakpoints.dart';
import 'package:halqa_app/core/theme/app_theme.dart';
import 'package:halqa_app/features/auth/data/mock_auth_repository.dart';
import 'package:halqa_app/features/matching/data/mock_matching_repository.dart';
import 'package:halqa_app/features/profile/data/mock_profile_repository.dart';
import 'package:halqa_app/features/settings/data/mock_account_preferences_repository.dart';
import 'package:halqa_app/features/requests/data/mock_exchange_requests_repository.dart';
import 'package:halqa_app/features/sessions/data/mock_sessions_repository.dart';
import 'package:halqa_app/features/skills/data/mock_my_skills_repository.dart';
import 'package:halqa_app/features/onboarding/data/local_onboarding_repository.dart';
import 'package:halqa_app/features/settings/data/local_settings_repository.dart';
import 'package:halqa_app/l10n/app_localizations.dart';

/// المقاسات التي يجب أن تعمل عليها كل شاشة دون تجاوز.
const kTestScreenSizes = <String, Size>{
  'small phone': Size(320, 568),
  'phone': Size(390, 844),
  'large phone': Size(430, 932),
  'phone landscape': Size(844, 390),
  'small tablet': Size(600, 960),
  'tablet portrait': Size(768, 1024),
  'tablet landscape': Size(1024, 768),
  'large tablet': Size(1366, 1024),
};

const _locales = [Locale('ar'), Locale('en')];
const _textScales = [1.0, AppBreakpoints.maxTextScale];

/// يختبر الشاشة على كل المقاسات وباللغتين وبحجم الخط العادي والأقصى.
/// أي تجاوز (overflow) أو خطأ رسم يُفشل الاختبار تلقائياً.
///
/// [interact] اختياري لتجربة حالات الشاشة (مثل التنقل بين الصفحات).
/// الحركات المستمرة تمنع pumpAndSettle، لذلك نستخدم pump بمدة.
void testResponsive(
  String screenName,
  Widget Function() buildScreen, {
  Future<void> Function(WidgetTester tester)? interact,
}) {
  for (final MapEntry(key: sizeName, value: size) in kTestScreenSizes.entries) {
    for (final locale in _locales) {
      for (final scale in _textScales) {
        testWidgets(
          '$screenName: $sizeName ${size.width.toInt()}x${size.height.toInt()} '
          '${locale.languageCode} text×$scale',
          (tester) async {
            tester.view.physicalSize = size;
            tester.view.devicePixelRatio = 1;
            tester.platformDispatcher.textScaleFactorTestValue = scale;
            addTearDown(tester.view.reset);
            addTearDown(
              tester.platformDispatcher.clearTextScaleFactorTestValue,
            );

            // نفس الـ Repositories الحقيقية فوق تخزين وهمي فارغ.
            SharedPreferences.setMockInitialValues({});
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
                sessionsRepository: MockSessionsRepository(
                  delay: Duration.zero,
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
                  store: MockModerationStore(),
                  delay: Duration.zero,
                ),
                mySkillsRepository: MockMySkillsRepository(
                  delay: Duration.zero,
                ),
                child: _TestApp(locale: locale, screen: buildScreen()),
              ),
            );
            await tester.pump(const Duration(milliseconds: 500));
            if (interact != null) await interact(tester);
            expect(tester.takeException(), isNull);
          },
        );
      }
    }
  }
}

/// تطبيق اختبار بالثيم والترجمة الحقيقيين، وراوتر يقبل أي انتقال من الشاشة.
class _TestApp extends StatelessWidget {
  _TestApp({required this.locale, required Widget screen})
    : _router = GoRouter(
        routes: [GoRoute(path: '/', builder: (_, _) => screen)],
        // أي مسار آخر تذهب إليه الشاشة يعرض صفحة فارغة.
        errorBuilder: (_, _) => const SizedBox.shrink(),
      );

  final Locale locale;
  final GoRouter _router;

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    theme: AppTheme.light(),
    locale: locale,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    routerConfig: _router,
  );
}

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'app/app_providers.dart';
import 'features/sessions/data/mock_session_room_repository.dart';
import 'features/achievements/data/mock_achievements_repository.dart';
import 'features/auth/data/mock_auth_repository.dart';
import 'features/matching/data/mock_matching_repository.dart';
import 'features/moderation/data/mock_help_repository.dart';
import 'features/moderation/data/mock_moderation_repository.dart';
import 'features/moderation/data/mock_moderation_store.dart';
import 'features/onboarding/data/local_onboarding_repository.dart';
import 'features/profile/data/mock_profile_repository.dart';
import 'features/requests/data/mock_exchange_requests_repository.dart';
import 'features/settings/data/mock_account_preferences_repository.dart';
import 'features/skills/data/mock_my_skills_repository.dart';
import 'features/skills/data/mock_my_skills_store.dart';
import 'features/skills/data/mock_skills_catalog_repository.dart';
import 'features/sessions/data/mock_sessions_repository.dart';
import 'features/requests/data/mock_exchange_store.dart';
import 'features/settings/data/local_settings_repository.dart';
import 'features/notifications/data/mock_notifications_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // نحمّل الإعدادات قبل أول إطار حتى يظهر التطبيق بالثيم واللغة المحفوظين.
  final prefs = await SharedPreferences.getInstance();
  // مخزن وهمي واحد يربط الطلبات والجلسات وعدّاد حسابي ببعضها.
  final exchangeStore = MockExchangeStore();
  // ومخزن مهاراتي يقرؤه الحساب وصفحة الطلب فتظهر الإضافة والتعديل فيهما.
  final skillsStore = MockMySkillsStore();
  // ومخزن الحظر يخفي المحظورين من التطابقات والرئيسية.
  final moderationStore = MockModerationStore();

  runApp(
    AppProviders(
      settingsRepository: LocalSettingsRepository(prefs),
      onboardingRepository: LocalOnboardingRepository(prefs),
      // TODO(auth): يُستبدل بتنفيذ Supabase بعد حسم آلية الدخول.
      authRepository: const MockAuthRepository(),
      // TODO(supabase): بيانات وهمية حتى يُربط الحساب والتطابق بـ Supabase.
      profileRepository: MockProfileRepository(
        store: exchangeStore,
        skillsStore: skillsStore,
      ),
      matchingRepository: MockMatchingRepository(
        moderationStore: moderationStore,
      ),
      accountPreferencesRepository: MockAccountPreferencesRepository(),
      skillsCatalogRepository: const MockSkillsCatalogRepository(),
      exchangeRequestsRepository: MockExchangeRequestsRepository(
        store: exchangeStore,
        skillsStore: skillsStore,
      ),
      sessionsRepository: MockSessionsRepository(store: exchangeStore),
      sessionRoomRepository: MockSessionRoomRepository(store: exchangeStore),
      mySkillsRepository: MockMySkillsRepository(store: skillsStore),
      moderationRepository: MockModerationRepository(store: moderationStore),
      achievementsRepository: MockAchievementsRepository(store: exchangeStore),
      notificationsRepository: MockNotificationsRepository(),
      helpRepository: MockHelpRepository(),
      child: const MyApp(),
    ),
  );
}

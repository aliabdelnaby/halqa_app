import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app/app.dart';
import 'app/app_providers.dart';
import 'core/config/app_config.dart';
import 'features/auth/data/supabase_auth_repository.dart';
import 'features/matching/data/supabase_matching_repository.dart';
import 'features/profile/data/supabase_profile_repository.dart';
import 'features/requests/data/supabase_exchange_requests_repository.dart';
import 'features/sessions/data/supabase_session_room_repository.dart';
import 'features/sessions/data/supabase_sessions_repository.dart';
import 'features/skills/data/supabase_my_skills_repository.dart';
import 'features/skills/data/subject_catalog.dart';
import 'features/sessions/data/mock_session_room_repository.dart';
import 'features/achievements/data/mock_achievements_repository.dart';
import 'features/achievements/data/supabase_achievements_repository.dart';
import 'features/auth/data/mock_auth_repository.dart';
import 'features/matching/data/mock_matching_repository.dart';
import 'features/admin/data/mock_admin_repository.dart';
import 'features/moderation/data/mock_help_repository.dart';
import 'features/moderation/data/mock_moderation_repository.dart';
import 'features/moderation/data/mock_moderation_store.dart';
import 'features/admin/data/supabase_admin_repository.dart';
import 'features/moderation/data/supabase_help_repository.dart';
import 'features/moderation/data/supabase_moderation_repository.dart';
import 'features/onboarding/data/local_onboarding_repository.dart';
import 'features/profile/data/mock_profile_repository.dart';
import 'features/requests/data/mock_exchange_requests_repository.dart';
import 'features/settings/data/mock_account_preferences_repository.dart';
import 'features/settings/data/supabase_account_preferences_repository.dart';
import 'features/skills/data/mock_my_skills_repository.dart';
import 'features/skills/data/mock_my_skills_store.dart';
import 'features/sessions/data/mock_sessions_repository.dart';
import 'features/requests/data/mock_exchange_store.dart';
import 'features/settings/data/local_settings_repository.dart';
import 'features/notifications/data/mock_notifications_repository.dart';
import 'features/notifications/data/supabase_notifications_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // نحمّل الإعدادات قبل أول إطار حتى يظهر التطبيق بالثيم واللغة المحفوظين.
  final prefs = await SharedPreferences.getInstance();
  // Supabase يعمل فقط حين تُمرَّر مفاتيحه، وإلا تبقى البيانات الوهمية.
  if (AppConfig.hasSupabase) {
    await Supabase.initialize(
      url: AppConfig.supabaseUrl,
      publishableKey: AppConfig.supabasePublishableKey,
    );
  }
  // مخزن وهمي واحد يربط الطلبات والجلسات وعدّاد حسابي ببعضها.
  final exchangeStore = MockExchangeStore();
  // ومخزن مهاراتي يقرؤه الحساب وصفحة الطلب فتظهر الإضافة والتعديل فيهما.
  final skillsStore = MockMySkillsStore();
  // ومخزن الحظر يخفي المحظورين من التطابقات والرئيسية.
  final moderationStore = MockModerationStore();
  final supabase = AppConfig.hasSupabase ? Supabase.instance.client : null;
  // قائمة المواد من جدول subjects تتشاركها المستودعات التي تعرض المهارات.
  // بلغة التطبيق المحفوظة لحظة التحويل، فتتبعها أسماء المواد.
  final settingsRepository = LocalSettingsRepository(prefs);
  final subjects = supabase == null
      ? null
      : SubjectCatalog(
          supabase,
          languageCode: () => settingsRepository.loadLocale().languageCode,
        );
  final supabaseSkills = supabase == null
      ? null
      : SupabaseMySkillsRepository(supabase, subjects!);
  final supabaseModeration = supabase == null
      ? null
      : SupabaseModerationRepository(supabase);
  final supabaseMatching = supabase == null
      ? null
      : SupabaseMatchingRepository(
          supabase,
          subjects!,
          blockChanges: supabaseModeration!.changes,
        );
  final supabaseSessions = supabase == null
      ? null
      : SupabaseSessionsRepository(supabase);

  runApp(
    AppProviders(
      settingsRepository: settingsRepository,
      onboardingRepository: LocalOnboardingRepository(prefs),
      authRepository: supabase == null
          ? const MockAuthRepository()
          : SupabaseAuthRepository(supabase),
      profileRepository: supabase == null
          ? MockProfileRepository(
              store: exchangeStore,
              skillsStore: skillsStore,
            )
          : SupabaseProfileRepository(
              supabase,
              subjects!,
              skillChanges: supabaseSkills!.changes,
              sessionChanges: supabaseSessions!.changes,
              blockChanges: supabaseModeration!.changes,
            ),
      matchingRepository:
          supabaseMatching ??
          MockMatchingRepository(moderationStore: moderationStore),
      accountPreferencesRepository: supabase == null
          ? MockAccountPreferencesRepository()
          : SupabaseAccountPreferencesRepository(supabase),
      exchangeRequestsRepository: supabaseMatching == null
          ? MockExchangeRequestsRepository(
              store: exchangeStore,
              skillsStore: skillsStore,
            )
          : SupabaseExchangeRequestsRepository(
              supabase!,
              supabaseMatching,
              subjects!,
            ),
      sessionsRepository:
          supabaseSessions ?? MockSessionsRepository(store: exchangeStore),
      sessionRoomRepository: supabaseSessions == null
          ? MockSessionRoomRepository(store: exchangeStore)
          : SupabaseSessionRoomRepository(
              supabase!,
              supabaseSessions,
              onRated: supabaseSessions.notifyChanged,
            ),
      mySkillsRepository:
          supabaseSkills ?? MockMySkillsRepository(store: skillsStore),
      moderationRepository:
          supabaseModeration ??
          MockModerationRepository(store: moderationStore),
      achievementsRepository: supabaseSessions == null
          ? MockAchievementsRepository(store: exchangeStore)
          : SupabaseAchievementsRepository(
              supabase!,
              sessionChanges: supabaseSessions.changes,
            ),
      notificationsRepository: supabase == null
          ? MockNotificationsRepository()
          : SupabaseNotificationsRepository(supabase),
      helpRepository: supabase == null
          ? MockHelpRepository()
          : SupabaseHelpRepository(supabase),
      adminRepository: supabase == null
          ? MockAdminRepository()
          : SupabaseAdminRepository(supabase),
      child: const MyApp(),
    ),
  );
}

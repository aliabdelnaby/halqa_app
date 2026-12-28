import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../features/achievements/data/achievements_repository.dart';
import '../features/auth/data/auth_repository.dart';
import '../features/matching/data/matching_repository.dart';
import '../features/moderation/data/help_repository.dart';
import '../features/moderation/data/moderation_repository.dart';
import '../features/notifications/data/notifications_repository.dart';
import '../features/onboarding/data/onboarding_repository.dart';
import '../features/profile/data/profile_repository.dart';
import '../features/requests/data/exchange_requests_repository.dart';
import '../features/sessions/data/chat_media.dart';
import '../features/sessions/data/device_chat_media.dart';
import '../features/sessions/data/session_room_repository.dart';
import '../features/sessions/data/sessions_repository.dart';
import '../features/settings/data/account_preferences_repository.dart';
import '../features/skills/data/my_skills_repository.dart';
import '../features/skills/data/skills_catalog_repository.dart';
import '../features/settings/data/settings_repository.dart';
import '../features/settings/viewmodel/settings_cubit.dart';

/// يحقن الـ Repositories والـ Cubits العامة فوق التطبيق كله.
class AppProviders extends StatelessWidget {
  const AppProviders({
    super.key,
    required this.settingsRepository,
    required this.onboardingRepository,
    required this.authRepository,
    required this.profileRepository,
    required this.matchingRepository,
    required this.accountPreferencesRepository,
    required this.skillsCatalogRepository,
    required this.exchangeRequestsRepository,
    required this.sessionsRepository,
    required this.sessionRoomRepository,
    this.chatMedia = const DeviceChatMedia(),
    required this.mySkillsRepository,
    required this.moderationRepository,
    required this.achievementsRepository,
    required this.notificationsRepository,
    required this.helpRepository,
    required this.child,
  });

  final SettingsRepository settingsRepository;
  final OnboardingRepository onboardingRepository;
  final AuthRepository authRepository;
  final ProfileRepository profileRepository;
  final MatchingRepository matchingRepository;
  final AccountPreferencesRepository accountPreferencesRepository;
  final SkillsCatalogRepository skillsCatalogRepository;
  final ExchangeRequestsRepository exchangeRequestsRepository;
  final SessionsRepository sessionsRepository;
  final SessionRoomRepository sessionRoomRepository;

  /// الميكروفون والمعرض والملفات، ويُستبدل في الاختبارات.
  final ChatMedia chatMedia;
  final MySkillsRepository mySkillsRepository;
  final ModerationRepository moderationRepository;
  final AchievementsRepository achievementsRepository;
  final NotificationsRepository notificationsRepository;
  final HelpRepository helpRepository;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<SettingsRepository>.value(value: settingsRepository),
        RepositoryProvider<OnboardingRepository>.value(
          value: onboardingRepository,
        ),
        RepositoryProvider<AuthRepository>.value(value: authRepository),
        RepositoryProvider<ProfileRepository>.value(value: profileRepository),
        RepositoryProvider<MatchingRepository>.value(value: matchingRepository),
        RepositoryProvider<AccountPreferencesRepository>.value(
          value: accountPreferencesRepository,
        ),
        RepositoryProvider<SkillsCatalogRepository>.value(
          value: skillsCatalogRepository,
        ),
        RepositoryProvider<ExchangeRequestsRepository>.value(
          value: exchangeRequestsRepository,
        ),
        RepositoryProvider<SessionsRepository>.value(value: sessionsRepository),
        RepositoryProvider<SessionRoomRepository>.value(
          value: sessionRoomRepository,
        ),
        RepositoryProvider<ChatMedia>.value(value: chatMedia),
        RepositoryProvider<MySkillsRepository>.value(value: mySkillsRepository),
        RepositoryProvider<ModerationRepository>.value(
          value: moderationRepository,
        ),
        RepositoryProvider<AchievementsRepository>.value(
          value: achievementsRepository,
        ),
        RepositoryProvider<NotificationsRepository>.value(
          value: notificationsRepository,
        ),
        RepositoryProvider<HelpRepository>.value(value: helpRepository),
      ],
      child: BlocProvider(
        create: (context) => SettingsCubit(context.read<SettingsRepository>()),
        child: child,
      ),
    );
  }
}

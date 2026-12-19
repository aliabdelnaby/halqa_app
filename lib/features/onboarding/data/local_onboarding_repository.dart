import 'package:shared_preferences/shared_preferences.dart';

import 'onboarding_repository.dart';

/// تنفيذ محلي عبر shared_preferences. مشاهدة الترحيب تخص الجهاز
/// لا الحساب، فلا حاجة لنسخة Supabase.
class LocalOnboardingRepository implements OnboardingRepository {
  LocalOnboardingRepository(this._prefs);

  final SharedPreferences _prefs;

  static const _seenKey = 'onboarding_seen';

  @override
  bool hasSeenOnboarding() => _prefs.getBool(_seenKey) ?? false;

  @override
  Future<void> markOnboardingSeen() => _prefs.setBool(_seenKey, true);
}

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'app/app_providers.dart';
import 'features/onboarding/data/local_onboarding_repository.dart';
import 'features/settings/data/local_settings_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // نحمّل الإعدادات قبل أول إطار حتى يظهر التطبيق بالثيم واللغة المحفوظين.
  final prefs = await SharedPreferences.getInstance();

  runApp(
    AppProviders(
      settingsRepository: LocalSettingsRepository(prefs),
      onboardingRepository: LocalOnboardingRepository(prefs),
      child: const MyApp(),
    ),
  );
}

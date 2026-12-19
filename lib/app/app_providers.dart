import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../features/auth/data/auth_repository.dart';
import '../features/onboarding/data/onboarding_repository.dart';
import '../features/settings/data/settings_repository.dart';
import '../features/settings/viewmodel/settings_cubit.dart';

/// يحقن الـ Repositories والـ Cubits العامة فوق التطبيق كله.
class AppProviders extends StatelessWidget {
  const AppProviders({
    super.key,
    required this.settingsRepository,
    required this.onboardingRepository,
    required this.authRepository,
    required this.child,
  });

  final SettingsRepository settingsRepository;
  final OnboardingRepository onboardingRepository;
  final AuthRepository authRepository;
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
      ],
      child: BlocProvider(
        create: (context) => SettingsCubit(context.read<SettingsRepository>()),
        child: child,
      ),
    );
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../features/settings/data/settings_repository.dart';
import '../features/settings/viewmodel/settings_cubit.dart';

/// يحقن الـ Repositories والـ Cubits العامة فوق التطبيق كله.
class AppProviders extends StatelessWidget {
  const AppProviders({
    super.key,
    required this.settingsRepository,
    required this.child,
  });

  final SettingsRepository settingsRepository;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<SettingsRepository>.value(
      value: settingsRepository,
      child: BlocProvider(
        create: (context) =>
            SettingsCubit(context.read<SettingsRepository>()),
        child: child,
      ),
    );
  }
}

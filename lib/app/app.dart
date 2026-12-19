import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../core/theme/app_breakpoints.dart';
import '../core/theme/app_theme.dart';
import '../features/settings/viewmodel/settings_cubit.dart';
import '../features/settings/viewmodel/settings_state.dart';
import '../l10n/app_localizations.dart';
import 'app_router.dart';

/// جذر التطبيق: يربط الثيم واللغة من SettingsCubit بـ MaterialApp.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, settings) => MaterialApp.router(
        onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: settings.themeMode,
        // الاتجاه (RTL/LTR) يتبع اللغة تلقائياً.
        locale: settings.locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        routerConfig: AppRouter.router,
        // نحترم تكبير خط النظام حتى حد أقصى، حتى لا ينكسر التخطيط.
        builder: (context, child) => MediaQuery.withClampedTextScaling(
          maxScaleFactor: AppBreakpoints.maxTextScale,
          child: child!,
        ),
      ),
    );
  }
}

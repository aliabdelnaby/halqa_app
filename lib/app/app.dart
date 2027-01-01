import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../core/theme/app_breakpoints.dart';
import '../core/theme/app_theme.dart';
import '../features/settings/viewmodel/settings_cubit.dart';
import '../features/settings/viewmodel/settings_state.dart';
import '../l10n/app_localizations.dart';
import 'app_router.dart';

/// جذر التطبيق: يربط الثيم واللغة من SettingsCubit بـ MaterialApp.
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // يُنشأ مرة واحدة مع التطبيق، فلا يضيع موضع التنقل عند تغيير الثيم أو اللغة.
  late final _router = AppRouter.create();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, settings) => MaterialApp.router(
        onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        // فاتح أو داكن أو حسب النظام (الافتراضي)، من «المظهر» في الإعدادات.
        themeMode: settings.themeMode,
        // الاتجاه (RTL/LTR) يتبع اللغة تلقائياً.
        locale: settings.locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        routerConfig: _router,
        // نحترم تكبير خط النظام حتى حد أقصى، حتى لا ينكسر التخطيط.
        builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
          // لا AppBar في الشاشات، فأيقونات شريط الحالة تتبع الثيم من هنا.
          value: Theme.of(context).brightness == Brightness.dark
              ? SystemUiOverlayStyle.light
              : SystemUiOverlayStyle.dark,
          child: MediaQuery.withClampedTextScaling(
            maxScaleFactor: AppBreakpoints.maxTextScale,
            child: child!,
          ),
        ),
      ),
    );
  }
}

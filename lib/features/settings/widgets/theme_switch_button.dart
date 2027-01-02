import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_pill_button.dart';
import '../viewmodel/settings_cubit.dart';
import 'theme_sheet.dart';

/// زر صغير بأيقونة المظهر الحالي يفتح لوحة اختيار المظهر، بجانب زر اللغة
/// في الترحيب حتى يختار الطالب قبل التسجيل.
class ThemeSwitchButton extends StatelessWidget {
  const ThemeSwitchButton({super.key});

  @override
  Widget build(BuildContext context) {
    final mode = context.select((SettingsCubit c) => c.state.themeMode);
    return AppPillButton(
      leadingIcon: themeModeIcon(mode),
      tooltip: context.l10n.settingsThemeSheetTitle,
      onPressed: () => showThemeSheet(context),
    );
  }
}

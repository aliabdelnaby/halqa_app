import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../viewmodel/settings_cubit.dart';

/// زر يقلب بين الوضع الفاتح والداكن.
class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return FilledButton.icon(
      onPressed: () => context
          .read<SettingsCubit>()
          .toggleTheme(Theme.of(context).brightness),
      icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
      label: Text(context.l10n.toggleThemeButton),
    );
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_menu_tile.dart';
import '../viewmodel/settings_cubit.dart';

/// اسم وضع المظهر في الواجهة.
String themeModeName(BuildContext context, ThemeMode mode) => switch (mode) {
  ThemeMode.system => context.l10n.themeModeSystem,
  ThemeMode.light => context.l10n.themeModeLight,
  ThemeMode.dark => context.l10n.themeModeDark,
};

/// أيقونة كل وضع في صف الإعدادات.
IconData themeModeIcon(ThemeMode mode) => switch (mode) {
  ThemeMode.system => Icons.brightness_auto_outlined,
  ThemeMode.light => Icons.light_mode_outlined,
  ThemeMode.dark => Icons.dark_mode_outlined,
};

/// لوحة اختيار المظهر (حسب الجهاز، فاتح، داكن). يُطبَّق فوراً ويُحفظ.
Future<void> showThemeSheet(BuildContext context) => showModalBottomSheet<void>(
  context: context,
  // فوق شريط التنقل السفلي.
  useRootNavigator: true,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (_) => const _ThemeSheet(),
);

class _ThemeSheet extends StatelessWidget {
  const _ThemeSheet();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final margin = context.pageMargin;
    final current = context.select((SettingsCubit c) => c.state.themeMode);
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsetsDirectional.fromSTEB(
          margin,
          0,
          margin,
          AppSpacing.xl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: [
            Text(
              context.l10n.settingsThemeSheetTitle,
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(color: colors.onSurface),
            ),
            for (final mode in ThemeMode.values)
              AppMenuTile(
                icon: mode == current
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked,
                iconColor: mode == current
                    ? colors.secondary
                    : colors.onSurfaceVariant,
                title: themeModeName(context, mode),
                soft: true,
                onTap: () {
                  final settings = context.read<SettingsCubit>();
                  Navigator.of(context).pop();
                  if (mode != current) settings.setThemeMode(mode);
                },
              ),
          ],
        ),
      ),
    );
  }
}

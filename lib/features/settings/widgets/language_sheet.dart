import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_menu_tile.dart';
import '../viewmodel/settings_cubit.dart';

/// لغات التطبيق بأسمائها في مفاتيح الترجمة.
const appLanguageCodes = ['ar', 'en'];

/// اسم اللغة بنفسها (العربية، English) أياً كانت لغة الواجهة.
String languageName(BuildContext context, String code) => code == 'ar'
    ? context.l10n.languageNameArabic
    : context.l10n.languageNameEnglish;

/// لوحة اختيار لغة التطبيق من الإعدادات. الاختيار يُطبَّق فوراً ويُحفظ.
Future<void> showLanguageSheet(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      // فوق شريط التنقل السفلي.
      useRootNavigator: true,
      isScrollControlled: true,
      showDragHandle: true,
      // SettingsCubit فوق التطبيق كله فيصل للوحة على الـ root.
      builder: (_) => const _LanguageSheet(),
    );

class _LanguageSheet extends StatelessWidget {
  const _LanguageSheet();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final margin = context.pageMargin;
    final current = context.select(
      (SettingsCubit c) => c.state.locale.languageCode,
    );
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
              context.l10n.settingsLanguageSheetTitle,
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(color: colors.onSurface),
            ),
            for (final code in appLanguageCodes)
              AppMenuTile(
                icon: code == current
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked,
                iconColor: code == current
                    ? colors.secondary
                    : colors.onSurfaceVariant,
                title: languageName(context, code),
                soft: true,
                onTap: () {
                  final settings = context.read<SettingsCubit>();
                  Navigator.of(context).pop();
                  if (code != current) settings.setLocale(Locale(code));
                },
              ),
          ],
        ),
      ),
    );
  }
}

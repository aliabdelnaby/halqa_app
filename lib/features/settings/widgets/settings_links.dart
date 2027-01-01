import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_menu_tile.dart';
import '../../auth/model/registration_model.dart';
import '../viewmodel/settings_cubit.dart';
import 'language_sheet.dart';
import 'theme_sheet.dart';

/// روابط أسفل الإعدادات: اللغة، والمظهر، والمحظورون، والوثائق، والشروط والموافقات، ومركز
/// المساعدة.
class SettingsLinks extends StatelessWidget {
  const SettingsLinks({
    super.key,
    required this.gender,
    required this.onBlocked,
    required this.onDocuments,
    required this.onTerms,
    required this.onHelp,
    required this.onLanguage,
    required this.onTheme,
  });

  final StudentGender gender;
  final VoidCallback onBlocked;
  final VoidCallback onDocuments;
  final VoidCallback onTerms;
  final VoidCallback onHelp;
  final VoidCallback onLanguage;
  final VoidCallback onTheme;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final themeMode = context.select((SettingsCubit c) => c.state.themeMode);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        AppMenuTile(
          icon: Icons.translate,
          title: l10n.settingsLanguage,
          subtitle: languageName(
            context,
            Localizations.localeOf(context).languageCode,
          ),
          iconColor: colors.secondary,
          onTap: onLanguage,
        ),
        AppMenuTile(
          icon: themeModeIcon(themeMode),
          title: l10n.settingsTheme,
          subtitle: themeModeName(context, themeMode),
          iconColor: colors.secondary,
          onTap: onTheme,
        ),
        AppMenuTile(
          icon: Icons.block,
          title: l10n.settingsBlocked(gender.name),
          subtitle: l10n.settingsBlockedHint(gender.name),
          iconColor: colors.error,
          onTap: onBlocked,
        ),
        AppMenuTile(
          icon: Icons.gavel,
          title: l10n.settingsDocuments,
          subtitle: l10n.settingsDocumentsHint,
          onTap: onDocuments,
        ),
        AppMenuTile(
          icon: Icons.family_restroom,
          title: l10n.settingsTermsConsents,
          iconColor: colors.secondary,
          onTap: onTerms,
        ),
        AppMenuTile(
          icon: Icons.support_agent,
          title: l10n.settingsHelpCenter,
          iconColor: colors.secondary,
          onTap: onHelp,
        ),
      ],
    );
  }
}

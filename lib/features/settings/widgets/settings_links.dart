import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_menu_tile.dart';

/// روابط أسفل الإعدادات: الوثائق، والشروط والموافقات، ومركز المساعدة.
class SettingsLinks extends StatelessWidget {
  const SettingsLinks({
    super.key,
    required this.onDocuments,
    required this.onTerms,
    required this.onHelp,
  });

  final VoidCallback onDocuments;
  final VoidCallback onTerms;
  final VoidCallback onHelp;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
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

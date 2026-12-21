import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_menu_tile.dart';
import '../../auth/model/registration_model.dart';

/// روابط أسفل الإعدادات: المحظورون، والوثائق، والشروط والموافقات، ومركز
/// المساعدة.
class SettingsLinks extends StatelessWidget {
  const SettingsLinks({
    super.key,
    required this.gender,
    required this.onBlocked,
    required this.onDocuments,
    required this.onTerms,
    required this.onHelp,
  });

  final StudentGender gender;
  final VoidCallback onBlocked;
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

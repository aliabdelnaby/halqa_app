import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_menu_tile.dart';
import 'settings_section_card.dart';

/// الحساب والبيانات التعليمية: التفضيلات التعليمية، واستعادة الحساب.
class AccountDataCard extends StatelessWidget {
  const AccountDataCard({
    super.key,
    this.onEducationPrefs,
    required this.onRecovery,
  });

  /// بلا قيمة يختفي البند.
  final VoidCallback? onEducationPrefs;
  final VoidCallback onRecovery;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    return SettingsSectionCard(
      title: l10n.settingsAccountDataTitle,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: [
            if (onEducationPrefs case final onTap?)
              AppMenuTile(
                icon: Icons.school,
                title: l10n.settingsEducationPrefs,
                subtitle: l10n.settingsEducationPrefsHint,
                iconColor: colors.secondary,
                soft: true,
                onTap: onTap,
              ),
            AppMenuTile(
              icon: Icons.lock_reset,
              title: l10n.settingsRecovery,
              subtitle: l10n.settingsRecoveryHint,
              soft: true,
              onTap: onRecovery,
            ),
          ],
        ),
      ],
    );
  }
}

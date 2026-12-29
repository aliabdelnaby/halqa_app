import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_menu_tile.dart';
import 'settings_section_card.dart';

/// أمان الحساب: استعادة الحساب.
class AccountDataCard extends StatelessWidget {
  const AccountDataCard({super.key, required this.onRecovery});

  final VoidCallback onRecovery;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SettingsSectionCard(
      title: l10n.settingsAccountDataTitle,
      children: [
        AppMenuTile(
          icon: Icons.lock_reset,
          title: l10n.settingsRecovery,
          subtitle: l10n.settingsRecoveryHint,
          soft: true,
          onTap: onRecovery,
        ),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_menu_tile.dart';

/// قائمة حسابي: إكمال الملف، والطلبات، والجلسات، والإعدادات، والمساعدة.
class AccountMenu extends StatelessWidget {
  const AccountMenu({
    super.key,
    required this.incomingRequestsCount,
    required this.onSettings,
    required this.onRequests,
    required this.onSessions,
    required this.onHelp,
    required this.onCompleteProfile,
  });

  final int incomingRequestsCount;
  final VoidCallback onSettings;
  final VoidCallback onRequests;
  final VoidCallback onSessions;
  final VoidCallback onHelp;

  /// مؤقتاً يفتح تعديل الملف حتى تُصمَّم صفحة إكمال الملف والأوقات.
  final VoidCallback onCompleteProfile;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        // TODO(profile): صفحة إكمال الملف والأوقات المتاحة.
        AppMenuTile(
          icon: Icons.schedule,
          title: l10n.accountCompleteProfile,
          iconColor: colors.secondary,
          iconBoxColor: extra.turquoiseSoft,
          borderColor: colors.secondary,
          onTap: onCompleteProfile,
        ),
        AppMenuTile(
          icon: Icons.swap_horiz,
          title: l10n.accountExchangeRequests(incomingRequestsCount),
          iconBoxColor: colors.surfaceContainer,
          onTap: onRequests,
        ),
        AppMenuTile(
          icon: Icons.event_note,
          title: l10n.accountActiveSessions,
          iconColor: colors.secondary,
          iconBoxColor: extra.turquoiseSoft,
          onTap: onSessions,
        ),
        AppMenuTile(
          icon: Icons.settings,
          title: l10n.accountSettings,
          iconBoxColor: colors.surfaceContainer,
          onTap: onSettings,
        ),
        AppMenuTile(
          icon: Icons.support_agent,
          title: l10n.accountHelp,
          iconColor: colors.secondary,
          iconBoxColor: extra.turquoiseSoft,
          onTap: onHelp,
        ),
      ],
    );
  }
}

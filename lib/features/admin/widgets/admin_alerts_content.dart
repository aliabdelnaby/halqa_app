import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../../shared/widgets/app_trust_note.dart';
import '../model/admin_alert_model.dart';
import 'admin_alert_tile.dart';
import 'admin_empty_card.dart';

/// قائمة التنبيهات الأحدث أولاً، وتحت الرأس سطر يذكّر بأن القرار للمدير.
/// بلا تنبيهات بطاقة فارغة مطمئنة.
class AdminAlertsContent extends StatelessWidget {
  const AdminAlertsContent({
    super.key,
    required this.alerts,
    required this.now,
    required this.onOpen,
  });

  final List<AdminAlertModel> alerts;
  final DateTime now;
  final ValueChanged<AdminAlertModel> onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppScrollPage(
      spacing: AppSpacing.md,
      children: [
        AppTrustNote(text: l10n.adminAlertsNote, center: false),
        if (alerts.isEmpty)
          AdminEmptyCard(
            icon: Icons.verified_user,
            title: l10n.adminAlertsEmptyTitle,
            body: l10n.adminAlertsEmptyBody,
            teal: true,
          )
        else
          for (final alert in alerts)
            AdminAlertTile(
              key: ValueKey(alert.id),
              alert: alert,
              now: now,
              onTap: () => onOpen(alert),
            ),
      ],
    );
  }
}

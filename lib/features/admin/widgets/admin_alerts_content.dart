import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/paged_items.dart';
import '../../../shared/widgets/app_paged_scroll_page.dart';
import '../../../shared/widgets/app_trust_note.dart';
import '../model/admin_alert_model.dart';
import 'admin_alert_tile.dart';
import 'admin_empty_card.dart';

/// قائمة التنبيهات الأحدث أولاً صفحةً بعد صفحة، وتحت الرأس سطر يذكّر بأن
/// القرار للمدير. بلا تنبيهات بطاقة فارغة مطمئنة.
class AdminAlertsContent extends StatelessWidget {
  const AdminAlertsContent({
    super.key,
    required this.page,
    required this.now,
    required this.onOpen,
    required this.onLoadMore,
  });

  final PagedItems<AdminAlertModel> page;
  final DateTime now;
  final ValueChanged<AdminAlertModel> onOpen;
  final VoidCallback onLoadMore;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppPagedScrollPage<AdminAlertModel>(
      spacing: AppSpacing.md,
      header: [AppTrustNote(text: l10n.adminAlertsNote, center: false)],
      page: page,
      onLoadMore: onLoadMore,
      empty: AdminEmptyCard(
        icon: Icons.verified_user,
        title: l10n.adminAlertsEmptyTitle,
        body: l10n.adminAlertsEmptyBody,
        teal: true,
      ),
      itemBuilder: (context, alert) => AdminAlertTile(
        key: ValueKey(alert.id),
        alert: alert,
        now: now,
        onTap: () => onOpen(alert),
      ),
    );
  }
}

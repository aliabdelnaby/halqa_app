import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../shared/widgets/app_inbox_tile.dart';
import '../model/admin_alert_model.dart';
import 'admin_alert_text.dart';

/// بطاقة تنبيه بشكل بطاقة الإشعار: أيقونة النوع بلون خطورته، والنص والوقت.
class AdminAlertTile extends StatelessWidget {
  const AdminAlertTile({
    super.key,
    required this.alert,
    required this.now,
    required this.onTap,
  });

  final AdminAlertModel alert;
  final DateTime now;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final (background, foreground) = switch (alert.tone) {
      AdminAlertTone.danger => (colors.errorContainer, colors.error),
      AdminAlertTone.warning => (
        extra.warningContainer,
        extra.onWarningContainer,
      ),
      AdminAlertTone.info => (extra.purpleSoft, colors.primary),
    };
    return AppInboxTile(
      icon: alert.icon,
      iconBackground: background,
      iconColor: foreground,
      title: alert.title(context),
      body: alert.body(context),
      time: context.timeAgo(alert.createdAt, now),
      unread: !alert.isRead,
      onTap: onTap,
    );
  }
}

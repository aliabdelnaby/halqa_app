import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../shared/widgets/app_inbox_tile.dart';
import '../../auth/model/registration_model.dart';
import '../model/notification_model.dart';
import 'notification_text.dart';

/// بطاقة إشعار: أيقونة النوع بلون نبرته، والعنوان والنص بجنس الطالب والوقت.
class NotificationTile extends StatelessWidget {
  const NotificationTile({
    super.key,
    required this.notification,
    required this.gender,
    required this.now,
    required this.onTap,
  });

  final NotificationModel notification;
  final StudentGender gender;
  final DateTime now;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final (iconBackground, iconColor) = switch (notification.tone) {
      NotificationIconTone.purple => (extra.purpleSoft, colors.primary),
      NotificationIconTone.teal => (extra.turquoiseSoft, colors.secondary),
      NotificationIconTone.warning => (
        extra.warningContainer,
        extra.onWarningContainer,
      ),
      NotificationIconTone.success => (
        extra.successContainer,
        extra.onSuccessContainer,
      ),
      NotificationIconTone.error => (colors.errorContainer, colors.error),
    };
    return AppInboxTile(
      icon: notification.icon,
      iconBackground: iconBackground,
      iconColor: iconColor,
      title: notification.title(context),
      body: notification.body(context, gender),
      time: notification.timeAgo(context, now),
      unread: !notification.isRead,
      onTap: onTap,
    );
  }
}

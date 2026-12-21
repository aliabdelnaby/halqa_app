import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';
import '../model/notification_model.dart';
import 'notification_text.dart';

/// بطاقة إشعار: أيقونة النوع في دائرة، والعنوان والنص والوقت، وسهم.
/// غير المقروء بخلفية تركوازية فاتحة وحدود ونقطة قبل العنوان.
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
    final text = Theme.of(context).textTheme;
    final unread = !notification.isRead;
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
    return Semantics(
      button: true,
      label: unread ? context.l10n.notificationsUnread : null,
      child: DecoratedBox(
        // الظل خارج Material لأن القص على الزاوية يخفيه من داخلها.
        decoration: BoxDecoration(
          borderRadius: AppRadius.cardAll,
          boxShadow: AppShadows.sm(colors.shadow),
        ),
        child: Material(
          // نصف شفافية حتى تبقى دائرة الأيقونة التركوازية ظاهرة فوقها.
          color: unread
              ? extra.turquoiseSoft.withValues(alpha: 0.5)
              : colors.surfaceContainerLowest,
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.cardAll,
            side: BorderSide(
              color: unread ? colors.secondary : colors.surfaceContainerHigh,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                spacing: AppSpacing.md,
                children: [
                  Container(
                    width: AppSizes.avatarMd,
                    height: AppSizes.avatarMd,
                    decoration: BoxDecoration(
                      color: iconBackground,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      notification.icon,
                      size: AppSizes.iconMd,
                      color: iconColor,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: AppSpacing.xs,
                      children: [
                        Row(
                          spacing: AppSpacing.sm,
                          children: [
                            Flexible(
                              child: Text(
                                notification.title(context),
                                style: text.titleSmall?.copyWith(
                                  color: colors.onSurface,
                                ),
                              ),
                            ),
                            if (unread)
                              Container(
                                width: AppSizes.badgeDot,
                                height: AppSizes.badgeDot,
                                decoration: BoxDecoration(
                                  color: colors.secondary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                          ],
                        ),
                        Text(
                          notification.body(context, gender),
                          style: text.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        Text(
                          notification.timeAgo(context, now),
                          style: AppTextStyles.bodySmallStrong.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    size: AppSizes.iconMd,
                    color: colors.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

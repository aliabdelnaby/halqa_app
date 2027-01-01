import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_extra_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/l10n_extension.dart';

/// بطاقة في قائمة وارد (إشعارات الطالب وتنبيهات المدير): أيقونة في دائرة،
/// والعنوان والنص والوقت، وسهم. غير المقروء بخلفية تركوازية فاتحة وحدود
/// ونقطة بعد العنوان.
class AppInboxTile extends StatelessWidget {
  const AppInboxTile({
    super.key,
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.title,
    required this.body,
    required this.time,
    required this.unread,
    required this.onTap,
  });

  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String title;
  final String body;
  final String time;
  final bool unread;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final text = Theme.of(context).textTheme;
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
                    child: Icon(icon, size: AppSizes.iconMd, color: iconColor),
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
                                title,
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
                          body,
                          style: text.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        Text(
                          time,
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

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';

/// «لا توجد إشعارات بعد»: جرس في دائرة تركوازية كبيرة، وعنوان ووصف.
class NotificationsEmptyCard extends StatelessWidget {
  const NotificationsEmptyCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return AppCard(
      elevated: true,
      padding: const EdgeInsets.all(AppSpacing.xxl),
      child: Column(
        spacing: AppSpacing.lg,
        children: [
          Container(
            width: AppSizes.avatarXl,
            height: AppSizes.avatarXl,
            decoration: BoxDecoration(
              color: context.extraColors.turquoiseSoft,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.notifications_none,
              size: AppSizes.emptyStateIcon,
              color: colors.secondary,
            ),
          ),
          Text(
            l10n.notificationsEmptyTitle,
            textAlign: TextAlign.center,
            style: text.titleLarge?.copyWith(color: colors.onSurface),
          ),
          Text(
            l10n.notificationsEmptyBody,
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

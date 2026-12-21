import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_icon_circle_button.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../viewmodel/notifications_state.dart';

/// نهاية رأس الإشعارات: «قراءة الكل» (أو «تمت القراءة») وزر الإعدادات.
/// أثناء التحميل وعند الخطأ كبسولة هيكلية فقط كما في التصميم.
/// [Flexible] حتى تلتف الكبسولة بدل أن تتجاوز الرأس في الشاشات الضيقة.
class NotificationsHeaderActions extends StatelessWidget {
  const NotificationsHeaderActions({
    super.key,
    required this.state,
    required this.onMarkAllRead,
    required this.onSettings,
  });

  final NotificationsState state;
  final VoidCallback onMarkAllRead;
  final VoidCallback onSettings;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (state.status != LoadStatus.success) {
      return ExcludeSemantics(
        child: Container(
          width: AppSizes.headerSkeletonPill,
          height: AppSizes.iconButton,
          decoration: BoxDecoration(
            color: context.extraColors.purpleSoft,
            borderRadius: AppRadius.pillAll,
          ),
        ),
      );
    }
    final hasItems = state.notifications.isNotEmpty;
    return Flexible(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.sm,
        children: [
          if (hasItems)
            Flexible(
              child: state.hasUnread
                  ? Semantics(
                      button: true,
                      child: InkWell(
                        onTap: onMarkAllRead,
                        borderRadius: AppRadius.pillAll,
                        child: AppStatusChip(
                          label: l10n.notificationsMarkAllRead,
                          tone: AppChipTone.teal,
                        ),
                      ),
                    )
                  : AppStatusChip(
                      label: l10n.notificationsAllRead,
                      tone: AppChipTone.purple,
                    ),
            ),
          AppIconCircleButton(
            icon: Icons.settings,
            tooltip: l10n.notificationsSettingsTooltip,
            onPressed: onSettings,
          ),
        ],
      ),
    );
  }
}

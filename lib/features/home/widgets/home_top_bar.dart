import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/app_brand_top_bar.dart';
import '../../../shared/widgets/app_icon_circle_button.dart';
import '../../notifications/viewmodel/unread_notifications_cubit.dart';
import '../../profile/viewmodel/account_cubit.dart';

/// رأس الرئيسية: الهوية، وزر الإشعارات، وصورة الطالب التي تفتح حسابي.
class HomeTopBar extends StatelessWidget {
  const HomeTopBar({
    super.key,
    required this.onNotifications,
    required this.onAccount,
    this.leadingActions = const [],
  });

  final VoidCallback onNotifications;
  final VoidCallback onAccount;

  /// أزرار إضافية قبل الإشعارات (مثل التصفية في التطابقات).
  final List<Widget> leadingActions;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final account = context.select((AccountCubit c) => c.state.account);
    return AppBrandTopBar(
      actions: [
        ...leadingActions,
        AppIconCircleButton(
          icon: Icons.notifications,
          tooltip: l10n.notificationsTooltip,
          showBadge: context.select((UnreadNotificationsCubit c) => c.state),
          onPressed: onNotifications,
        ),
        if (account != null)
          Tooltip(
            message: l10n.navAccount,
            child: InkWell(
              onTap: onAccount,
              customBorder: const CircleBorder(),
              child: AppAvatar(
                name: account.displayName,
                size: AppSizes.avatarSm,
              ),
            ),
          ),
      ],
    );
  }
}

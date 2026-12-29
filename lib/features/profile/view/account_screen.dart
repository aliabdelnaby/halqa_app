import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/app_refresh_view.dart';
import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_brand_top_bar.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_icon_circle_button.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_note_card.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../../core/utils/load_status.dart';
import '../../notifications/viewmodel/unread_notifications_cubit.dart';
import '../viewmodel/account_cubit.dart';
import '../widgets/account_menu.dart';
import '../widgets/account_profile_card.dart';
import 'open_profile_completion.dart';
import '../../moderation/view/open_help.dart';
import '../../notifications/view/open_notifications.dart';

/// حسابي: بطاقة الطالب وإحصائياته، وروابط الملف والطلبات والإعدادات.
class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = context.watch<AccountCubit>().state;
    final account = state.account;
    return Scaffold(
      body: Column(
        children: [
          AppBrandTopBar(
            actions: [
              AppIconCircleButton(
                icon: Icons.notifications,
                tooltip: l10n.notificationsTooltip,
                showBadge: context.select(
                  (UnreadNotificationsCubit c) => c.state,
                ),
                onPressed: context.openNotifications,
              ),
            ],
          ),

          Expanded(
            child: AppRefreshView(
              onRefresh: () => context.read<AccountCubit>().load(quiet: true),
              child: switch (account) {
                _ when state.status == LoadStatus.failure => AppErrorView(
                  onRetry: context.read<AccountCubit>().load,
                ),
                final a? => AppScrollPage(
                  children: [
                    AccountProfileCard(account: a),
                    AccountMenu(
                      incomingRequestsCount: a.incomingRequestsCount,
                      onSettings: () => context.push(AppRoutes.accountSettings),
                      onRequests: () => context.push(AppRoutes.accountRequests),
                      onSessions: () => context.push(AppRoutes.accountSessions),
                      onHelp: context.openHelp,
                      onCompleteProfile: context.openProfileCompletion,
                    ),
                    AppNoteCard(
                      icon: Icons.lock_person,
                      text: l10n.accountProtectedNote,
                      tone: AppNoteTone.success,
                    ),
                  ],
                ),
                _ => const AppLoadingView(),
              },
            ),
          ),
        ],
      ),
    );
  }
}

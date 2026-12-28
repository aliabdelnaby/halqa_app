import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_icon_circle_button.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../../auth/data/auth_repository.dart';
import '../../moderation/view/open_help.dart';
import '../../profile/viewmodel/account_cubit.dart';
import '../data/account_preferences_repository.dart';
import '../viewmodel/account_settings_cubit.dart';
import '../viewmodel/account_settings_state.dart';
import '../widgets/account_settings_content.dart';

/// الإعدادات والخصوصية: وسيلة التواصل، والإشعارات، والخصوصية، والوثائق،
/// وتسجيل الخروج وحذف الحساب.
class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AccountSettingsCubit(
        context.read<AccountPreferencesRepository>(),
        context.read<AuthRepository>(),
      )..load(),
      child: const _AccountSettingsView(),
    );
  }
}

class _AccountSettingsView extends StatelessWidget {
  const _AccountSettingsView();

  void _retry(BuildContext context) {
    context.read<AccountCubit>().load();
    context.read<AccountSettingsCubit>().load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final account = context.watch<AccountCubit>().state;
    final settings = context.watch<AccountSettingsCubit>().state;
    final failed =
        account.status == LoadStatus.failure ||
        settings.status == LoadStatus.failure;
    final ready = settings.status == LoadStatus.success;
    return MultiBlocListener(
      listeners: [
        BlocListener<AccountSettingsCubit, AccountSettingsState>(
          listenWhen: (a, b) => !a.isSignedOut && b.isSignedOut,
          listener: (context, _) => context.go(AppRoutes.authGateway),
        ),
        BlocListener<AccountSettingsCubit, AccountSettingsState>(
          listenWhen: (a, b) => !a.deleteFailed && b.deleteFailed,
          listener: (context, _) =>
              showAppSnackBar(context, l10n.deleteAccountFailed),
        ),
      ],
      child: Scaffold(
        body: Column(
          children: [
            AppTopBar(
              title: l10n.accountSettings,
              onBack: () => context.canPop()
                  ? context.pop()
                  : context.go(AppRoutes.account),
              trailing: AppIconCircleButton(
                icon: Icons.help_outline,
                tooltip: l10n.settingsHelpTooltip,
                iconColor: Theme.of(context).colorScheme.primary,
                onPressed: context.openHelp,
              ),
            ),
            Expanded(
              child: switch (account.account) {
                _ when failed => AppErrorView(onRetry: () => _retry(context)),
                final a? when ready => AccountSettingsContent(account: a),
                _ => const AppLoadingView(),
              },
            ),
          ],
        ),
      ),
    );
  }
}

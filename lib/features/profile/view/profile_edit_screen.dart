import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../../auth/model/registration_model.dart';
import '../../moderation/model/help_faq.dart';
import '../data/profile_repository.dart';
import '../viewmodel/profile_edit_cubit.dart';
import '../viewmodel/profile_edit_state.dart';
import '../widgets/discard_changes_dialog.dart';
import '../widgets/profile_edit_content.dart';
import '../widgets/profile_edit_footer.dart';

/// تعديل الملف الشخصي فوق شريط التنقل. بعد الحفظ تبقى الصفحة برسالة نجاح،
/// والخروج بتعديلات غير محفوظة يسأل أولاً.
class ProfileEditScreen extends StatelessWidget {
  const ProfileEditScreen({super.key, required this.gender});

  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ProfileEditCubit(context.read<ProfileRepository>())..load(),
      child: _ProfileEditView(gender: gender),
    );
  }
}

class _ProfileEditView extends StatelessWidget {
  const _ProfileEditView({required this.gender});

  final StudentGender gender;

  void _close(BuildContext context) =>
      context.canPop() ? context.pop() : context.go(AppRoutes.account);

  Future<void> _leave(BuildContext context) async {
    final state = context.read<ProfileEditCubit>().state;
    if (!state.hasChanges || await showDiscardChangesDialog(context, gender)) {
      if (context.mounted) _close(context);
    }
  }

  void _onSubmit(BuildContext context, ProfileEditState state) {
    final l10n = context.l10n;
    switch (state.submit) {
      case ProfileEditSubmit.saved:
        showAppSnackBar(context, l10n.profileEditSaved, success: true);
      case ProfileEditSubmit.failure:
        showAppSnackBar(context, l10n.profileEditSaveFailed);
      case ProfileEditSubmit.idle || ProfileEditSubmit.saving:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileEditCubit>();
    final state = context.watch<ProfileEditCubit>().state;
    final loaded = (state.account, state.original);
    return BlocListener<ProfileEditCubit, ProfileEditState>(
      listenWhen: (a, b) => a.submit != b.submit,
      listener: _onSubmit,
      // رجوع الجهاز يمر بالسؤال نفسه حين توجد تعديلات.
      child: PopScope(
        canPop: !state.hasChanges,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _leave(context);
        },
        child: Scaffold(
          body: Column(
            children: [
              AppTopBar(
                title: context.l10n.profileEditTitle,
                onBack: () => _leave(context),
              ),
              Expanded(
                child: switch (loaded) {
                  _ when state.status == LoadStatus.failure => AppErrorView(
                    onRetry: cubit.load,
                  ),
                  (final account?, final initial?) => ProfileEditContent(
                    account: account,
                    initial: initial,
                    onContactSupport: () => context.push(
                      AppRoutes.helpTab(HelpTab.support),
                      extra: gender,
                    ),
                    // TODO(profile): صفحة تغيير كلمة المرور حين تُصمَّم.
                    onChangePassword: () =>
                        showAppSnackBar(context, context.l10n.comingSoon),
                  ),
                  _ => const AppLoadingView(),
                },
              ),
              if (state.status == LoadStatus.success)
                ProfileEditFooter(
                  isSaving: state.isSaving,
                  onSave: state.canSave ? cubit.save : null,
                  onCancel: () => _leave(context),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

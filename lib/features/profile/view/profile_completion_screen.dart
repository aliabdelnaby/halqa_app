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
import '../../skills/model/my_skill_model.dart';
import '../../skills/viewmodel/skill_form_state.dart';
import '../data/profile_repository.dart';
import '../model/profile_completion_model.dart';
import '../viewmodel/profile_completion_cubit.dart';
import '../viewmodel/profile_completion_state.dart';
import '../widgets/profile_completion_content.dart';

/// إكمال الملف والأوقات المتاحة فوق شريط التنقل. كل اختيار يُحفظ فوراً، فلا
/// زر حفظ ولا سؤال عند الرجوع.
class ProfileCompletionScreen extends StatelessWidget {
  const ProfileCompletionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ProfileCompletionCubit(context.read<ProfileRepository>())..load(),
      child: const _ProfileCompletionView(),
    );
  }
}

class _ProfileCompletionView extends StatelessWidget {
  const _ProfileCompletionView();

  void _close(BuildContext context) =>
      context.canPop() ? context.pop() : context.go(AppRoutes.account);

  /// النبذة في تعديل الملف، والمهارات في نموذج الإضافة بنوعها. الصفحة تتحدث
  /// بعد الرجوع من تغييرات الحساب.
  Future<void> _openStep(
    BuildContext context,
    ProfileCompletionStep step,
  ) async {
    final gender = context.read<ProfileCompletionCubit>().state.account?.gender;
    final kind = switch (step) {
      ProfileCompletionStep.teachSkills => SkillKind.teach,
      ProfileCompletionStep.learnSkills => SkillKind.learn,
      _ => null,
    };
    if (kind == null) {
      context.push(AppRoutes.profileEdit, extra: gender);
      return;
    }
    final l10n = context.l10n;
    final result = await context.push<SkillFormResult>(
      AppRoutes.skillAdd(kind),
      extra: gender,
    );
    if (result == SkillFormResult.added && context.mounted) {
      showAppSnackBar(context, l10n.skillAdded);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCompletionCubit>();
    final state = context.watch<ProfileCompletionCubit>().state;
    return BlocListener<ProfileCompletionCubit, ProfileCompletionState>(
      listenWhen: (a, b) => b.saveFailed && !a.saveFailed,
      listener: (context, _) =>
          showAppSnackBar(context, context.l10n.availabilitySaveFailed),
      child: Scaffold(
        body: Column(
          children: [
            AppTopBar(
              title: context.l10n.profileCompletionTitle,
              onBack: () => _close(context),
            ),
            Expanded(
              child: switch (state.completion) {
                _ when state.status == LoadStatus.failure => AppErrorView(
                  onRetry: cubit.load,
                ),
                final completion? when state.status == LoadStatus.success =>
                  ProfileCompletionContent(
                    completion: completion,
                    onStep: (step) => _openStep(context, step),
                    onToggle: cubit.toggle,
                    onClearAll: cubit.clearAll,
                  ),
                _ => const AppLoadingView(),
              },
            ),
          ],
        ),
      ),
    );
  }
}

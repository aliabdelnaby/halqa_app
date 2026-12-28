import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/app_refresh_view.dart';
import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../auth/model/registration_model.dart';
import '../../home/widgets/home_top_bar.dart';
import '../../profile/viewmodel/account_cubit.dart';
import '../data/my_skills_repository.dart';
import '../model/my_skill_model.dart';
import '../viewmodel/my_skills_cubit.dart';
import '../viewmodel/skill_form_state.dart';
import '../widgets/my_skills_content.dart';
import '../../notifications/view/open_notifications.dart';

/// تبويب مهاراتي: ما أستطيع تعليمه وما أريد تعلمه، والإضافة والتعديل.
class MySkillsScreen extends StatelessWidget {
  const MySkillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          MySkillsCubit(context.read<MySkillsRepository>())..load(),
      child: const _MySkillsView(),
    );
  }
}

class _MySkillsView extends StatelessWidget {
  const _MySkillsView();

  /// النموذج يُفتح فوق الشريط، وبعد الحفظ أو الحذف نحدّث القائمة والحساب
  /// (الرئيسية وصفحة الطلب تقرآن المهارات منه).
  Future<void> _openForm(
    BuildContext context,
    String location,
    StudentGender gender,
  ) async {
    final l10n = context.l10n;
    final result = await context.push<SkillFormResult>(location, extra: gender);
    if (result == null || !context.mounted) return;
    context.read<MySkillsCubit>().load();
    context.read<AccountCubit>().load();
    showAppSnackBar(context, switch (result) {
      SkillFormResult.added => l10n.skillAdded,
      SkillFormResult.updated => l10n.skillUpdated,
      SkillFormResult.deleted => l10n.skillDeleted,
    });
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MySkillsCubit>();
    final state = context.watch<MySkillsCubit>().state;
    final gender =
        context.select((AccountCubit c) => c.state.account?.gender) ??
        StudentGender.male;
    return Scaffold(
      body: Column(
        children: [
          HomeTopBar(
            onNotifications: context.openNotifications,
            onAccount: () => context.go(AppRoutes.account),
          ),

          Expanded(
            child: AppRefreshView(
              onRefresh: () => cubit.load(quiet: true),
              child: switch (state.status) {
                LoadStatus.success => MySkillsContent(
                  state: state,
                  gender: gender,
                  onTabChanged: cubit.selectTab,
                  onAdd: () =>
                      _openForm(context, AppRoutes.skillAdd(state.tab), gender),
                  onEdit: (MySkillModel skill) => _openForm(
                    context,
                    AppRoutes.skillEdit(skill.subject.id),
                    gender,
                  ),
                ),
                LoadStatus.failure => AppErrorView(onRetry: cubit.load),
                LoadStatus.loading => const AppLoadingView(),
              },
            ),
          ),
        ],
      ),
    );
  }
}

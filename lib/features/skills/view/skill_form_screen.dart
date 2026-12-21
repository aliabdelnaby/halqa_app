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
import '../data/my_skills_repository.dart';
import '../model/my_skill_model.dart';
import '../viewmodel/skill_form_cubit.dart';
import '../viewmodel/skill_form_state.dart';
import '../widgets/delete_skill_dialog.dart';
import '../widgets/skill_form_content.dart';

/// إضافة مهارة (بنوع مختار مسبقاً) أو تعديلها بمعرّف مادتها، فوق شريط التنقل.
/// تُغلق بنتيجة [SkillFormResult] تعرضها «مهاراتي».
class SkillFormScreen extends StatelessWidget {
  const SkillFormScreen({
    super.key,
    required this.gender,
    this.initialKind = SkillKind.teach,
    this.editSubjectId,
  });

  final StudentGender gender;
  final SkillKind initialKind;
  final String? editSubjectId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SkillFormCubit(
        context.read<MySkillsRepository>(),
        initialKind: initialKind,
        editSubjectId: editSubjectId,
      )..load(),
      child: _SkillFormView(gender: gender),
    );
  }
}

class _SkillFormView extends StatelessWidget {
  const _SkillFormView({required this.gender});

  final StudentGender gender;

  void _back(BuildContext context) =>
      context.canPop() ? context.pop() : context.go(AppRoutes.skills);

  void _onSubmit(BuildContext context, SkillFormState state) {
    if (state.result case final result?) {
      context.canPop() ? context.pop(result) : context.go(AppRoutes.skills);
    } else if (state.submit == SkillFormSubmit.failure) {
      showAppSnackBar(context, context.l10n.skillSaveFailed);
    }
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final cubit = context.read<SkillFormCubit>();
    final title = cubit.state.editing?.subject.title ?? '';
    if (await showDeleteSkillDialog(context, title)) cubit.delete();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = context.watch<SkillFormCubit>().state;
    return BlocListener<SkillFormCubit, SkillFormState>(
      listenWhen: (a, b) => a.submit != b.submit || a.result != b.result,
      listener: _onSubmit,
      child: Scaffold(
        body: Column(
          children: [
            AppTopBar(
              title: context.read<SkillFormCubit>().editSubjectId == null
                  ? l10n.mySkillsAddSkill
                  : l10n.skillFormEditTitle,
              onBack: () => _back(context),
            ),
            Expanded(
              child: switch (state.status) {
                LoadStatus.success => SkillFormContent(
                  gender: gender,
                  onDelete: () => _confirmDelete(context),
                ),
                LoadStatus.failure => AppErrorView(
                  onRetry: context.read<SkillFormCubit>().load,
                ),
                LoadStatus.loading => const AppLoadingView(),
              },
            ),
          ],
        ),
      ),
    );
  }
}

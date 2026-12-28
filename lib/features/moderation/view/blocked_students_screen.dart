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
import '../../../shared/widgets/app_top_bar.dart';
import '../../auth/model/registration_model.dart';
import '../../profile/viewmodel/account_cubit.dart';
import '../data/moderation_repository.dart';
import '../model/blocked_student_model.dart';
import '../viewmodel/blocked_students_cubit.dart';
import '../widgets/blocked_students_content.dart';

/// «الطلاب المحظورون» في الإعدادات، وإلغاء الحظر منها.
class BlockedStudentsScreen extends StatelessWidget {
  const BlockedStudentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          BlockedStudentsCubit(context.read<ModerationRepository>())..load(),
      child: const _BlockedStudentsView(),
    );
  }
}

class _BlockedStudentsView extends StatelessWidget {
  const _BlockedStudentsView();

  Future<void> _unblock(
    BuildContext context,
    BlockedStudentModel student,
  ) async {
    final message = context.l10n.unblockDone(student.username);
    final done = await context.read<BlockedStudentsCubit>().unblock(student);
    if (done && context.mounted) showAppSnackBar(context, message);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BlockedStudentsCubit>();
    final state = context.watch<BlockedStudentsCubit>().state;
    final gender =
        context.select((AccountCubit c) => c.state.account?.gender) ??
        StudentGender.male;
    return Scaffold(
      body: Column(
        children: [
          AppTopBar(
            title: context.l10n.settingsBlocked(gender.name),
            onBack: () => context.canPop()
                ? context.pop()
                : context.go(AppRoutes.accountSettings),
          ),

          Expanded(
            child: AppRefreshView(
              onRefresh: () =>
                  context.read<BlockedStudentsCubit>().load(quiet: true),
              child: switch (state.status) {
                LoadStatus.failure => AppErrorView(onRetry: cubit.load),
                LoadStatus.success => BlockedStudentsContent(
                  state: state,
                  gender: gender,
                  onUnblock: (s) => _unblock(context, s),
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

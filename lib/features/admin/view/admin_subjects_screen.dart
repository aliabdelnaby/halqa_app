import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_refresh_view.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../data/admin_repository.dart';
import '../viewmodel/admin_subjects_cubit.dart';
import '../widgets/admin_subject_actions.dart';
import '../widgets/admin_subjects_content.dart';

/// «المواد الدراسية» فوق شريط التنقل، تُفتح من الإعدادات: البحث والتصفية،
/// وزر + للإضافة، والضغط على مادة لتعديلها أو حذفها، والمفتاح لإيقافها.
class AdminSubjectsScreen extends StatelessWidget {
  const AdminSubjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AdminSubjectsCubit(context.read<AdminRepository>())..load(),
      child: const _AdminSubjectsView(),
    );
  }
}

class _AdminSubjectsView extends StatelessWidget {
  const _AdminSubjectsView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AdminSubjectsCubit>();
    final state = context.watch<AdminSubjectsCubit>().state;
    final ready = state.status == LoadStatus.success && !state.isBusy;
    return Scaffold(
      body: Column(
        children: [
          AppTopBar(
            title: l10n.adminSubjectsTitle,
            onBack: context.pop,
            trailing: IconButton.filledTonal(
              tooltip: l10n.adminSubjectAdd,
              onPressed: ready ? () => editAdminSubject(context) : null,
              icon: const Icon(Icons.add),
            ),
          ),
          Expanded(
            child: AppRefreshView(
              onRefresh: () => cubit.load(quiet: true),
              child: switch (state.status) {
                LoadStatus.failure => AppErrorView(onRetry: cubit.load),
                LoadStatus.success => AdminSubjectsContent(
                  state: state,
                  onSearch: cubit.search,
                  onFilter: cubit.selectFilter,
                  onEdit: (s) => editAdminSubject(context, s),
                  onActiveChanged: (s, active) =>
                      setAdminSubjectActive(context, s, active),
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

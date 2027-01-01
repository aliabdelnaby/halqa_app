import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_refresh_view.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../data/admin_repository.dart';
import '../viewmodel/admin_students_cubit.dart';
import '../viewmodel/admin_students_state.dart';
import '../widgets/admin_students_content.dart';

/// تبويب «الطلاب» في واجهة المدير: البحث والتصفية وفتح بيانات الطالب.
/// [filter] يفتحه على شريحة (مثل الموقوفين من الرئيسية).
class AdminStudentsScreen extends StatelessWidget {
  const AdminStudentsScreen({super.key, this.filter});

  final AdminStudentFilter? filter;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AdminStudentsCubit(context.read<AdminRepository>(), filter: filter)
            ..load(),
      child: _AdminStudentsView(filter: filter),
    );
  }
}

class _AdminStudentsView extends StatefulWidget {
  const _AdminStudentsView({required this.filter});

  final AdminStudentFilter? filter;

  @override
  State<_AdminStudentsView> createState() => _AdminStudentsViewState();
}

class _AdminStudentsViewState extends State<_AdminStudentsView> {
  // التبويب يبقى حياً بين التنقلات، فالشريحة تتبع الرابط الجديد.
  @override
  void didUpdateWidget(_AdminStudentsView oldWidget) {
    super.didUpdateWidget(oldWidget);
    final filter = widget.filter;
    if (filter != null && filter != oldWidget.filter) {
      context.read<AdminStudentsCubit>().selectFilter(filter);
    }
  }

  // الإيقاف أو تعديل الصف من بيانات الطالب يظهر في القائمة بعد الرجوع.
  Future<void> _open(String id) async {
    final cubit = context.read<AdminStudentsCubit>();
    await context.push(AppRoutes.adminStudent(id));
    await cubit.load(quiet: true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AdminStudentsCubit>();
    final state = context.watch<AdminStudentsCubit>().state;
    return Scaffold(
      body: Column(
        children: [
          AppTopBar(
            title: l10n.adminNavStudents,
            centerTitle: false,
            trailing: state.status == LoadStatus.success
                ? AppStatusChip(
                    label: l10n.adminStudentsCount(state.total),
                    tone: AppChipTone.purple,
                  )
                : null,
          ),
          Expanded(
            child: AppRefreshView(
              onRefresh: () => cubit.load(quiet: true),
              child: switch (state.status) {
                LoadStatus.failure => AppErrorView(onRetry: cubit.load),
                LoadStatus.success => AdminStudentsContent(
                  state: state,
                  onSearch: cubit.search,
                  onFilter: cubit.selectFilter,
                  onOpen: _open,
                  onLoadMore: cubit.loadMore,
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

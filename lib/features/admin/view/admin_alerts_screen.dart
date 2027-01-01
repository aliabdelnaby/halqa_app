import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_icon_circle_button.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_refresh_view.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../data/admin_repository.dart';
import '../model/admin_alert_model.dart';
import '../viewmodel/admin_alerts_cubit.dart';
import '../widgets/admin_alerts_content.dart';

/// «التنبيهات» فوق شريط التنقل، تُفتح من جرس رئيسية المدير. فتح التنبيه
/// يعلّمه مقروءاً ويفتح بيانات الطالب، أو قسم البلاغات أو الدعم للمتأخر.
class AdminAlertsScreen extends StatelessWidget {
  const AdminAlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AdminAlertsCubit(context.read<AdminRepository>())..load(),
      child: const _AdminAlertsView(),
    );
  }
}

class _AdminAlertsView extends StatelessWidget {
  const _AdminAlertsView();

  void _open(BuildContext context, AdminAlertModel alert) {
    context.read<AdminAlertsCubit>().markRead(alert);
    final destination = switch (alert.type) {
      AdminAlertType.staleReport => AppRoutes.adminReports,
      AdminAlertType.staleSupport => AppRoutes.adminSupport,
      _ => switch (alert.studentId) {
        final id? => AppRoutes.adminStudent(id),
        // حساب محذوف: يكفي أن يُقرأ التنبيه.
        null => null,
      },
    };
    if (destination != null) context.go(destination);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AdminAlertsCubit>();
    final state = context.watch<AdminAlertsCubit>().state;
    return Scaffold(
      body: Column(
        children: [
          AppTopBar(
            title: l10n.adminAlertsTitle,
            onBack: context.pop,
            // «قراءة الكل» ما دام هناك تنبيه غير مقروء.
            trailing: state.hasUnread
                ? AppIconCircleButton(
                    icon: Icons.done_all,
                    tooltip: l10n.notificationsMarkAllRead,
                    onPressed: cubit.markAllRead,
                  )
                : null,
          ),
          Expanded(
            child: AppRefreshView(
              onRefresh: () => cubit.load(quiet: true),
              child: switch (state.status) {
                LoadStatus.failure => AppErrorView(onRetry: cubit.load),
                LoadStatus.success => AdminAlertsContent(
                  page: state.page,
                  now: DateTime.now(),
                  onOpen: (alert) => _open(context, alert),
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

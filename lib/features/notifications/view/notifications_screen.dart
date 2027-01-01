import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/app_refresh_view.dart';
import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../../auth/model/registration_model.dart';
import '../../moderation/model/help_faq.dart';
import '../data/notifications_repository.dart';
import '../model/notification_model.dart';
import '../viewmodel/notifications_cubit.dart';
import '../viewmodel/notifications_state.dart';
import '../widgets/notifications_content.dart';
import '../widgets/notifications_header_actions.dart';

/// الإشعارات فوق شريط التنقل. الضغط على إشعار يعلّمه مقروءاً ويفتح صفحته.
/// [gender] يأتي مع الانتقال لأن الصفحة خارج التبويبات فلا ترى الحساب.
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key, required this.gender});

  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          NotificationsCubit(context.read<NotificationsRepository>())..load(),
      child: _NotificationsView(gender: gender),
    );
  }
}

class _NotificationsView extends StatelessWidget {
  const _NotificationsView({required this.gender});

  final StudentGender gender;

  /// الصفحة التي يفتحها الإشعار، أو null لما يُقرأ في مكانه (الإعلان).
  static String? _destination(NotificationModel n) => switch (n.type) {
    NotificationType.fullMatch => switch (n.targetId) {
      final id? => AppRoutes.matchDetails(id),
      null => AppRoutes.matches,
    },
    NotificationType.newRequest => AppRoutes.exchangeRequests(),
    NotificationType.requestRejected => AppRoutes.exchangeRequests(sent: true),
    NotificationType.sessionReminder ||
    NotificationType.sessionCancelled ||
    NotificationType.sessionMissed ||
    NotificationType.ratingRequired ||
    NotificationType.requestAccepted => AppRoutes.accountSessions,
    NotificationType.pointsEarned => AppRoutes.achievementsBadges(points: true),
    NotificationType.skillApproved ||
    NotificationType.skillRemoved => AppRoutes.skills,
    // «بلاغاتي» في تبويب «الإبلاغ والدعم».
    NotificationType.reportUpdate => AppRoutes.helpTab(HelpTab.support),
    NotificationType.bioRemoved => AppRoutes.profileEdit,
    // نص الإعلان كاملاً في القائمة، فلا صفحة له.
    // وبلاغات ⋮ لا تظهر في «بلاغاتي»، فيُقرأ إشعار مراجعتها في مكانه.
    NotificationType.announcement || NotificationType.reportReviewed => null,
  };

  void _open(BuildContext context, NotificationModel n) {
    context.read<NotificationsCubit>().markRead(n.id);
    final destination = _destination(n);
    if (destination == null) return;
    if (n.type == NotificationType.reportUpdate) {
      // المساعدة خارج التبويبات مثل هذه الصفحة: تُفتح فوقها والرجوع يعود هنا.
      context.push(destination, extra: gender);
    } else if (n.type == NotificationType.bioRemoved) {
      // تعديل الملف يحتاج الجنس لصياغة نصوصه.
      context.go(destination, extra: gender);
    } else {
      // go لا push: الوجهات داخل التبويبات، وهذه الصفحة فوقها.
      context.go(destination);
    }
  }

  Future<void> _markAllRead(BuildContext context) async {
    final message = context.l10n.notificationsMarkFailed;
    final saved = await context.read<NotificationsCubit>().markAllRead();
    if (!saved && context.mounted) showAppSnackBar(context, message);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NotificationsCubit>();
    return BlocBuilder<NotificationsCubit, NotificationsState>(
      builder: (context, state) => Scaffold(
        body: Column(
          children: [
            AppTopBar(
              title: context.l10n.notificationsTitle,
              centerTitle: false,
              onBack: () =>
                  context.canPop() ? context.pop() : context.go(AppRoutes.home),
              trailing: NotificationsHeaderActions(
                state: state,
                onMarkAllRead: () => _markAllRead(context),
                onSettings: () => context.go(AppRoutes.accountSettings),
              ),
            ),

            Expanded(
              child: AppRefreshView(
                onRefresh: () =>
                    context.read<NotificationsCubit>().load(quiet: true),
                child: NotificationsContent(
                  state: state,
                  gender: gender,
                  onOpen: (n) => _open(context, n),
                  onRetry: cubit.load,
                  onLoadMore: cubit.loadMore,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

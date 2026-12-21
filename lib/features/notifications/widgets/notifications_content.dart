import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_constrained_content.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../auth/model/registration_model.dart';
import '../../matching/widgets/matches_message_card.dart';
import '../model/notification_model.dart';
import '../viewmodel/notifications_state.dart';
import 'notification_tile.dart';
import 'notifications_empty_card.dart';
import 'notifications_skeleton.dart';

/// جسم الإشعارات حسب الحالة: هياكل، أو خطأ فوق هياكل، أو «لا توجد
/// إشعارات بعد» في وسط الصفحة، أو المجموعات (اليوم، هذا الأسبوع، أقدم).
class NotificationsContent extends StatelessWidget {
  const NotificationsContent({
    super.key,
    required this.state,
    required this.gender,
    required this.onOpen,
    required this.onRetry,
  });

  final NotificationsState state;
  final StudentGender gender;
  final ValueChanged<NotificationModel> onOpen;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return switch (state.status) {
      LoadStatus.success when state.notifications.isEmpty => _centered(
        context,
        const NotificationsEmptyCard(),
      ),
      LoadStatus.success => AppScrollPage(
        spacing: AppSpacing.md,
        children: [
          for (final (i, (group, items)) in state.groups.indexed) ...[
            if (i > 0) const SizedBox(height: AppSpacing.sm),
            _groupTitle(context, group),
            for (final n in items)
              NotificationTile(
                notification: n,
                gender: gender,
                now: state.now,
                onTap: () => onOpen(n),
              ),
          ],
        ],
      ),
      LoadStatus.failure => AppScrollPage(
        spacing: AppSpacing.xxl,
        children: [
          MatchesMessageCard(
            icon: Icons.cloud_off,
            tone: MatchesMessageTone.error,
            title: l10n.notificationsLoadFailed,
            body: l10n.matchDetailsLoadFailedBody(gender.name),
            actionLabel: l10n.retry,
            onAction: onRetry,
          ),
          const NotificationsSkeleton(),
        ],
      ),
      LoadStatus.loading => const AppScrollPage(
        children: [NotificationsSkeleton()],
      ),
    };
  }

  Widget _groupTitle(BuildContext context, NotificationGroup group) {
    final l10n = context.l10n;
    return Text(
      switch (group) {
        NotificationGroup.today => l10n.notificationsToday,
        NotificationGroup.thisWeek => l10n.notificationsThisWeek,
        NotificationGroup.older => l10n.notificationsOlder,
      },
      style: Theme.of(context).textTheme.titleSmall
          ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
    );
  }

  /// في وسط المساحة، ويُمرَّر إن ضاقت (هاتف بالعرض أو خط مكبّر).
  Widget _centered(BuildContext context, Widget child) {
    final margin = context.pageMargin;
    return LayoutBuilder(
      builder: (context, box) => SingleChildScrollView(
        padding: EdgeInsets.all(margin),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: math.max(0, box.maxHeight - margin * 2),
          ),
          child: Center(child: AppConstrainedContent(child: child)),
        ),
      ),
    );
  }
}

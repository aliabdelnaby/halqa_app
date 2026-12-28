import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_no_results.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../../shared/widgets/app_segmented_tabs.dart';
import '../viewmodel/sessions_state.dart';
import '../model/session_model.dart';
import 'session_card.dart';

/// تبويبا القادمة والسابقة، ثم بطاقات التبويب المختار.
class SessionsContent extends StatelessWidget {
  const SessionsContent({
    super.key,
    required this.state,
    required this.myName,
    required this.onTabChanged,
    required this.onOpenChat,
    required this.onFinish,
    required this.onCancel,
  });

  final SessionsState state;
  final String myName;
  final ValueChanged<SessionsTab> onTabChanged;

  /// شات الجلسة (القادمة والسابقة)، وإنهاؤها ثم التقييم.
  final ValueChanged<SessionModel> onOpenChat;
  final ValueChanged<SessionModel> onFinish;
  final ValueChanged<SessionModel> onCancel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final upcoming = state.tab == SessionsTab.upcoming;
    final sessions = state.visible;
    final now = DateTime.now();
    return AppScrollPage(
      children: [
        AppSegmentedTabs(
          labels: [l10n.sessionsTabUpcoming, l10n.sessionsTabPast],
          selectedIndex: state.tab.index,
          onChanged: (i) => onTabChanged(SessionsTab.values[i]),
        ),
        if (sessions.isEmpty)
          AppNoResults(
            icon: Icons.event_busy,
            message: upcoming
                ? l10n.sessionsEmptyUpcoming
                : l10n.sessionsEmptyPast,
          ),
        for (final (i, session) in sessions.indexed)
          SessionCard(
            key: ValueKey(session.id),
            session: session,
            myName: myName,
            // الأقرب موعداً هي المفصّلة.
            detailed: upcoming && i == 0,
            onJoin: () => onOpenChat(session),
            onFinish: () => onFinish(session),
            onCancel: session.canCancelAt(now) ? () => onCancel(session) : null,
            isCancelling: state.busySessionId == session.id,
          ),
      ],
    );
  }
}

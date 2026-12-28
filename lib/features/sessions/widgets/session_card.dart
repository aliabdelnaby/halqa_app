import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../model/session_model.dart';
import 'session_actions.dart';
import 'session_goals_list.dart';
import 'session_info_row.dart';
import 'session_people_avatars.dart';

/// بطاقة جلسة. الأقرب موعداً مفصّلة (حدود تركوازية وأهداف وزرّان)،
/// وغيرها مختصرة، والسابقة بلا أزرار وبشارة «مكتملة».
class SessionCard extends StatelessWidget {
  const SessionCard({
    super.key,
    required this.session,
    required this.myName,
    required this.detailed,
    required this.onJoin,
    required this.onFinish,
  });

  final SessionModel session;
  final String myName;
  final bool detailed;
  final VoidCallback onJoin;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final upcoming = session.status == SessionStatus.upcoming;
    // السابقة بلا أزرار، فالضغط عليها يفتح محادثتها للقراءة.
    final card = AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      elevated: detailed,
      borderColor: detailed ? colors.secondary : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.md,
            children: [
              SessionPeopleAvatars(myName: myName, peerName: session.peerName),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.xs,
                  children: [
                    Text(
                      l10n.sessionSkillsPair(
                        session.firstSkill,
                        session.secondSkill,
                      ),
                      style: text.titleLarge?.copyWith(color: colors.onSurface),
                    ),
                    Text(
                      l10n.sessionParticipants(myName, session.peerName),
                      style: text.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: upcoming
                    ? AppStatusChip(
                        label: l10n.sessionDayTime(
                          context.weekday(session.startsAt),
                          context.timeOfDay(session.startsAt),
                        ),
                        tone: detailed ? AppChipTone.teal : AppChipTone.purple,
                      )
                    : AppStatusChip(
                        label: l10n.sessionCompleted,
                        tone: AppChipTone.success,
                      ),
              ),
            ],
          ),
          SessionInfoRow(session: session, detailed: detailed),
          if (detailed && session.goals.isNotEmpty)
            SessionGoalsList(goals: session.goals),
          if (upcoming)
            SessionActions(
              detailed: detailed,
              onJoin: onJoin,
              onFinish: onFinish,
            ),
        ],
      ),
    );
    if (upcoming) return card;
    return Semantics(
      button: true,
      child: GestureDetector(onTap: onJoin, child: card),
    );
  }
}

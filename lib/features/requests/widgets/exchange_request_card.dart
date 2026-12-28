import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_danger_text_button.dart';
import '../../auth/model/registration_model.dart';
import '../../sessions/widgets/session_goals_list.dart';
import '../model/exchange_request_item_model.dart';
import 'accepted_request_footer.dart';
import 'rejection_reason_box.dart';
import 'request_peer_header.dart';
import 'request_reply_actions.dart';
import 'request_schedule_box.dart';
import 'request_schedule_row.dart';
import 'request_skills_box.dart';

/// بطاقة طلب تبادل وارد أو مرسل، وأسفلها يتغير حسب الحالة:
/// أزرار الرد (وارد ينتظر)، أو «إلغاء الطلب» (مرسل ينتظر)، أو زر جلساتي
/// (مقبول)، أو سبب الرفض (مرفوض).
class ExchangeRequestCard extends StatelessWidget {
  const ExchangeRequestCard({
    super.key,
    required this.request,
    required this.gender,
    required this.highlighted,
    required this.isBusy,
    required this.onAccept,
    required this.onReject,
    required this.onCancel,
    required this.onViewSessions,
  });

  final ExchangeRequestItemModel request;
  final StudentGender gender;

  /// حدود تركوازية للبطاقة البارزة.
  final bool highlighted;
  final bool isBusy;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  /// إلغاء طلب مرسل ما زال ينتظر.
  final VoidCallback onCancel;
  final VoidCallback onViewSessions;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final awaitingMe =
        request.isIncoming && request.status == RequestStatus.pending;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      elevated: highlighted,
      borderColor: highlighted ? colors.secondary : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          RequestPeerHeader(request: request),
          RequestSkillsBox(request: request, gender: gender),
          // المستلم يرى ما سيتناولانه قبل أن يقرر.
          if (request.goals.isNotEmpty) SessionGoalsList(goals: request.goals),
          if (awaitingMe)
            RequestScheduleBox(startsAt: request.startsAt)
          else
            RequestScheduleRow(request: request),
          ...switch (request.status) {
            RequestStatus.pending when awaitingMe => [
              Divider(height: 1, color: colors.surfaceContainerHigh),
              RequestReplyActions(
                isBusy: isBusy,
                onAccept: onAccept,
                onReject: onReject,
              ),
            ],
            RequestStatus.pending => [
              Divider(height: 1, color: colors.surfaceContainerHigh),
              AppDangerTextButton(
                label: context.l10n.requestCancel,
                icon: Icons.close,
                isLoading: isBusy,
                onPressed: onCancel,
              ),
            ],
            RequestStatus.accepted => [
              Divider(height: 1, color: colors.surfaceContainerHigh),
              AcceptedRequestFooter(onViewSessions: onViewSessions),
            ],
            RequestStatus.rejected when request.rejection != null => [
              RejectionReasonBox(rejection: request.rejection!),
            ],
            _ => const <Widget>[],
          },
        ],
      ),
    );
  }
}

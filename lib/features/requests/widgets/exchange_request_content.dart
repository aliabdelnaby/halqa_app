import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../auth/model/registration_model.dart';
import '../../matching/widgets/public_profile_header_card.dart';
import '../model/exchange_request_options_model.dart';
import '../viewmodel/exchange_request_cubit.dart';
import '../viewmodel/exchange_request_state.dart';
import 'exchange_details_card.dart';
import 'exchange_goals_card.dart';
import 'exchange_message_card.dart';
import 'exchange_summary_card.dart';
import 'peer_availability_card.dart';
import 'session_schedule_card.dart';
import 'skill_choice_card.dart';
import 'who_starts_card.dart';

/// نموذج طلب التبادل بعد التحميل، وفي آخره زر الإرسال.
class ExchangeRequestContent extends StatelessWidget {
  const ExchangeRequestContent({
    super.key,
    required this.options,
    required this.gender,
  });

  final ExchangeRequestOptionsModel options;

  /// جنس الطالب الحالي (والزميل من الجنس نفسه دائماً).
  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final cubit = context.read<ExchangeRequestCubit>();
    final state = context.watch<ExchangeRequestCubit>().state;
    final g = gender.name;
    return AppScrollPage(
      spacing: AppSpacing.xl,
      children: [
        PublicProfileHeaderCard(profile: options.peer, showBio: false),
        SkillChoiceCard(
          title: l10n.exchangeTeachTitle,
          subtitle: l10n.exchangeTeachSubtitle(g),
          options: options.teachOptions,
          selected: state.teachSkill,
          onSelect: cubit.selectTeachSkill,
        ),
        SkillChoiceCard(
          title: l10n.exchangeLearnTitle,
          subtitle: l10n.exchangeLearnSubtitle(g),
          options: options.learnOptions,
          selected: state.learnSkill,
          onSelect: cubit.selectLearnSkill,
          teal: true,
        ),
        if ((state.teachSkill, state.learnSkill) case (final t?, final l?))
          ExchangeSummaryCard(
            gender: gender,
            peerName: options.peer.firstName,
            teachSkill: t,
            learnSkill: l,
          ),
        WhoStartsCard(gender: gender),
        ExchangeDetailsCard(gender: gender),
        // أوقات الزميل فوق الموعد مباشرة ليختار منها.
        PeerAvailabilityCard(
          availability: options.peerAvailability,
          peerName: options.peer.firstName,
          gender: gender,
        ),
        SessionScheduleCard(
          gender: gender,
          date: state.date,
          startMinutes: state.startMinutes,
          firstDate: cubit.firstDate,
          lastDate: cubit.lastDate,
          isTimeInPast: state.isTimeInPast,
          onDate: cubit.selectDate,
          onStartMinutes: cubit.selectStartMinutes,
        ),
        ExchangeGoalsCard(
          gender: gender,
          contactIndexes: state.contactGoalIndexes,
          onChanged: cubit.updateGoals,
        ),
        ExchangeMessageCard(
          gender: gender,
          hasContactInfo: state.messageHasContact,
          onChanged: cubit.updateMessage,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: [
            // معطّل حتى يكتمل الموعد (كما في التصميم) ويُكتب هدف واحد على الأقل.
            AppPrimaryButton(
              label: l10n.exchangeSubmit,
              isLoading: state.submitStatus == SubmitStatus.submitting,
              onPressed: state.canSubmit ? cubit.submit : null,
            ),
            Text(
              l10n.exchangeSubmitCaption(g),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),
          ],
        ),
      ],
    );
  }
}

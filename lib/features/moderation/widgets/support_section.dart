import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../auth/model/registration_model.dart';
import '../../matching/widgets/matches_message_card.dart';
import '../viewmodel/help_cubit.dart';
import '../viewmodel/help_state.dart';
import 'my_reports_card.dart';
import 'support_request_form.dart';
import 'support_sent_card.dart';
import 'urgent_help_card.dart';

/// تبويب «الإبلاغ والدعم»: المساعدة العاجلة، ثم النموذج (أو بطاقة النجاح
/// بعد الإرسال)، ثم «بلاغاتي».
class SupportSection extends StatelessWidget {
  const SupportSection({super.key, required this.state, required this.gender});

  final HelpState state;
  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<HelpCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: [
        UrgentHelpCard(gender: gender),
        if (state.formStatus == SupportFormStatus.sent)
          SupportSentCard(gender: gender, onSendAnother: cubit.newRequest)
        else
          SupportRequestForm(
            // مفتاح جديد مع «إرسال طلب آخر» حتى تُفرغ الحقول.
            key: ValueKey(state.formVersion),
            gender: gender,
            isSending: state.formStatus == SupportFormStatus.sending,
            onSubmit: (type, subject, details) async {
              final message = l10n.helpSendFailed(gender.name);
              final ok = await cubit.submit(
                type: type,
                subject: subject,
                details: details,
              );
              if (!ok && context.mounted) showAppSnackBar(context, message);
            },
          ),
        switch (state.status) {
          LoadStatus.success => MyReportsCard(
            reports: state.reports,
            gender: gender,
            now: state.now,
          ),
          LoadStatus.failure => MatchesMessageCard(
            icon: Icons.cloud_off,
            tone: MatchesMessageTone.error,
            title: l10n.helpReportsLoadFailed,
            body: l10n.matchDetailsLoadFailedBody(gender.name),
            actionLabel: l10n.retry,
            actionIcon: Icons.refresh,
            onAction: cubit.load,
          ),
          LoadStatus.loading => const _ReportsSkeleton(),
        },
      ],
    );
  }
}

/// هيكل «بلاغاتي» أثناء التحميل.
class _ReportsSkeleton extends StatelessWidget {
  const _ReportsSkeleton();

  @override
  Widget build(BuildContext context) {
    final soft = Theme.of(context).colorScheme.surfaceContainer;
    Widget block() => Container(
      height: AppSizes.messageIconBox,
      decoration: BoxDecoration(color: soft, borderRadius: AppRadius.cardAll),
    );
    return ExcludeSemantics(
      child: AppCard(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(spacing: AppSpacing.lg, children: [block(), block()]),
      ),
    );
  }
}

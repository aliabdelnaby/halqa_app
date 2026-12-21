import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_note_card.dart';
import '../../auth/model/registration_model.dart';

/// «كيف سيجري التبادل»: الجلسة، ومن يبدأ، واقتراح التقسيم، والموعد.
class MatchExchangeStepsCard extends StatelessWidget {
  const MatchExchangeStepsCard({super.key, required this.gender});

  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Text(
            l10n.matchDetailsHowTitle,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(color: colors.onSurface),
          ),
          _StepRow(
            icon: Icons.videocam_outlined,
            color: colors.secondary,
            text: l10n.matchDetailsHowOnline,
          ),
          _StepRow(
            icon: Icons.looks_one_outlined,
            color: colors.primary,
            text: l10n.matchDetailsHowSenderFirst(gender.name),
          ),
          AppNoteCard(
            icon: Icons.lightbulb_outline,
            text: l10n.matchDetailsHowSplitTip,
          ),
          _StepRow(
            icon: Icons.calendar_today_outlined,
            color: colors.secondary,
            text: l10n.matchDetailsHowSchedule,
          ),
        ],
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({required this.icon, required this.color, required this.text});

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.sm,
      children: [
        Icon(icon, size: AppSizes.iconMd, color: color),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: Theme.of(context).colorScheme.onSurface),
          ),
        ),
      ],
    );
  }
}

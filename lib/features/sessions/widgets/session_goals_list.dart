import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/session_model.dart';

/// «أهداف الجلسة»: كل هدف في سطر ومعه مدته.
class SessionGoalsList extends StatelessWidget {
  const SessionGoalsList({super.key, required this.goals});

  final List<SessionGoalModel> goals;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.sm,
      children: [
        Text(
          l10n.sessionGoalsTitle,
          style: text.titleMedium?.copyWith(color: colors.onSurface),
        ),
        for (final goal in goals)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: AppSpacing.md),
            child: Text(
              l10n.sessionGoalLine(goal.title, goal.minutes),
              style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
            ),
          ),
      ],
    );
  }
}

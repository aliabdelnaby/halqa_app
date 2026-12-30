import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_trailing_row.dart';

/// أسفل الطلب المقبول: نوع الجلسة، وزر يفتح جلساتي.
class AcceptedRequestFooter extends StatelessWidget {
  const AcceptedRequestFooter({super.key, required this.onViewSessions});

  final VoidCallback onViewSessions;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    return Row(
      spacing: AppSpacing.md,
      children: [
        Expanded(
          child: AppTrailingRow(
            leading: Text(
              l10n.requestOnlineSession,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),
            trailing: FilledButton(
              onPressed: onViewSessions,
              child: Text(
                l10n.requestViewInSessions,
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

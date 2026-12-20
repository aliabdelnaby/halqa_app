import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/session_model.dart';

/// كبسولة معلومات الجلسة بفواصل نقطية. المفصّلة بأيقونات (المدة والمكان)،
/// والمختصرة نص فقط، والسابقة يسبقها تاريخها.
class SessionInfoRow extends StatelessWidget {
  const SessionInfoRow({
    super.key,
    required this.session,
    required this.detailed,
  });

  final SessionModel session;
  final bool detailed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final style = Theme.of(context).textTheme.bodyMedium
        ?.copyWith(color: colors.onSurfaceVariant);
    Widget item(String label, [IconData? icon, Color? iconColor]) => Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.xs,
      children: [
        if (icon != null) Icon(icon, size: AppSizes.iconMd, color: iconColor),
        Flexible(child: Text(label, style: style)),
      ],
    );
    final items = detailed
        ? [
            item(
              l10n.exchangeDurationChip(session.durationMinutes),
              Icons.schedule,
              colors.primary,
            ),
            item(l10n.sessionOnline, Icons.videocam_outlined, colors.secondary),
          ]
        : [
            if (session.status == SessionStatus.completed)
              item(context.longDate(session.startsAt)),
            item(l10n.sessionDurationLabel(session.durationMinutes)),
            item(l10n.sessionOnline),
            if (session.status == SessionStatus.upcoming)
              item(l10n.sessionSenderTeachesFirst),
          ];
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: context.extraColors.purpleSoft,
        borderRadius: AppRadius.buttonAll,
      ),
      child: Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.xs,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          for (final (i, child) in items.indexed) ...[
            if (i > 0) Text('•', style: style),
            child,
          ],
        ],
      ),
    );
  }
}

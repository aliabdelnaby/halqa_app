import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/session_model.dart';

/// شريط تركوازي تحت الرأس قبل موعد الجلسة.
class ChatUpcomingBanner extends StatelessWidget {
  const ChatUpcomingBanner({super.key, required this.session});

  final SessionModel session;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.extraColors.turquoiseSoft,
        border: Border(bottom: BorderSide(color: colors.secondaryContainer)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.pageMargin,
          vertical: AppSpacing.md,
        ),
        child: Row(
          spacing: AppSpacing.sm,
          children: [
            Icon(
              Icons.schedule,
              size: AppSizes.iconMd,
              color: colors.secondary,
            ),
            Expanded(
              child: Text(
                context.l10n.sessionChatUpcomingBanner(
                  context.weekday(session.startsAt),
                  context.timeOfDay(session.startsAt),
                  SessionModel.writingOpensBefore.inMinutes,
                ),
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: colors.onSurface),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

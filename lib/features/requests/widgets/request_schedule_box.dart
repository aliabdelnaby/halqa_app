import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/exchange_request_model.dart';

/// الموعد المقترح بالتفصيل في الطلب الوارد قبل الرد: التاريخ والوقت والمدة.
class RequestScheduleBox extends StatelessWidget {
  const RequestScheduleBox({super.key, required this.startsAt});

  final DateTime startsAt;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final accent = text.bodyMedium?.copyWith(color: colors.primary);
    final value = text.bodyMedium?.copyWith(color: colors.onSurface);
    Widget iconText(IconData icon, String label) => Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.xs,
      children: [
        Icon(icon, size: AppSizes.iconMd, color: colors.primary),
        Flexible(child: Text(label, style: value)),
      ],
    );
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: context.extraColors.purpleSoft,
        borderRadius: AppRadius.buttonAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.sm,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.xs,
            children: [
              Text(l10n.requestProposedTime, style: accent),
              Text(
                l10n.requestSessionDuration(
                  ExchangeRequestModel.sessionMinutes,
                ),
                style: accent,
              ),
            ],
          ),
          Wrap(
            spacing: AppSpacing.xl,
            runSpacing: AppSpacing.xs,
            children: [
              iconText(Icons.calendar_month, context.longDate(startsAt)),
              iconText(Icons.schedule, context.timeOfDay(startsAt)),
            ],
          ),
          Text(
            l10n.requestOnlineSession,
            style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

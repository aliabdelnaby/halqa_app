import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/exchange_request_item_model.dart';
import '../model/exchange_request_model.dart';

/// الموعد في سطر واحد: مقترح (بنفسجي)، أو مؤكد بعد القبول (تركوازي)،
/// أو ملغى بعد الرفض أو الإلغاء أو انتهاء الموعد.
class RequestScheduleRow extends StatelessWidget {
  const RequestScheduleRow({super.key, required this.request});

  final ExchangeRequestItemModel request;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final text = Theme.of(context).textTheme;
    final accepted = request.status == RequestStatus.accepted;
    final date = context.longDate(request.startsAt);
    final time = context.timeOfDay(request.startsAt);
    final icon = switch (request.status) {
      RequestStatus.pending => Icons.event,
      RequestStatus.accepted => Icons.event_available,
      RequestStatus.rejected ||
      RequestStatus.cancelled ||
      RequestStatus.expired => Icons.event_busy,
    };
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: accepted ? extra.turquoiseSoft : extra.purpleSoft,
        borderRadius: AppRadius.buttonAll,
      ),
      child: Row(
        spacing: AppSpacing.sm,
        children: [
          Icon(
            icon,
            size: AppSizes.iconMd,
            color: accepted ? colors.secondary : colors.primary,
          ),
          Expanded(
            child: Text(
              accepted
                  ? l10n.requestConfirmedOn(date, time)
                  : l10n.requestProposedOn(date, time),
              style: text.bodyMedium?.copyWith(color: colors.primary),
            ),
          ),
          Text(
            l10n.exchangeDurationChip(ExchangeRequestModel.sessionMinutes),
            style: text.labelLarge?.copyWith(color: colors.primary),
          ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../model/completed_exchange_model.dart';
import '../../../shared/widgets/app_trailing_row.dart';

/// بند في سجل النقاط: سبب النقاط، والزميل والتاريخ، وعددها.
class PointsLogTile extends StatelessWidget {
  const PointsLogTile({super.key, required this.exchange});

  final CompletedExchangeModel exchange;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: context.extraColors.purpleSoft,
        borderRadius: AppRadius.cardAll,
      ),
      child: Row(
        spacing: AppSpacing.md,
        children: [
          Expanded(
            child: AppTrailingRow(
              leading: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.xs,
                children: [
                  Text(
                    l10n.pointsEntryTitle(
                      exchange.taughtSkill,
                      exchange.learnedSkill,
                    ),
                    style: text.titleSmall?.copyWith(color: colors.onSurface),
                  ),
                  Text(
                    l10n.achievementsExchangeMeta(
                      exchange.peerUsername,
                      context.dayMonth(exchange.completedAt),
                    ),
                    style: text.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              trailing: AppStatusChip(
                label: l10n.pointsAmount(exchange.points),
                tone: AppChipTone.success,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

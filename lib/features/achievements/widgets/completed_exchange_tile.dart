import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../model/completed_exchange_model.dart';

/// تبادل مكتمل في السجل: الزميل، و«علّمت ↔ تعلّمت»، والتاريخ، ووسم «مكتمل».
class CompletedExchangeTile extends StatelessWidget {
  const CompletedExchangeTile({super.key, required this.exchange});

  final CompletedExchangeModel exchange;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        spacing: AppSpacing.md,
        children: [
          AppAvatar(name: exchange.peerUsername, size: AppSizes.avatarMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                Text(
                  l10n.achievementsExchangeTitle(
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
          ),
          Flexible(
            child: AppStatusChip(
              label: l10n.achievementsCompleted,
              tone: AppChipTone.success,
            ),
          ),
        ],
      ),
    );
  }
}

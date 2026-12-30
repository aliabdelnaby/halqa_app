import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../auth/widgets/education_stage_text.dart';
import '../model/exchange_request_item_model.dart';
import 'request_status_chip.dart';
import '../../../shared/widgets/app_trailing_row.dart';

/// رأس بطاقة الطلب: صورة الزميل بالحروف واسمه وصفه، وشارة الحالة.
class RequestPeerHeader extends StatelessWidget {
  const RequestPeerHeader({super.key, required this.request});

  final ExchangeRequestItemModel request;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.md,
      children: [
        AppAvatar(name: request.peerName, size: AppSizes.avatarLg),
        Expanded(
          child: AppTrailingRow(
            alignment: TableCellVerticalAlignment.top,
            leading: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                Text(
                  request.peerName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: text.titleLarge?.copyWith(color: colors.onSurface),
                ),
                Text(
                  request.peerStage.gradeLine(
                    l10n,
                    request.peerGrade,
                    withPrefix: false,
                  ),
                  style: text.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            trailing: RequestStatusChip(request: request),
          ),
        ),
      ],
    );
  }
}

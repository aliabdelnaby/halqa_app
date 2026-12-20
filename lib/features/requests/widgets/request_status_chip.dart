import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../model/exchange_request_item_model.dart';

/// شارة حالة الطلب: بانتظار الرد (برتقالي)، مقبول (أخضر)، مرفوض (أحمر).
class RequestStatusChip extends StatelessWidget {
  const RequestStatusChip({super.key, required this.request});

  final ExchangeRequestItemModel request;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (label, tone) = switch (request.status) {
      RequestStatus.pending when request.isIncoming => (
        l10n.requestStatusAwaitingYou,
        AppChipTone.warning,
      ),
      RequestStatus.pending => (
        l10n.requestStatusAwaitingPeer,
        AppChipTone.warning,
      ),
      RequestStatus.accepted => (
        l10n.requestStatusAccepted,
        AppChipTone.success,
      ),
      RequestStatus.rejected => (l10n.requestStatusRejected, AppChipTone.error),
    };
    return AppStatusChip(label: label, tone: tone);
  }
}

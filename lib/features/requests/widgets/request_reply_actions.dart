import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';

/// زرّا الرد على الطلب الوارد: قبول التبادل والموعد معاً، أو رفض الطلب.
class RequestReplyActions extends StatelessWidget {
  const RequestReplyActions({
    super.key,
    required this.isBusy,
    required this.onAccept,
    required this.onReject,
  });

  /// أثناء إرسال الرد يتعطل الزرّان ويظهر مؤشر في زر القبول.
  final bool isBusy;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    return Row(
      spacing: AppSpacing.md,
      children: [
        Expanded(
          child: FilledButton(
            onPressed: isBusy ? null : onAccept,
            child: isBusy
                ? SizedBox.square(
                    dimension: AppSpacing.lg,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: colors.primary,
                    ),
                  )
                : Text(l10n.requestAccept, textAlign: TextAlign.center),
          ),
        ),
        Expanded(
          child: OutlinedButton(
            onPressed: isBusy ? null : onReject,
            style: OutlinedButton.styleFrom(
              foregroundColor: colors.error,
              side: BorderSide(color: colors.error),
            ),
            child: Text(l10n.requestReject, textAlign: TextAlign.center),
          ),
        ),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/rejection_reason_model.dart';
import 'rejection_reason_text.dart';

/// سبب رفض الطلب في كبسولة حمراء فاتحة.
class RejectionReasonBox extends StatelessWidget {
  const RejectionReasonBox({super.key, required this.rejection});

  final RejectionReasonModel rejection;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: colors.errorContainer,
        borderRadius: AppRadius.buttonAll,
      ),
      child: Text(
        l10n.requestRejectionLine(rejection.text(l10n)),
        style: Theme.of(context).textTheme.bodyMedium
            ?.copyWith(color: colors.onErrorContainer),
      ),
    );
  }
}

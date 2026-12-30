import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../viewmodel/admin_announcement_state.dart';

/// سطر عدد من سيصلهم الإعلان: أثناء الحساب، أو العدد، أو «لا يوجد طلاب»،
/// أو الفشل بـ«إعادة المحاولة».
class AdminAudienceCount extends StatelessWidget {
  const AdminAudienceCount({
    super.key,
    required this.state,
    required this.onRetry,
  });

  final AdminAnnouncementState state;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final count = state.audienceCount;
    if (state.countFailed) {
      // Wrap حتى ينزل الزر تحت النص في الشاشة الضيقة مع الخط المكبّر.
      return Wrap(
        spacing: AppSpacing.sm,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            l10n.adminAudienceCountFailed,
            style: text.bodyMedium?.copyWith(color: colors.error),
          ),
          TextButton(onPressed: onRetry, child: Text(l10n.retry)),
        ],
      );
    }
    if (count == null) {
      return Row(
        spacing: AppSpacing.sm,
        children: [
          const SizedBox.square(
            dimension: AppSizes.iconMd,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          Expanded(
            child: Text(
              l10n.adminAudienceCounting,
              style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
            ),
          ),
        ],
      );
    }
    return Row(
      spacing: AppSpacing.sm,
      children: [
        Icon(
          count > 0 ? Icons.groups : Icons.person_off,
          size: AppSizes.iconMd,
          color: count > 0 ? colors.secondary : colors.error,
        ),
        Expanded(
          child: Text(
            count > 0 ? l10n.adminAudienceCount(count) : l10n.adminAudienceNone,
            style: text.titleSmall?.copyWith(
              color: count > 0 ? colors.onSurface : colors.error,
            ),
          ),
        ),
      ],
    );
  }
}

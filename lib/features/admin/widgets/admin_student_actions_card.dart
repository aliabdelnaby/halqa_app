import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import 'admin_suspend_button.dart';

/// «إجراءات المدير»: تعديل المرحلة والصف، وإيقاف الحساب بتنبيه ما يترتب
/// عليه أو إلغاء الإيقاف. [isBusy] يُظهر مؤشراً بدل الأزرار.
class AdminStudentActionsCard extends StatelessWidget {
  const AdminStudentActionsCard({
    super.key,
    required this.suspended,
    required this.isBusy,
    required this.onEditGrade,
    required this.onToggleSuspension,
  });

  final bool suspended;
  final bool isBusy;
  final VoidCallback onEditGrade;
  final VoidCallback onToggleSuspension;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Text(
            l10n.adminStudentActions,
            style: text.titleMedium?.copyWith(color: colors.onSurface),
          ),
          Material(
            color: colors.surfaceContainerLowest,
            shape: RoundedRectangleBorder(
              borderRadius: AppRadius.inputAll,
              side: BorderSide(color: colors.surfaceContainerHigh),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: isBusy ? null : onEditGrade,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Row(
                  spacing: AppSpacing.md,
                  children: [
                    Icon(
                      Icons.school_outlined,
                      size: AppSizes.iconMd,
                      color: colors.primary,
                    ),
                    Expanded(
                      child: Text(
                        l10n.adminEditGrade,
                        style: text.titleSmall?.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.chevron_right,
                      size: AppSizes.iconMd,
                      color: colors.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (isBusy)
            const Center(
              child: SizedBox.square(
                dimension: AppSizes.iconLg,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            )
          else
            AdminSuspendButton(
              suspended: suspended,
              onPressed: onToggleSuspension,
            ),
          if (!suspended)
            Text(
              l10n.adminSuspendHint,
              textAlign: TextAlign.center,
              style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
        ],
      ),
    );
  }
}

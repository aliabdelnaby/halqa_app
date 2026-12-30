import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_card.dart';
import '../model/admin_settings_model.dart';

/// اسم المدة وأيقونتها في الإعدادات ولوحة التعديل.
extension AdminRetentionText on AdminRetention {
  String label(AppLocalizations l10n) => switch (this) {
    AdminRetention.chat => l10n.adminRetentionChat,
    AdminRetention.attachments => l10n.adminRetentionAttachments,
    AdminRetention.closedReports => l10n.adminRetentionReports,
  };

  IconData get icon => switch (this) {
    AdminRetention.chat => Icons.chat_outlined,
    AdminRetention.attachments => Icons.attach_file,
    AdminRetention.closedReports => Icons.flag_outlined,
  };
}

/// «مدد الاحتفاظ بالبيانات»: كل مدة بأيامها وقلم يفتح تعديلها.
class AdminRetentionCard extends StatelessWidget {
  const AdminRetentionCard({
    super.key,
    required this.retention,
    required this.enabled,
    required this.onEdit,
  });

  final Map<AdminRetention, int> retention;
  final bool enabled;
  final ValueChanged<AdminRetention> onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.adminRetentionTitle,
            style: text.titleMedium?.copyWith(color: colors.onSurface),
          ),
          for (final (i, r) in AdminRetention.values.indexed) ...[
            if (i > 0) Divider(height: 1, color: colors.surfaceContainerHigh),
            InkWell(
              onTap: enabled ? () => onEdit(r) : null,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                child: Row(
                  spacing: AppSpacing.md,
                  children: [
                    Icon(
                      r.icon,
                      size: AppSizes.iconMd,
                      color: colors.secondary,
                    ),
                    Expanded(
                      child: Text(
                        r.label(l10n),
                        style: text.bodyLarge?.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                    ),
                    if (retention[r] case final days?)
                      Text(
                        l10n.adminRetentionDays(days),
                        style: text.labelLarge?.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                    Icon(
                      Icons.edit_outlined,
                      size: AppSizes.iconMd,
                      color: colors.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

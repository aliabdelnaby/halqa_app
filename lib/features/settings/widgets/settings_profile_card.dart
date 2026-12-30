import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../auth/widgets/education_stage_text.dart';
import '../../profile/model/student_account_model.dart';
import '../../../shared/widgets/app_trailing_row.dart';

/// ملخص الطالب أعلى الإعدادات، وزر تعديل الملف.
class SettingsProfileCard extends StatelessWidget {
  const SettingsProfileCard({
    super.key,
    required this.account,
    required this.onEdit,
  });

  final StudentAccountModel account;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return AppCard(
      elevated: true,
      borderColor: colors.secondary,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        spacing: AppSpacing.md,
        children: [
          AppAvatar(name: account.displayName, size: AppSizes.avatarLg),
          Expanded(
            child: AppTrailingRow(
              leading: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.xs,
                children: [
                  Text(
                    account.displayName,
                    style: text.titleLarge?.copyWith(color: colors.onSurface),
                  ),
                  Text(
                    account.stage.gradeLine(l10n, account.grade),
                    style: text.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              trailing: Semantics(
                button: true,
                child: InkWell(
                  onTap: onEdit,
                  borderRadius: AppRadius.pillAll,
                  child: AppStatusChip(
                    label: l10n.settingsEdit,
                    tone: AppChipTone.teal,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

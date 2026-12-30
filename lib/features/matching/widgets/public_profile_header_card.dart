import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../auth/widgets/education_stage_text.dart';
import '../model/student_public_profile_model.dart';
import '../../../shared/widgets/app_trailing_row.dart';

/// رأس الملف: الصورة والاسم والصف ووسم التوافق، ثم النبذة (اختيارية).
class PublicProfileHeaderCard extends StatelessWidget {
  const PublicProfileHeaderCard({
    super.key,
    required this.profile,
    this.showBio = true,
  });

  final StudentPublicProfileModel profile;

  /// صفحة الطلب تعرض الزميل بلا نبذة.
  final bool showBio;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return AppCard(
      elevated: showBio,
      padding: const EdgeInsets.all(AppSpacing.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.xl,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.md,
            children: [
              AppAvatar(name: profile.displayName, size: AppSizes.avatarLg),
              Expanded(
                child: AppTrailingRow(
                  alignment: TableCellVerticalAlignment.top,
                  leading: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.xs,
                    children: [
                      Text(
                        profile.displayName,
                        style: text.headlineMedium?.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                      Text(
                        profile.stage.gradeLine(l10n, profile.grade),
                        style: text.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  trailing: AppStatusChip(
                    label: l10n.matchCompatible,
                    tone: AppChipTone.success,
                  ),
                ),
              ),
            ],
          ),
          if (showBio)
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: context.extraColors.purpleSoft,
                borderRadius: AppRadius.cardAll,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.xs,
                children: [
                  Text(
                    l10n.studentProfileAbout,
                    style: text.labelLarge?.copyWith(color: colors.primary),
                  ),
                  Text(
                    profile.bio,
                    style: text.bodyMedium?.copyWith(color: colors.onSurface),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

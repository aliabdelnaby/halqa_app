import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';

/// تنبيه أخضر بأن المرحلة والفارق العمري «مُطبَّق تلقائياً» ولا يُغيَّر.
class MatchFilterAutoNote extends StatelessWidget {
  const MatchFilterAutoNote({super.key, required this.gender});

  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: extra.successContainer,
        borderRadius: AppRadius.cardAll,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.md,
        children: [
          Icon(
            Icons.verified_user,
            size: AppSizes.iconMd,
            color: extra.onSuccessContainer,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.sm,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerLowest,
                    borderRadius: AppRadius.pillAll,
                  ),
                  child: Text(
                    l10n.matchFilterAuto,
                    style: text.labelLarge?.copyWith(color: colors.onSurface),
                  ),
                ),
                Text(
                  l10n.matchFilterAutoNote(gender.name),
                  style: text.bodyMedium?.copyWith(
                    color: extra.onSuccessContainer,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';

/// تنبيه أخضر: «متوافق عمريًا ودراسيًا» دون عرض أي بيانات شخصية.
class MatchCompatibilityCard extends StatelessWidget {
  const MatchCompatibilityCard({super.key, required this.gender});

  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final extra = context.extraColors;
    final text = Theme.of(context).textTheme;
    final color = extra.onSuccessContainer;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: extra.successContainer,
        borderRadius: AppRadius.cardAll,
        border: Border.all(color: extra.success.withValues(alpha: 0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.sm,
        children: [
          Icon(Icons.verified_user, size: AppSizes.iconMd, color: color),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                Text(
                  l10n.matchCompatibleChip,
                  style: text.titleSmall?.copyWith(color: color),
                ),
                Text(
                  l10n.matchDetailsCompatibleBody(gender.name),
                  style: text.bodyMedium?.copyWith(color: color),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

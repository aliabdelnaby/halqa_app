import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';

/// «من يبدأ أولًا؟»: المرسل يعلّم أولاً حسب قواعد المنتج.
class WhoStartsCard extends StatelessWidget {
  const WhoStartsCard({super.key, required this.gender});

  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: context.extraColors.purpleSoft,
        borderRadius: AppRadius.cardAll,
        border: Border.all(color: colors.surfaceContainerHighest),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.lg,
        children: [
          Container(
            width: AppSizes.avatarMd,
            height: AppSizes.avatarMd,
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: AppRadius.buttonAll,
            ),
            child: Icon(
              Icons.looks_one_outlined,
              size: AppSizes.iconLg,
              color: colors.onPrimary,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                Text(
                  l10n.exchangeWhoStartsTitle,
                  style: text.titleLarge?.copyWith(color: colors.onSurface),
                ),
                Text(
                  l10n.exchangeWhoStartsBody(gender.name),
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

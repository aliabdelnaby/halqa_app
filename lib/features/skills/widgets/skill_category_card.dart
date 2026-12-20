import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_feature_icon_box.dart';
import '../model/skill_category_model.dart';
import 'skill_icon_data.dart';

/// بطاقة مجال مهارات: أيقونة، وعنوان، ووصف، وفي الأسفل العدد و«استكشف».
class SkillCategoryCard extends StatelessWidget {
  const SkillCategoryCard({
    super.key,
    required this.category,
    required this.tealIcon,
    required this.onExplore,
  });

  final SkillCategoryModel category;
  final bool tealIcon;
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return AppCard(
      // Material شفافة حتى يظهر أثر الضغط فوق خلفية البطاقة.
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onExplore,
          borderRadius: AppRadius.cardAll,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.sm,
              children: [
                AppFeatureIconBox(
                  icon: skillIconData(category.iconKey),
                  teal: tealIcon,
                ),
                Text(
                  category.title,
                  style: text.titleMedium?.copyWith(color: colors.onSurface),
                ),
                Text(
                  category.description,
                  style: text.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                // يدفع العدد للأسفل حتى تتحاذى ذيول البطاقات المتجاورة.
                const Spacer(),
                Divider(
                  height: AppSpacing.sm,
                  color: colors.surfaceContainerHigh,
                ),
                Row(
                  spacing: AppSpacing.sm,
                  children: [
                    Expanded(
                      child: Text(
                        l10n.exploreSkillsCount(category.skillsCount),
                        style: text.labelLarge?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                    Flexible(
                      child: Text(
                        l10n.exploreAction,
                        style: text.labelLarge?.copyWith(
                          color: colors.secondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

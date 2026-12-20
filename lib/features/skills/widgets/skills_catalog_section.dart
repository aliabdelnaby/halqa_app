import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_no_results.dart';
import '../../../shared/widgets/app_section_header.dart';
import '../model/skill_category_model.dart';
import '../model/trending_skill_model.dart';
import 'skill_categories_grid.dart';
import 'trending_skill_tile.dart';

/// تبويب المهارات: شبكة المجالات، ثم المهارات الرائجة.
class SkillsCatalogSection extends StatelessWidget {
  const SkillsCatalogSection({
    super.key,
    required this.categories,
    required this.trending,
    required this.onExplore,
  });

  final List<SkillCategoryModel> categories;
  final List<TrendingSkillModel> trending;

  /// المجالات والمهارات وصفحاتها لم تُبنَ بعد، فكلها تذهب لنفس الإجراء.
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: [
        if (categories.isEmpty && trending.isEmpty) const AppNoResults(),
        if (categories.isNotEmpty) ...[
          Row(
            spacing: AppSpacing.sm,
            children: [
              Expanded(
                child: Text(
                  l10n.exploreSkillsSectionTitle,
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(color: colors.onSurface),
                ),
              ),
              Flexible(
                child: Text(
                  l10n.exploreCategoriesCount(categories.length),
                  style: Theme.of(context).textTheme.labelLarge
                      ?.copyWith(color: colors.secondary),
                ),
              ),
            ],
          ),
          SkillCategoriesGrid(categories: categories, onExplore: onExplore),
        ],
        if (trending.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xs),
          AppSectionHeader(
            title: l10n.exploreTrendingTitle,
            actionLabel: l10n.viewMore,
            onAction: onExplore,
          ),
          for (var i = 0; i < trending.length; i++)
            TrendingSkillTile(
              skill: trending[i],
              tealIcon: i.isOdd,
              onExplore: onExplore,
            ),
        ],
      ],
    );
  }
}

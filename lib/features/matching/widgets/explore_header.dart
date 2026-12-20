import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_constrained_content.dart';
import '../../../shared/widgets/app_gradient_logo_mark.dart';
import '../../../shared/widgets/app_segmented_tabs.dart';
import '../viewmodel/explore_state.dart';
import 'explore_filter_button.dart';
import 'explore_search_field.dart';

/// رأس الاكتشاف الأبيض: العنوان حسب التبويب، والبحث والتصفية، والتبويبان.
class ExploreHeader extends StatelessWidget {
  const ExploreHeader({
    super.key,
    required this.tab,
    required this.onTabChanged,
    required this.onSearch,
    required this.onFilter,
  });

  final ExploreTab tab;
  final ValueChanged<ExploreTab> onTabChanged;
  final ValueChanged<String> onSearch;
  final VoidCallback onFilter;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final students = tab == ExploreTab.students;
    final margin = context.pageMargin;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        border: Border(bottom: BorderSide(color: colors.surfaceContainerHigh)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(margin, AppSpacing.lg, margin, 0),
          child: AppConstrainedContent(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.lg,
              children: [
                Row(
                  spacing: AppSpacing.md,
                  children: [
                    const AppGradientLogoMark(),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: AppSpacing.xs,
                        children: [
                          Text(
                            students
                                ? l10n.exploreStudentsTitle
                                : l10n.exploreSkillsTitle,
                            style: text.headlineMedium?.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                          Text(
                            students
                                ? l10n.exploreStudentsSubtitle
                                : l10n.exploreSkillsSubtitle,
                            style: text.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Row(
                  spacing: AppSpacing.sm,
                  children: [
                    Expanded(
                      flex: 2,
                      child: ExploreSearchField(
                        hint: students
                            ? l10n.exploreStudentsSearchHint
                            : l10n.exploreSkillsSearchHint,
                        onChanged: onSearch,
                      ),
                    ),
                    Flexible(
                      child: ExploreFilterButton(
                        showLabel: students,
                        onPressed: onFilter,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                  child: AppSegmentedTabs(
                    labels: [l10n.exploreTabSkills, l10n.exploreTabStudents],
                    selectedIndex: tab.index,
                    onChanged: (i) => onTabChanged(ExploreTab.values[i]),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

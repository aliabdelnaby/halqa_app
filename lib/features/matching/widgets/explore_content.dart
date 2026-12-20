import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_constrained_content.dart';
import '../../skills/widgets/skills_catalog_section.dart';
import '../viewmodel/explore_state.dart';
import 'explore_students_section.dart';

/// جسم الاكتشاف بعد التحميل حسب التبويب المختار (sliver واحد).
class ExploreContent extends StatelessWidget {
  const ExploreContent({
    super.key,
    required this.state,
    required this.onSelectStudent,
    required this.onViewProfile,
    required this.onRequestExchange,
    required this.onComingSoon,
  });

  final ExploreState state;
  final ValueChanged<String> onSelectStudent;
  final ValueChanged<String> onViewProfile;
  final ValueChanged<String> onRequestExchange;
  final VoidCallback onComingSoon;

  @override
  Widget build(BuildContext context) {
    final margin = context.pageMargin;
    return SliverPadding(
      padding: EdgeInsetsDirectional.fromSTEB(
        margin,
        AppSpacing.xxl,
        margin,
        // مكان لدائرة شريط التنقل المرفوعة.
        AppSizes.navCenterLift + AppSpacing.xl,
      ),
      sliver: SliverToBoxAdapter(
        child: AppConstrainedContent(
          child: switch (state.tab) {
            ExploreTab.students => ExploreStudentsSection(
              students: state.visibleStudents,
              selectedId: state.selectedStudentId,
              onSelect: onSelectStudent,
              onViewProfile: onViewProfile,
              onRequestExchange: onRequestExchange,
            ),
            ExploreTab.skills => SkillsCatalogSection(
              categories: state.visibleCategories,
              trending: state.visibleTrending,
              onExplore: onComingSoon,
            ),
          },
        ),
      ),
    );
  }
}

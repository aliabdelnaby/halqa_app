import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_breakpoints.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';
import 'app_constrained_content.dart';

/// جسم صفحة قابل للتمرير بعرض أقصى وهامش الصفحة، وأبناؤه في عمود بمسافة ثابتة.
/// المسافة السفلية تترك مكاناً لدائرة شريط التنقل المرفوعة.
class AppScrollPage extends StatelessWidget {
  const AppScrollPage({
    super.key,
    required this.children,
    this.spacing = AppSpacing.lg,
  });

  final List<Widget> children;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    final margin = context.pageMargin;
    return SingleChildScrollView(
      // قابل للسحب دائماً حتى لو قصر المحتوى، ليعمل السحب للتحديث.
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsetsDirectional.fromSTEB(
        margin,
        AppSpacing.xl,
        margin,
        AppSizes.navCenterLift + AppSpacing.xl,
      ),
      child: AppConstrainedContent(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: spacing,
          children: children,
        ),
      ),
    );
  }
}

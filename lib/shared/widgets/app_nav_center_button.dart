import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_extra_colors.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_sizes.dart';

/// دائرة «التطابقات» المرفوعة في وسط شريط التنقل، بتدرّج الهوية وحلقة
/// بلون الشريط نفسه فتبدو جزءاً منه.
class AppNavCenterButton extends StatelessWidget {
  const AppNavCenterButton({
    super.key,
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    const ring = AppSizes.navCenterRing;
    return ExcludeSemantics(
      // الاسم والحالة يقرؤهما قارئ الشاشة من عنصر الاسم تحت الدائرة.
      child: Container(
        width: AppSizes.navCenterButton + ring * 2,
        height: AppSizes.navCenterButton + ring * 2,
        padding: const EdgeInsets.all(ring),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: colors.surfaceContainerLowest,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: context.extraColors.brandGradient,
            boxShadow: AppShadows.md(colors.shadow),
          ),
          child: Material(
            type: MaterialType.transparency,
            shape: const CircleBorder(),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: Icon(
                icon,
                size: AppSizes.iconLg,
                color: context.extraColors.turquoiseBright,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

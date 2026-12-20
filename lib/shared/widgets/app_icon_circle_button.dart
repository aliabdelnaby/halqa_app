import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_extra_colors.dart';
import '../../core/theme/app_sizes.dart';

/// زر أيقونة دائري بنفسجي فاتح في رؤوس الصفحات، مع نقطة تنبيه اختيارية.
class AppIconCircleButton extends StatelessWidget {
  const AppIconCircleButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.iconColor,
    this.showBadge = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  /// الافتراضي لون النص العادي.
  final Color? iconColor;
  final bool showBadge;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: context.extraColors.purpleSoft,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          // Center ضروري: Badge يضع أيقونته في الركن إن أخذ مساحة الدائرة كلها.
          child: SizedBox.square(
            dimension: AppSizes.iconButton,
            child: Center(
              child: Badge(
                isLabelVisible: showBadge,
                smallSize: AppSizes.badgeDot,
                backgroundColor: colors.error,
                child: Icon(
                  icon,
                  size: AppSizes.iconMd,
                  color: iconColor ?? colors.onSurface,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_radius.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';

/// زر صغير على شكل كبسولة بيضاء بحدود فاتحة (مثل «تخطي» واختيار اللغة).
class AppPillButton extends StatelessWidget {
  const AppPillButton({
    super.key,
    this.label,
    required this.onPressed,
    this.leadingIcon,
    this.tooltip,
  }) : assert(label != null || leadingIcon != null);

  /// بلا نص يكون زر أيقونة فقط، فيلزم [leadingIcon] و[tooltip].
  final String? label;
  final VoidCallback onPressed;
  final IconData? leadingIcon;

  /// وصف أوضح من النص القصير، يظهر عند الضغط المطوّل ولقارئ الشاشة.
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final pill = Material(
      color: colors.surfaceContainerLowest,
      shape: StadiumBorder(
        side: BorderSide(color: colors.surfaceContainerHigh),
      ),
      child: InkWell(
        onTap: onPressed,
        borderRadius: AppRadius.pillAll,
        child: Padding(
          padding: EdgeInsets.symmetric(
            // زر الأيقونة وحدها أضيق حتى يتسع الرأس في الهاتف الصغير.
            horizontal: label == null ? AppSpacing.sm : AppSpacing.md,
            vertical: AppSpacing.xs,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: label == null ? 0 : AppSpacing.xs,
            children: [
              if (leadingIcon != null)
                Icon(
                  leadingIcon,
                  size: AppSizes.iconSm,
                  color: colors.secondary,
                ),
              // بلا نص يبقى سطر فارغ بارتفاع النص، فيتساوى الزر مع جيرانه
              // ويكبر مع الخط.
              Text(
                label ?? '',
                maxLines: 1,
                style: Theme.of(context).textTheme.labelLarge
                    ?.copyWith(color: colors.onSurface),
              ),
            ],
          ),
        ),
      ),
    );
    return tooltip == null ? pill : Tooltip(message: tooltip, child: pill);
  }
}

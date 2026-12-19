import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';

/// كل ألوان الثيم مع أسمائها في الكود، للمقارنة بـ Figma.
class DesignColorSwatches extends StatelessWidget {
  const DesignColorSwatches({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    final x = context.extraColors;
    // الأسماء هنا أسماء متغيرات للمطوّر، لا نصوص للمستخدم.
    final colors = <String, Color>{
      'primary': c.primary, 'secondary': c.secondary, 'tertiary': c.tertiary,
      'error': c.error, 'surface': c.surface, 'onSurface': c.onSurface,
      'onSurfaceVariant': c.onSurfaceVariant, 'outline': c.outline,
      'outlineVariant': c.outlineVariant, 'surfaceContainerLow': c.surfaceContainerLow,
      'surfaceContainer': c.surfaceContainer, 'surfaceContainerHigh': c.surfaceContainerHigh,
      'secondaryContainer': c.secondaryContainer, 'errorContainer': c.errorContainer,
      'success': x.success, 'successContainer': x.successContainer,
      'warning': x.warning, 'warningContainer': x.warningContainer,
      'turquoiseBright': x.turquoiseBright, 'turquoiseSoft': x.turquoiseSoft,
      'purpleSoft': x.purpleSoft,
    };
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        for (final e in colors.entries)
          SizedBox(
            width: 100,
            child: Column(
              children: [
                Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: e.value,
                    borderRadius: AppRadius.inputAll,
                    border: Border.all(color: c.outlineVariant),
                  ),
                ),
                Text(e.key, style: Theme.of(context).textTheme.labelMedium),
              ],
            ),
          ),
        Container(
          height: 48,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: x.brandGradient,
            borderRadius: AppRadius.inputAll,
          ),
        ),
      ],
    );
  }
}

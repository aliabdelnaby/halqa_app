import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';

/// خيار تشغيل/إيقاف: عنوان ووصف، ودائرة علامة في النهاية.
/// بلا [onChanged] يكون الخيار ثابتاً لا يتغير (مثل قاعدة إظهار التقييمات).
class SettingsCheckRow extends StatelessWidget {
  const SettingsCheckRow({
    super.key,
    required this.title,
    required this.subtitle,
    required this.value,
    this.onChanged,
    this.activeColor,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;

  /// الافتراضي الثانوي (التركوازي).
  final Color? activeColor;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final change = onChanged;
    return MergeSemantics(
      child: Semantics(
        toggled: value,
        enabled: change != null,
        child: InkWell(
          onTap: change == null ? null : () => change(!value),
          borderRadius: AppRadius.buttonAll,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
            child: Row(
              spacing: AppSpacing.md,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.xs,
                    children: [
                      Text(
                        title,
                        style: text.titleMedium?.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: text.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  value ? Icons.check_circle : Icons.radio_button_unchecked,
                  size: AppSizes.iconLg,
                  color: value
                      ? activeColor ?? colors.secondary
                      : colors.outline,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

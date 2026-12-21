import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_spacing.dart';

/// عنوان قسم في الصفحة، ووصف اختياري تحته، ورابط اختياري في النهاية
/// (مثل «عرض الكل»).
class AppSectionHeader extends StatelessWidget {
  const AppSectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.xs,
      children: [
        Row(
          spacing: AppSpacing.sm,
          children: [
            Expanded(
              child: Text(
                title,
                style: text.titleLarge?.copyWith(color: colors.onSurface),
              ),
            ),
            // Flexible حتى يلتف الرابط بدل التجاوز مع الخط المكبّر.
            if (actionLabel case final label?)
              Flexible(
                child: TextButton(
                  onPressed: onAction,
                  style: TextButton.styleFrom(
                    foregroundColor: colors.secondary,
                    textStyle: text.labelLarge,
                  ),
                  child: Text(label, textAlign: TextAlign.end),
                ),
              ),
          ],
        ),
        if (subtitle case final hint?)
          Text(
            hint,
            style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
      ],
    );
  }
}

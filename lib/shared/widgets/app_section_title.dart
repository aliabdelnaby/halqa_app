import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_spacing.dart';

/// عنوان قسم داخل بطاقة النموذج، بلون اختياري ووسم اختياري في نهايته.
class AppSectionTitle extends StatelessWidget {
  const AppSectionTitle({
    super.key,
    required this.text,
    this.color,
    this.trailing,
  });

  final String text;

  /// الافتراضي لون النص العادي.
  final Color? color;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      spacing: AppSpacing.sm,
      children: [
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(color: color ?? colors.onSurface),
          ),
        ),
        // الوسم يلتفّ لسطر جديد بدل التجاوز في الشاشات الضيقة.
        if (trailing case final tag?) Flexible(child: tag),
      ],
    );
  }
}

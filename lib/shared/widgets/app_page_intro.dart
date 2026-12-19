import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_spacing.dart';

/// عنوان كبير ووصف تحته في منتصف الصفحة (الدخول وإنشاء الحساب).
class AppPageIntro extends StatelessWidget {
  const AppPageIntro({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Column(
      spacing: AppSpacing.xs,
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: text.displayMedium?.copyWith(color: colors.onSurface),
        ),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
      ],
    );
  }
}

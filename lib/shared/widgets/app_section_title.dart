import 'package:material_ui/material_ui.dart';

import 'app_trailing_row.dart';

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
    // الوسم يلتصق بنهاية السطر ويلتفّ بدل التجاوز في الشاشات الضيقة.
    return AppTrailingRow(
      leading: Text(
        text,
        style: Theme.of(context).textTheme.titleLarge
            ?.copyWith(color: color ?? colors.onSurface),
      ),
      trailing: trailing,
    );
  }
}

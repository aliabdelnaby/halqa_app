import 'package:material_ui/material_ui.dart';

/// الزر الثانوي: بعرض كامل، بخلفية بيضاء وحدود فاتحة ونص داكن.
/// المقاس والزاوية يأتيان من ثيم OutlinedButton.
class AppSecondaryButton extends StatelessWidget {
  const AppSecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: colors.surfaceContainerLowest,
          foregroundColor: colors.onSurface,
          // نفس حدود البطاقات في التصميم.
          side: BorderSide(color: colors.surfaceContainerHigh),
        ),
        child: Text(label),
      ),
    );
  }
}

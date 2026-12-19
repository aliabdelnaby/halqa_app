import 'package:material_ui/material_ui.dart';

/// وسم صغير بجانب عنوان الحقل: «سري • لا يظهر علنًا» بالثانوي،
/// أو «اختياري» باهتاً.
class AppFieldTag extends StatelessWidget {
  const AppFieldTag({super.key, required this.text, this.isPrivacy = false});

  final String text;

  /// وسم الخصوصية بلون الثانوي، وإلا باهت.
  final bool isPrivacy;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Text(
      text,
      style: Theme.of(context).textTheme.labelMedium?.copyWith(
        color: isPrivacy ? colors.secondary : colors.onSurfaceVariant,
      ),
    );
  }
}

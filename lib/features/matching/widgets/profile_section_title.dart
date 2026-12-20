import 'package:material_ui/material_ui.dart';

/// عنوان قسم كبير في صفحة الملف (المهارات، النشاط).
class ProfileSectionTitle extends StatelessWidget {
  const ProfileSectionTitle({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      child: Text(
        text,
        style: Theme.of(context).textTheme.headlineMedium
            ?.copyWith(color: Theme.of(context).colorScheme.onSurface),
      ),
    );
  }
}

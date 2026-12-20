import 'package:material_ui/material_ui.dart';

/// مؤشر تحميل في منتصف المساحة المتاحة.
class AppLoadingView extends StatelessWidget {
  const AppLoadingView({super.key});

  @override
  Widget build(BuildContext context) =>
      const Center(child: CircularProgressIndicator());
}

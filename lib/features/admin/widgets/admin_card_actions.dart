import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';

/// صف أزرار أسفل بطاقة في واجهة المدير، بعرض متساوٍ، أو مؤشر تحميل أثناء
/// تنفيذ إجراء عليها.
class AdminCardActions extends StatelessWidget {
  const AdminCardActions({
    super.key,
    required this.children,
    this.isBusy = false,
  });

  final List<Widget> children;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    if (isBusy) {
      return const Center(
        child: SizedBox.square(
          dimension: AppSizes.iconLg,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [for (final child in children) Expanded(child: child)],
      ),
    );
  }
}

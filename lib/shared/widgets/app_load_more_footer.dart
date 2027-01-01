import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/l10n_extension.dart';

/// آخر القائمة وبعدها صفحة أخرى: مؤشر تحميل صغير، أو «إعادة المحاولة» إن
/// فشلت الصفحة ([failed]).
class AppLoadMoreFooter extends StatelessWidget {
  const AppLoadMoreFooter({
    super.key,
    required this.failed,
    required this.onRetry,
  });

  final bool failed;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Center(
        child: failed
            ? TextButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh, size: AppSizes.iconMd),
                label: Text(context.l10n.retry),
              )
            : const SizedBox.square(
                dimension: AppSizes.iconLg,
                child: CircularProgressIndicator(),
              ),
      ),
    );
  }
}

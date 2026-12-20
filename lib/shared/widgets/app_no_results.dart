import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/l10n_extension.dart';

/// رسالة لطيفة لقائمة فارغة: افتراضياً «لا نتائج» للبحث، أو [message] مخصصة.
class AppNoResults extends StatelessWidget {
  const AppNoResults({super.key, this.message, this.icon = Icons.search_off});

  final String? message;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxl),
      child: Column(
        spacing: AppSpacing.sm,
        children: [
          Icon(icon, size: AppSizes.iconLg, color: colors.onSurfaceVariant),
          Text(
            message ?? context.l10n.exploreNoResults,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

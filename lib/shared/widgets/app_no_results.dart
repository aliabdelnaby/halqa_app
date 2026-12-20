import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/l10n_extension.dart';

/// رسالة لطيفة عندما لا يطابق البحث شيئاً.
class AppNoResults extends StatelessWidget {
  const AppNoResults({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxl),
      child: Column(
        spacing: AppSpacing.sm,
        children: [
          Icon(
            Icons.search_off,
            size: AppSizes.iconLg,
            color: colors.onSurfaceVariant,
          ),
          Text(
            context.l10n.exploreNoResults,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

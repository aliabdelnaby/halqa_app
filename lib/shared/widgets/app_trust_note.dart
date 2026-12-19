import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';

/// سطر تعريفي صغير بأيقونة درع، أسفل صفحات الدخول.
class AppTrustNote extends StatelessWidget {
  const AppTrustNote({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: AppSpacing.xs,
      children: [
        Icon(
          Icons.verified_user,
          size: AppSizes.iconSm,
          color: colors.secondary,
        ),
        Flexible(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelMedium
                ?.copyWith(color: colors.onSurfaceVariant),
          ),
        ),
      ],
    );
  }
}

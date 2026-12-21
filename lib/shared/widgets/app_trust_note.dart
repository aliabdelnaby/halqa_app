import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';

/// سطر تعريفي صغير أسفل صفحات الدخول، بأيقونة درع اختيارية. مع [center] =
/// false يبدأ من بداية السطر (مثل تنبيه الخصوصية تحت حقل).
class AppTrustNote extends StatelessWidget {
  const AppTrustNote({
    super.key,
    required this.text,
    this.showIcon = true,
    this.center = true,
  });

  final String text;
  final bool showIcon;
  final bool center;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: center
          ? MainAxisAlignment.center
          : MainAxisAlignment.start,
      spacing: AppSpacing.xs,
      children: [
        if (showIcon)
          Icon(
            Icons.verified_user,
            size: AppSizes.iconSm,
            color: colors.secondary,
          ),
        Flexible(
          child: Text(
            text,
            textAlign: center ? TextAlign.center : TextAlign.start,
            style: Theme.of(context).textTheme.labelMedium
                ?.copyWith(color: colors.onSurfaceVariant),
          ),
        ),
      ],
    );
  }
}

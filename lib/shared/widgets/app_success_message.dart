import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_extra_colors.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';
import 'app_primary_button.dart';

/// رسالة نجاح في منتصف الصفحة: دائرة خضراء فاتحة بأيقونة، وعنوان ووصف، وزر.
class AppSuccessMessage extends StatelessWidget {
  const AppSuccessMessage({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    required this.buttonLabel,
    required this.onPressed,
    this.buttonIcon,
  });

  // دائرة النجاح في التصميم.
  static const double _circle = 80;

  final IconData icon;
  final String title;
  final String body;
  final String buttonLabel;
  final VoidCallback onPressed;
  final IconData? buttonIcon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final text = Theme.of(context).textTheme;
    return Column(
      children: [
        Container(
          width: _circle,
          height: _circle,
          decoration: BoxDecoration(
            color: extra.successContainer,
            shape: BoxShape.circle,
            boxShadow: AppShadows.md(colors.shadow),
          ),
          child: Icon(
            icon,
            size: AppSizes.iconLg,
            color: extra.onSuccessContainer,
          ),
        ),
        const SizedBox(height: AppSpacing.xxl),
        Text(
          title,
          textAlign: TextAlign.center,
          style: text.displayMedium?.copyWith(color: colors.onSurface),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          body,
          textAlign: TextAlign.center,
          style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.xl),
        AppPrimaryButton(
          label: buttonLabel,
          trailingIcon: buttonIcon,
          onPressed: onPressed,
        ),
      ],
    );
  }
}

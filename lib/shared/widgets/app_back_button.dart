import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_extra_colors.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_sizes.dart';

/// زر الرجوع الدائري في رؤوس الصفحات.
/// السهم arrow_back ينعكس تلقائياً فيشير لليمين في العربية.
class AppBackButton extends StatelessWidget {
  const AppBackButton({
    super.key,
    required this.onPressed,
    this.tinted = false,
  });

  final VoidCallback onPressed;

  /// بنفسجي فاتح بلا حدود (في الشريط العلوي)، وإلا أبيض بحدود وظل.
  final bool tinted;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: tinted ? null : AppShadows.sm(colors.shadow),
      ),
      child: Material(
        color: tinted
            ? context.extraColors.purpleSoft
            : colors.surfaceContainerLowest,
        shape: tinted
            ? const CircleBorder()
            : CircleBorder(
                side: BorderSide(color: colors.surfaceContainerHigh),
              ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox.square(
            dimension: AppSizes.backButton,
            child: Icon(
              Icons.arrow_back,
              size: AppSizes.iconMd,
              color: colors.onSurface,
              semanticLabel: MaterialLocalizations.of(context)
                  .backButtonTooltip,
            ),
          ),
        ),
      ),
    );
  }
}

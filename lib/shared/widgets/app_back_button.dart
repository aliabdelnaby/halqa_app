import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_sizes.dart';

/// زر الرجوع الدائري الأبيض في رؤوس الصفحات.
/// السهم arrow_back ينعكس تلقائياً فيشير لليمين في العربية.
class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: AppShadows.sm(colors.shadow),
      ),
      child: Material(
        color: colors.surfaceContainerLowest,
        shape: CircleBorder(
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

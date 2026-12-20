import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/utils/l10n_extension.dart';

/// زر تسجيل الخروج بلون الخطأ الفاتح، مع مؤشر أثناء التنفيذ.
class SignOutButton extends StatelessWidget {
  const SignOutButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  final VoidCallback onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return FilledButton(
      onPressed: isLoading ? null : onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: colors.errorContainer,
        foregroundColor: colors.onErrorContainer,
        disabledBackgroundColor: colors.errorContainer,
      ),
      child: isLoading
          ? SizedBox.square(
              dimension: AppSizes.iconSm,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: colors.onErrorContainer,
              ),
            )
          : Text(context.l10n.signOut, textAlign: TextAlign.center),
    );
  }
}

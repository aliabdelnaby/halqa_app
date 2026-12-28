import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/utils/l10n_extension.dart';

/// رابط حذف الحساب أسفل زر الخروج، بلون الخطأ وأخف منه حتى لا يُضغط بالخطأ.
class DeleteAccountButton extends StatelessWidget {
  const DeleteAccountButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  final VoidCallback onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return TextButton.icon(
      onPressed: isLoading ? null : onPressed,
      style: TextButton.styleFrom(foregroundColor: colors.error),
      icon: isLoading
          ? SizedBox.square(
              dimension: AppSizes.iconSm,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: colors.error,
              ),
            )
          : const Icon(Icons.delete_forever_outlined),
      label: Text(context.l10n.deleteAccount, textAlign: TextAlign.center),
    );
  }
}

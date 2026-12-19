import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';

/// زر العين داخل حقل كلمة المرور: يُظهرها أو يخفيها.
class PasswordVisibilityButton extends StatelessWidget {
  const PasswordVisibilityButton({
    super.key,
    required this.isVisible,
    required this.onPressed,
  });

  final bool isVisible;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return IconButton(
      onPressed: onPressed,
      tooltip: isVisible ? l10n.hidePassword : l10n.showPassword,
      icon: Icon(
        isVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    );
  }
}

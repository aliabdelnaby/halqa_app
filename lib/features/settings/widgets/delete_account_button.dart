import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_danger_text_button.dart';

/// رابط حذف الحساب أسفل زر الخروج.
class DeleteAccountButton extends StatelessWidget {
  const DeleteAccountButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  final VoidCallback onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) => AppDangerTextButton(
    label: context.l10n.deleteAccount,
    icon: Icons.delete_forever_outlined,
    onPressed: onPressed,
    isLoading: isLoading,
  );
}

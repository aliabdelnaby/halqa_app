import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_success_message.dart';

/// محتوى صفحة نجاح الاستعادة: علامة صح، والعنوان والوصف، وزر العودة للدخول.
class RecoverySuccessContent extends StatelessWidget {
  const RecoverySuccessContent({super.key, required this.onBackToLogin});

  final VoidCallback onBackToLogin;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppSuccessMessage(
      icon: Icons.check_circle_outline,
      title: l10n.recoverySuccessTitle,
      body: l10n.recoverySuccessBody,
      buttonLabel: l10n.backToLogin,
      onPressed: onBackToLogin,
    );
  }
}

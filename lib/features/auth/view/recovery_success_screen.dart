import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_flow_scaffold.dart';
import '../widgets/recovery_success_content.dart';

/// نجاح الاستعادة: بلا زر رجوع، والمخرج الوحيد هو العودة لتسجيل الدخول.
class RecoverySuccessScreen extends StatelessWidget {
  const RecoverySuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    void toLogin() => context.go(AppRoutes.login);
    // زر الرجوع في الجهاز يذهب للدخول أيضاً بدل إغلاق التطبيق.
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) toLogin();
      },
      child: AppFlowScaffold(
        title: l10n.recoverySuccessScreenTitle,
        footerNote: l10n.recoverySuccessFooter,
        child: RecoverySuccessContent(onBackToLogin: toLogin),
      ),
    );
  }
}

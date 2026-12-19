import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_flow_scaffold.dart';
import '../../../shared/widgets/app_success_message.dart';

/// نجاح التحقق من وسيلة التواصل: بلا زر رجوع، والمتابعة للملف التعليمي.
class ContactVerifiedScreen extends StatelessWidget {
  const ContactVerifiedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppFlowScaffold(
      title: l10n.contactVerifiedScreenTitle,
      footerNote: l10n.contactVerifiedFooter,
      child: AppSuccessMessage(
        icon: Icons.verified,
        title: l10n.contactVerifiedTitle,
        body: l10n.contactVerifiedBody,
        buttonLabel: l10n.completeProfileButton,
        buttonIcon: Icons.arrow_forward,
        onPressed: () => context.push(AppRoutes.registerProfile),
      ),
    );
  }
}

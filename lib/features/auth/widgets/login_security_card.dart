import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_gradient_info_card.dart';

/// بطاقة تطمئن الطالب أن الدخول لا يحتاج جوالاً ولا بريداً.
class LoginSecurityCard extends StatelessWidget {
  const LoginSecurityCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppGradientInfoCard(
      icon: Icons.verified_user,
      title: l10n.loginSecureTitle,
      body: l10n.loginSecureBody,
    );
  }
}

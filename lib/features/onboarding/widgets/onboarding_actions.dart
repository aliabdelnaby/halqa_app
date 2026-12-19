import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../../shared/widgets/app_secondary_button.dart';

/// أزرار أسفل الترحيب: «التالي» أو «ابدأ الآن» في الأخيرة، ثم تسجيل الدخول.
class OnboardingActions extends StatelessWidget {
  const OnboardingActions({
    super.key,
    required this.isLastPage,
    required this.onNext,
    required this.onLogin,
  });

  final bool isLastPage;
  final VoidCallback onNext;
  final VoidCallback onLogin;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.sm,
      children: [
        AppPrimaryButton(
          label: isLastPage ? l10n.onboardingStart : l10n.onboardingNext,
          // arrow_forward ينعكس تلقائياً، فيشير لليسار في العربية كما في التصميم.
          trailingIcon: Icons.arrow_forward,
          onPressed: onNext,
        ),
        AppSecondaryButton(
          label: l10n.onboardingHaveAccount,
          onPressed: onLogin,
        ),
      ],
    );
  }
}

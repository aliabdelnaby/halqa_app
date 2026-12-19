import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_brand_header.dart';
import '../../../shared/widgets/app_constrained_content.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../widgets/registration_success_content.dart';

/// نجاح التسجيل: آخر صفحة، بلا رجوع لخطوات التسجيل.
class RegistrationSuccessScreen extends StatelessWidget {
  const RegistrationSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final margin = EdgeInsets.symmetric(horizontal: context.pageMargin);
    // رجوع الجهاز لا يعيد لخطوات التسجيل بعد اكتمالها.
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: SafeArea(
          child: AppConstrainedContent(
            child: Column(
              children: [
                Padding(
                  padding: margin.copyWith(top: AppSpacing.lg),
                  child: const AppBrandHeader(),
                ),
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: margin.copyWith(
                        top: AppSpacing.lg,
                        bottom: AppSpacing.lg,
                      ),
                      child: const RegistrationSuccessContent(),
                    ),
                  ),
                ),
                Padding(
                  padding: margin.copyWith(bottom: AppSpacing.lg),
                  child: AppPrimaryButton(
                    label: l10n.startJourney,
                    trailingIcon: Icons.arrow_forward,
                    // TODO(home): الانتقال للرئيسية بعد بنائها.
                    onPressed: () => showAppSnackBar(context, l10n.comingSoon),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

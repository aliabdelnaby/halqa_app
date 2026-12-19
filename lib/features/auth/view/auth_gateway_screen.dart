import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_brand_header.dart';
import '../../../shared/widgets/app_constrained_content.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../../shared/widgets/app_secondary_button.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../widgets/auth_gateway_footer.dart';
import '../widgets/auth_gateway_hero_card.dart';
import '../widgets/auth_gateway_option_card.dart';

/// بوابة الدخول: أول صفحة بعد الترحيب، والاختيار بين الدخول وإنشاء حساب.
/// بلا زر رجوع لأن الترحيب لا يُعاد إليه.
class AuthGatewayScreen extends StatelessWidget {
  const AuthGatewayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final margin = EdgeInsets.symmetric(horizontal: context.pageMargin);
    return Scaffold(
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
                    padding: margin.copyWith(top: AppSpacing.lg),
                    child: Column(
                      children: [
                        const AuthGatewayHeroCard(),
                        const SizedBox(height: AppSpacing.lg),
                        AuthGatewayOptionCard(
                          icon: Icons.login,
                          iconColor: colors.primary,
                          iconBackground: context.extraColors.purpleSoft,
                          title: l10n.authGatewayLoginTitle,
                          subtitle: l10n.authGatewayLoginSubtitle,
                          button: AppPrimaryButton(
                            label: l10n.loginButton,
                            trailingIcon: Icons.arrow_forward,
                            onPressed: () => context.push(AppRoutes.login),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        AuthGatewayOptionCard(
                          icon: Icons.person_add,
                          iconColor: colors.secondary,
                          iconBackground: context.extraColors.turquoiseSoft,
                          borderColor: colors.secondary,
                          title: l10n.authGatewayRegisterTitle,
                          subtitle: l10n.authGatewayRegisterSubtitle,
                          button: AppSecondaryButton(
                            label: l10n.registerButton,
                            tone: AppSecondaryTone.teal,
                            trailingIcon: Icons.arrow_forward,
                            // TODO(auth): شاشة إنشاء الحساب لم تُبنَ بعد.
                            onPressed: () =>
                                showAppSnackBar(context, l10n.comingSoon),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: margin.copyWith(bottom: AppSpacing.sm),
                // TODO(legal): صفحات الشروط والأمان لم تُبنَ بعد.
                child: AuthGatewayFooter(
                  onTermsPressed: () =>
                      showAppSnackBar(context, l10n.comingSoon),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_back_header.dart';
import '../../../shared/widgets/app_constrained_content.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../../shared/widgets/app_trust_note.dart';
import '../data/auth_repository.dart';
import '../viewmodel/login_cubit.dart';
import '../viewmodel/login_state.dart';
import '../widgets/login_form.dart';
import '../widgets/login_intro.dart';
import '../widgets/login_security_card.dart';

/// شاشة تسجيل الدخول باسم المستخدم وكلمة المرور.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  /// نرجع للبوابة حتى لو فُتحت الشاشة من الترحيب مباشرة (بلا صفحة سابقة).
  void _back(BuildContext context) =>
      context.canPop() ? context.pop() : context.go(AppRoutes.authGateway);

  void _onStatus(BuildContext context, LoginState state) {
    final l10n = context.l10n;
    switch (state.status) {
      // TODO(home): الانتقال للرئيسية بعد بنائها.
      case LoginStatus.success:
        showAppSnackBar(context, l10n.loginSuccessPlaceholder);
      case LoginStatus.invalidCredentials:
        showAppSnackBar(context, l10n.loginInvalidCredentials);
      case LoginStatus.failure:
        showAppSnackBar(context, l10n.genericError);
      case LoginStatus.idle || LoginStatus.submitting:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final margin = EdgeInsets.symmetric(horizontal: context.pageMargin);
    // TODO(auth): شاشتا إنشاء الحساب واستعادة البيانات لم تُبنيا بعد.
    void comingSoon() => showAppSnackBar(context, l10n.comingSoon);
    return BlocProvider(
      create: (context) => LoginCubit(context.read<AuthRepository>()),
      child: BlocListener<LoginCubit, LoginState>(
        listenWhen: (a, b) => a.status != b.status,
        listener: _onStatus,
        child: Scaffold(
          body: SafeArea(
            child: AppConstrainedContent(
              child: Column(
                children: [
                  Padding(
                    padding: margin.copyWith(top: AppSpacing.lg),
                    child: AppBackHeader(onBack: () => _back(context)),
                  ),
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        padding: margin.copyWith(top: AppSpacing.lg),
                        child: Column(
                          spacing: AppSpacing.lg,
                          children: [
                            const LoginIntro(),
                            const LoginSecurityCard(),
                            LoginForm(
                              onForgotCredentials: comingSoon,
                              onRegister: comingSoon,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: margin.copyWith(
                      top: AppSpacing.sm,
                      bottom: AppSpacing.lg,
                    ),
                    child: AppTrustNote(text: l10n.loginFooter),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

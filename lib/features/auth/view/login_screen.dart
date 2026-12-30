import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_branded_page_scaffold.dart';
import '../../../shared/widgets/app_page_intro.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../data/auth_repository.dart';
import '../viewmodel/login_cubit.dart';
import '../viewmodel/login_state.dart';
import '../widgets/login_form.dart';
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
      case LoginStatus.success:
        context.go(AppRoutes.home);
      case LoginStatus.needsProfile:
        context.go(AppRoutes.registerProfile);
      case LoginStatus.needsConsents:
        context.go(AppRoutes.registerConsents);
      case LoginStatus.admin:
        context.go(AppRoutes.adminHome);
      case LoginStatus.invalidCredentials:
        showAppSnackBar(context, l10n.loginInvalidCredentials);
      case LoginStatus.emailNotConfirmed:
        final target = state.unconfirmedTarget;
        if (target == null) {
          showAppSnackBar(context, l10n.loginEmailNotConfirmed);
        } else {
          showAppSnackBar(context, l10n.loginEmailCodeSent);
          context.push(AppRoutes.registerCode, extra: target);
        }
      case LoginStatus.suspended:
        showAppSnackBar(context, l10n.loginAccountSuspended);
      case LoginStatus.failure:
        showAppSnackBar(context, l10n.genericError);
      case LoginStatus.idle || LoginStatus.submitting:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocProvider(
      create: (context) => LoginCubit(context.read<AuthRepository>()),
      child: BlocListener<LoginCubit, LoginState>(
        listenWhen: (a, b) => a.status != b.status,
        listener: _onStatus,
        child: AppBrandedPageScaffold(
          onBack: () => _back(context),
          footerNote: l10n.loginFooter,
          children: [
            AppPageIntro(title: l10n.loginTitle, subtitle: l10n.loginSubtitle),
            const LoginSecurityCard(),
            LoginForm(
              onForgotCredentials: () => context.push(AppRoutes.recoverAccount),
              onRegister: () => context.push(AppRoutes.register),
            ),
          ],
        ),
      ),
    );
  }
}

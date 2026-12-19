import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_branded_page_scaffold.dart';
import '../../../shared/widgets/app_page_intro.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../data/auth_repository.dart';
import '../viewmodel/auth_request_status.dart';
import '../viewmodel/register_cubit.dart';
import '../viewmodel/register_state.dart';
import '../widgets/register_form.dart';

/// إنشاء حساب جديد: أول خطوة في التسجيل، وتنتهي بإرسال رمز التحقق.
class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  void _onStatus(BuildContext context, RegisterState state) {
    final l10n = context.l10n;
    switch (state.status) {
      case AuthRequestStatus.success:
        context.push(AppRoutes.registerCode, extra: state.target);
      case AuthRequestStatus.invalid:
        showAppSnackBar(context, l10n.usernameTaken);
      case AuthRequestStatus.failure:
        showAppSnackBar(context, l10n.genericError);
      case AuthRequestStatus.idle || AuthRequestStatus.submitting:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocProvider(
      create: (context) => RegisterCubit(context.read<AuthRepository>()),
      child: BlocListener<RegisterCubit, RegisterState>(
        listenWhen: (a, b) => a.status != b.status,
        listener: _onStatus,
        child: AppBrandedPageScaffold(
          onBack: () => context.canPop()
              ? context.pop()
              : context.go(AppRoutes.authGateway),
          footerNote: l10n.registerFooter,
          children: [
            AppPageIntro(
              title: l10n.registerTitle,
              subtitle: l10n.registerSubtitle,
            ),
            // الدخول يستبدل المسار كله، فالرجوع منه يعود للبوابة.
            RegisterForm(onLogin: () => context.go(AppRoutes.login)),
          ],
        ),
      ),
    );
  }
}

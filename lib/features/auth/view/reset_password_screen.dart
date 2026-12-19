import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_flow_scaffold.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../data/auth_repository.dart';
import '../viewmodel/auth_request_status.dart';
import '../viewmodel/reset_password_cubit.dart';
import '../viewmodel/reset_password_state.dart';
import '../widgets/reset_password_form.dart';

/// تعيين كلمة مرور جديدة بعد التحقق من رمز الاستعادة.
class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  void _onStatus(BuildContext context, ResetPasswordState state) {
    switch (state.status) {
      // go يمسح خطوات الاستعادة من المكدّس، فلا رجوع إليها بعد النجاح.
      case AuthRequestStatus.success:
        context.go(AppRoutes.recoverySuccess);
      case AuthRequestStatus.failure || AuthRequestStatus.invalid:
        showAppSnackBar(context, context.l10n.genericError);
      case AuthRequestStatus.idle || AuthRequestStatus.submitting:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocProvider(
      create: (context) => ResetPasswordCubit(context.read<AuthRepository>()),
      child: BlocListener<ResetPasswordCubit, ResetPasswordState>(
        listenWhen: (a, b) => a.status != b.status,
        listener: _onStatus,
        child: AppFlowScaffold(
          title: l10n.resetPasswordScreenTitle,
          footerNote: l10n.resetPasswordFooter,
          onBack: () => context.canPop()
              ? context.pop()
              : context.go(AppRoutes.recoverAccount),
          child: const ResetPasswordForm(),
        ),
      ),
    );
  }
}

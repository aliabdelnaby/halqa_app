import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_flow_scaffold.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../data/auth_repository.dart';
import '../viewmodel/auth_request_status.dart';
import '../viewmodel/change_email_cubit.dart';
import '../viewmodel/change_email_state.dart';
import '../viewmodel/otp_verification_cubit.dart';
import '../viewmodel/otp_verification_state.dart';
import '../widgets/change_email_code_form.dart';
import '../widgets/change_email_form.dart';

/// تغيير البريد من الإعدادات بشكل صفحة الاستعادة (لا تصميم مستقل لها):
/// البريد الجديد وكلمة المرور ثم رمزه. يرجع true بعد النجاح فيعيد الحساب
/// التحميل.
class ChangeEmailScreen extends StatelessWidget {
  const ChangeEmailScreen({super.key});

  void _onIssue(BuildContext context, ChangeEmailState state) {
    final l10n = context.l10n;
    showAppSnackBar(context, switch (state.issue) {
      ChangeEmailIssue.wrongPassword => l10n.changePasswordWrongCurrent,
      ChangeEmailIssue.emailTaken => l10n.changeEmailTaken,
      ChangeEmailIssue.sameEmail => l10n.changeEmailSame,
      ChangeEmailIssue.failure || null => l10n.genericError,
    });
  }

  void _onCode(BuildContext context, OtpVerificationState state) {
    final l10n = context.l10n;
    switch (state.status) {
      case AuthRequestStatus.success:
        showAppSnackBar(context, l10n.changeEmailSuccess, success: true);
        context.pop(true);
      case AuthRequestStatus.invalid:
        showAppSnackBar(context, l10n.recoveryInvalidCode);
      case AuthRequestStatus.failure:
        showAppSnackBar(context, l10n.genericError);
      case AuthRequestStatus.idle || AuthRequestStatus.submitting:
        break;
    }
  }

  Widget _codeStep(BuildContext context, String email) {
    final repository = context.read<AuthRepository>();
    return BlocProvider(
      // مفتاح البريد: رمز جديد لبريد معدَّل يبدأ بحالة نظيفة.
      key: ValueKey(email),
      create: (_) => OtpVerificationCubit(
        verifyCode: (code) => repository.confirmEmailChange(email, code),
        resendCode: () => repository.resendEmailChangeCode(email),
      ),
      child: MultiBlocListener(
        listeners: [
          BlocListener<OtpVerificationCubit, OtpVerificationState>(
            listenWhen: (a, b) => a.status != b.status,
            listener: _onCode,
          ),
          BlocListener<OtpVerificationCubit, OtpVerificationState>(
            listenWhen: (a, b) => a.resentCount != b.resentCount,
            listener: (context, _) =>
                showAppSnackBar(context, context.l10n.recoveryCodeResent),
          ),
        ],
        child: ChangeEmailCodeForm(
          email: email,
          onEditEmail: context.read<ChangeEmailCubit>().editEmail,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChangeEmailCubit(context.read<AuthRepository>()),
      child: BlocConsumer<ChangeEmailCubit, ChangeEmailState>(
        listenWhen: (a, b) => a.issueCount != b.issueCount,
        listener: _onIssue,
        buildWhen: (a, b) => a.step != b.step,
        builder: (context, state) => AppFlowScaffold(
          title: context.l10n.changeEmailTitle,
          onBack: context.pop,
          child: switch (state.step) {
            ChangeEmailStep.form => ChangeEmailForm(
              initialEmail: state.newEmail,
            ),
            ChangeEmailStep.code => _codeStep(context, state.newEmail),
          },
        ),
      ),
    );
  }
}

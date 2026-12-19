import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_flow_scaffold.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../data/auth_repository.dart';
import '../model/contact_target_model.dart';
import '../viewmodel/auth_request_status.dart';
import '../viewmodel/otp_verification_cubit.dart';
import '../viewmodel/otp_verification_state.dart';
import '../widgets/recovery_otp_form.dart';

/// التحقق من رمز الاستعادة المرسل إلى الوسيلة الموثقة.
class RecoveryOtpScreen extends StatelessWidget {
  const RecoveryOtpScreen({super.key, required this.target});

  final ContactTargetModel target;

  void _onStatus(BuildContext context, OtpVerificationState state) {
    final l10n = context.l10n;
    switch (state.status) {
      // نستبدل صفحة الرمز حتى لا يُعاد إليها بالرجوع بعد استخدامه.
      case AuthRequestStatus.success:
        context.pushReplacement(AppRoutes.resetPassword);
      case AuthRequestStatus.invalid:
        showAppSnackBar(context, l10n.recoveryInvalidCode);
      case AuthRequestStatus.failure:
        showAppSnackBar(context, l10n.genericError);
      case AuthRequestStatus.idle || AuthRequestStatus.submitting:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // تغيير الوسيلة والرجوع كلاهما يعودان لصفحة اختيار الوسيلة.
    void back() =>
        context.canPop() ? context.pop() : context.go(AppRoutes.recoverAccount);
    return BlocProvider(
      create: (context) {
        final repository = context.read<AuthRepository>();
        return OtpVerificationCubit(
          verifyCode: (code) => repository.verifyRecoveryCode(target, code),
          resendCode: () => repository.sendRecoveryCode(target),
        );
      },
      child: MultiBlocListener(
        listeners: [
          BlocListener<OtpVerificationCubit, OtpVerificationState>(
            listenWhen: (a, b) => a.status != b.status,
            listener: _onStatus,
          ),
          BlocListener<OtpVerificationCubit, OtpVerificationState>(
            listenWhen: (a, b) => a.resentCount != b.resentCount,
            listener: (context, _) =>
                showAppSnackBar(context, l10n.recoveryCodeResent),
          ),
        ],
        child: AppFlowScaffold(
          title: l10n.recoveryOtpScreenTitle,
          footerNote: l10n.recoveryOtpFooter,
          onBack: back,
          child: RecoveryOtpForm(onChangeMethod: back),
        ),
      ),
    );
  }
}

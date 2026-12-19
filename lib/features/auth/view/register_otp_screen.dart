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
import '../widgets/register_otp_form.dart';

/// التحقق من رمز التسجيل المرسل لوسيلة التواصل.
class RegisterOtpScreen extends StatelessWidget {
  const RegisterOtpScreen({super.key, required this.target});

  final ContactTargetModel target;

  void _onStatus(BuildContext context, OtpVerificationState state) {
    final l10n = context.l10n;
    switch (state.status) {
      // نستبدل المسار كله: الحساب أُنشئ ووُثّق، فلا رجوع للنموذج أو الرمز.
      case AuthRequestStatus.success:
        context.go(AppRoutes.registerVerified);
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
    // تغيير الوسيلة والرجوع كلاهما يعودان لنموذج التسجيل.
    void back() =>
        context.canPop() ? context.pop() : context.go(AppRoutes.register);
    return BlocProvider(
      create: (context) {
        final repository = context.read<AuthRepository>();
        return OtpVerificationCubit(
          verifyCode: (code) => repository.verifyRegistrationCode(target, code),
          resendCode: () => repository.resendRegistrationCode(target),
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
          title: l10n.verifyAccountScreenTitle,
          footerNote: l10n.verifyAccountFooter,
          onBack: back,
          child: RegisterOtpForm(target: target, onChangeContact: back),
        ),
      ),
    );
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_otp_field.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../viewmodel/auth_request_status.dart';
import '../viewmodel/otp_verification_cubit.dart';
import 'recovery_otp_links.dart';

/// الخطوة الثانية: رمز البريد الجديد، و«تعديل البريد» و«إعادة الإرسال».
class ChangeEmailCodeForm extends StatefulWidget {
  const ChangeEmailCodeForm({
    super.key,
    required this.email,
    required this.onEditEmail,
  });

  final String email;
  final VoidCallback onEditEmail;

  @override
  State<ChangeEmailCodeForm> createState() => _ChangeEmailCodeFormState();
}

class _ChangeEmailCodeFormState extends State<ChangeEmailCodeForm> {
  final _code = TextEditingController();

  @override
  void initState() {
    super.initState();
    _code.addListener(() => context.read<OtpVerificationCubit>().codeEdited());
  }

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  void _verify() {
    if (_code.text.length != OtpVerificationCubit.codeLength) return;
    FocusScope.of(context).unfocus();
    context.read<OtpVerificationCubit>().verify(_code.text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final state = context.watch<OtpVerificationCubit>().state;
    final isComplete = _code.text.length == OtpVerificationCubit.codeLength;
    return AppCard(
      elevated: true,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.changeEmailCodeTitle,
            textAlign: TextAlign.center,
            style: text.headlineSmall?.copyWith(color: colors.onSurface),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.changeEmailCodeSubtitle(widget.email),
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppOtpField(
            controller: _code,
            length: OtpVerificationCubit.codeLength,
            hasError: state.status == AuthRequestStatus.invalid,
            onCompleted: (_) => _verify(),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppPrimaryButton(
            label: l10n.changeEmailVerify,
            isLoading: state.isSubmitting,
            onPressed: isComplete ? _verify : null,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
            child: Divider(height: 1),
          ),
          RecoveryOtpLinks(
            changeLabel: l10n.changeEmailEdit,
            onChangeMethod: widget.onEditEmail,
            onResend: state.isResending
                ? null
                : context.read<OtpVerificationCubit>().resend,
          ),
        ],
      ),
    );
  }
}

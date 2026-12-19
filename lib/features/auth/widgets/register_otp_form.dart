import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_otp_field.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../model/contact_target_model.dart';
import '../viewmodel/auth_request_status.dart';
import '../viewmodel/otp_verification_cubit.dart';
import 'register_otp_links.dart';

/// بطاقة رمز التسجيل: أيقونة، وعنوان، والوجهة مخفية جزئياً، والخانات، والزر.
class RegisterOtpForm extends StatefulWidget {
  const RegisterOtpForm({
    super.key,
    required this.target,
    required this.onChangeContact,
  });

  final ContactTargetModel target;
  final VoidCallback onChangeContact;

  @override
  State<RegisterOtpForm> createState() => _RegisterOtpFormState();
}

class _RegisterOtpFormState extends State<RegisterOtpForm> {
  // دائرة الأيقونة في التصميم.
  static const double _iconCircle = 56;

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
    final extra = context.extraColors;
    final text = Theme.of(context).textTheme;
    final cubit = context.read<OtpVerificationCubit>();
    final state = context.watch<OtpVerificationCubit>().state;
    final isComplete = _code.text.length == OtpVerificationCubit.codeLength;
    return AppCard(
      elevated: true,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: _iconCircle,
              height: _iconCircle,
              decoration: BoxDecoration(
                color: extra.turquoiseSoft,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.pin,
                size: AppSizes.iconLg,
                color: colors.secondary,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            l10n.verifyAccountTitle,
            textAlign: TextAlign.center,
            style: text.headlineLarge?.copyWith(color: colors.onSurface),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.verifyAccountSubtitle,
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.md),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: extra.purpleSoft,
                borderRadius: AppRadius.pillAll,
              ),
              child: Text(
                widget.target.masked,
                // الرقم والبريد يُقرآن من اليسار في اللغتين.
                textDirection: TextDirection.ltr,
                style: AppTextStyles.monoSmall.copyWith(
                  color: colors.onSurface,
                ),
              ),
            ),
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
            label: l10n.verifyAccountConfirm,
            isLoading: state.isSubmitting,
            // الزر معطّل حتى تكتمل الخانات.
            onPressed: isComplete ? _verify : null,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
            child: Divider(height: 1),
          ),
          RegisterOtpLinks(
            onResend: state.isResending ? null : cubit.resend,
            onChangeContact: widget.onChangeContact,
          ),
        ],
      ),
    );
  }
}

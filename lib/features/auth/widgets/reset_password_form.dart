import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_labeled_text_field.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../model/password_policy.dart';
import '../viewmodel/reset_password_cubit.dart';
import 'password_visibility_button.dart';

/// بطاقة تعيين كلمة المرور الجديدة وتأكيدها، مع شرطها وزر الحفظ.
class ResetPasswordForm extends StatefulWidget {
  const ResetPasswordForm({super.key});

  @override
  State<ResetPasswordForm> createState() => _ResetPasswordFormState();
}

class _ResetPasswordFormState extends State<ResetPasswordForm> {
  final _formKey = GlobalKey<FormState>();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    context.read<ResetPasswordCubit>().submit(_password.text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final cubit = context.read<ResetPasswordCubit>();
    final state = context.watch<ResetPasswordCubit>().state;
    return AppCard(
      elevated: true,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Form(
        key: _formKey,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.lg,
            children: [
              Text(
                l10n.resetPasswordTitle,
                style: text.titleLarge?.copyWith(color: colors.onSurface),
              ),
              AppLabeledTextField(
                label: l10n.newPasswordLabel,
                controller: _password,
                enabled: !state.isSubmitting,
                obscureText: !state.isPasswordVisible,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.newPassword],
                suffix: PasswordVisibilityButton(
                  isVisible: state.isPasswordVisible,
                  onPressed: cubit.togglePasswordVisibility,
                ),
                validator: (v) =>
                    PasswordPolicy.isValid(v ?? '') ? null : l10n.passwordRule,
              ),
              AppLabeledTextField(
                label: l10n.confirmPasswordLabel,
                controller: _confirm,
                enabled: !state.isSubmitting,
                obscureText: !state.isConfirmVisible,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.newPassword],
                onSubmitted: (_) => _submit(),
                suffix: PasswordVisibilityButton(
                  isVisible: state.isConfirmVisible,
                  onPressed: cubit.toggleConfirmVisibility,
                ),
                validator: (v) =>
                    v == _password.text ? null : l10n.passwordsDoNotMatch,
              ),
              Text(
                l10n.passwordRule,
                style: text.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              AppPrimaryButton(
                label: l10n.resetPasswordSave,
                isLoading: state.isSubmitting,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

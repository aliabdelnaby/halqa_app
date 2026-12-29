import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_labeled_text_field.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../model/password_policy.dart';
import '../viewmodel/change_password_cubit.dart';
import 'password_visibility_button.dart';

/// بطاقة تغيير كلمة المرور: الحالية، ثم الجديدة وتأكيدها بشرط الاستعادة نفسه.
class ChangePasswordForm extends StatefulWidget {
  const ChangePasswordForm({super.key});

  @override
  State<ChangePasswordForm> createState() => _ChangePasswordFormState();
}

class _ChangePasswordFormState extends State<ChangePasswordForm> {
  final _formKey = GlobalKey<FormState>();
  final _current = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _current.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    context.read<ChangePasswordCubit>().submit(
      currentPassword: _current.text,
      newPassword: _password.text,
    );
  }

  String? _validateNew(String? value) {
    final l10n = context.l10n;
    if (!PasswordPolicy.isValid(value ?? '')) return l10n.passwordRule;
    // الخادم يرفض كلمة مطابقة للحالية، فنمنعها هنا برسالة واضحة.
    return value == _current.text ? l10n.changePasswordSameAsCurrent : null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final cubit = context.read<ChangePasswordCubit>();
    final state = context.watch<ChangePasswordCubit>().state;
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
              AppLabeledTextField(
                label: l10n.currentPasswordLabel,
                controller: _current,
                enabled: !state.isSubmitting,
                obscureText: !state.isCurrentVisible,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.password],
                suffix: PasswordVisibilityButton(
                  isVisible: state.isCurrentVisible,
                  onPressed: cubit.toggleCurrentVisibility,
                ),
                validator: (v) =>
                    (v ?? '').isEmpty ? l10n.currentPasswordRequired : null,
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
                validator: _validateNew,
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

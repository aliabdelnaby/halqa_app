import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_labeled_text_field.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../viewmodel/login_cubit.dart';
import 'login_register_prompt.dart';

/// بطاقة نموذج الدخول: الحقلان، ورابط النسيان، وزر الدخول، ورابط إنشاء حساب.
class LoginForm extends StatefulWidget {
  const LoginForm({
    super.key,
    required this.onForgotCredentials,
    required this.onRegister,
  });

  final VoidCallback onForgotCredentials;
  final VoidCallback onRegister;

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _username = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    context.read<LoginCubit>().submit(
      username: _username.text,
      password: _password.text,
    );
  }

  String? _required(String? value, String message) =>
      (value == null || value.trim().isEmpty) ? message : null;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final state = context.watch<LoginCubit>().state;
    return AppCard(
      elevated: true,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Form(
        key: _formKey,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppLabeledTextField(
                label: l10n.usernameLabel,
                hint: l10n.usernameHint,
                icon: Icons.person_outline,
                controller: _username,
                enabled: !state.isSubmitting,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.username],
                validator: (v) => _required(v, l10n.usernameRequired),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppLabeledTextField(
                label: l10n.passwordLabel,
                hint: l10n.passwordHint,
                icon: Icons.lock_outline,
                controller: _password,
                enabled: !state.isSubmitting,
                obscureText: !state.isPasswordVisible,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.password],
                onSubmitted: (_) => _submit(),
                validator: (v) => _required(v, l10n.passwordRequired),
                suffix: IconButton(
                  onPressed: context
                      .read<LoginCubit>()
                      .togglePasswordVisibility,
                  tooltip: state.isPasswordVisible
                      ? l10n.hidePassword
                      : l10n.showPassword,
                  icon: Icon(
                    state.isPasswordVisible
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton(
                  onPressed: widget.onForgotCredentials,
                  style: TextButton.styleFrom(
                    foregroundColor: colors.primary,
                    padding: EdgeInsets.zero,
                  ),
                  child: Text(l10n.forgotCredentials),
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              AppPrimaryButton(
                label: l10n.loginButton,
                trailingIcon: Icons.login,
                isLoading: state.isSubmitting,
                onPressed: _submit,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                child: Divider(height: 1),
              ),
              LoginRegisterPrompt(onRegister: widget.onRegister),
            ],
          ),
        ),
      ),
    );
  }
}

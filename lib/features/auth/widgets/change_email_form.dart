import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_labeled_text_field.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../viewmodel/change_email_cubit.dart';
import 'contact_field.dart';
import 'password_visibility_button.dart';

/// الخطوة الأولى: البريد الجديد وكلمة المرور الحالية، ثم «إرسال الرمز».
class ChangeEmailForm extends StatefulWidget {
  const ChangeEmailForm({super.key, this.initialEmail = ''});

  /// البريد المكتوب سابقاً عند الرجوع من خطوة الرمز.
  final String initialEmail;

  @override
  State<ChangeEmailForm> createState() => _ChangeEmailFormState();
}

class _ChangeEmailFormState extends State<ChangeEmailForm> {
  final _formKey = GlobalKey<FormState>();
  late final _email = TextEditingController(text: widget.initialEmail);
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    context.read<ChangeEmailCubit>().sendCode(
      currentPassword: _password.text,
      newEmail: _email.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final cubit = context.read<ChangeEmailCubit>();
    final state = context.watch<ChangeEmailCubit>().state;
    return AppCard(
      elevated: true,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.lg,
          children: [
            Text(
              l10n.changeEmailSubtitle,
              style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
            ),
            AppLabeledTextField(
              label: l10n.changeEmailNewLabel,
              icon: Icons.mail_outline,
              controller: _email,
              enabled: !state.isSending,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              textDirection: TextDirection.ltr,
              autofillHints: const [AutofillHints.email],
              validator: (v) =>
                  ContactField.emailPattern.hasMatch(v?.trim() ?? '')
                  ? null
                  : l10n.recoveryEmailInvalid,
            ),
            AppLabeledTextField(
              label: l10n.currentPasswordLabel,
              controller: _password,
              enabled: !state.isSending,
              obscureText: !state.isPasswordVisible,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.password],
              onSubmitted: (_) => _submit(),
              suffix: PasswordVisibilityButton(
                isVisible: state.isPasswordVisible,
                onPressed: cubit.togglePasswordVisibility,
              ),
              validator: (v) =>
                  (v ?? '').isEmpty ? l10n.currentPasswordRequired : null,
            ),
            AppPrimaryButton(
              label: l10n.changeEmailSend,
              isLoading: state.isSending,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}

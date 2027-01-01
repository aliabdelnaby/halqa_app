import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_labeled_text_field.dart';
import '../../sessions/model/chat_contact_filter.dart';
import '../model/password_policy.dart';
import '../model/username_policy.dart';
import '../viewmodel/register_cubit.dart';
import 'password_visibility_button.dart';

/// حقول بيانات الحساب: اسم المستخدم وكلمة المرور وتأكيدها.
class RegisterAccountFields extends StatelessWidget {
  const RegisterAccountFields({
    super.key,
    required this.username,
    required this.password,
    required this.confirm,
  });

  final TextEditingController username;
  final TextEditingController password;
  final TextEditingController confirm;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<RegisterCubit>();
    final state = context.watch<RegisterCubit>().state;
    final enabled = !state.isSubmitting;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: [
        AppLabeledTextField(
          label: l10n.usernameLabel,
          hint: l10n.registerUsernameHint,
          helperText: l10n.usernameRule,
          icon: Icons.person_outline,
          controller: username,
          enabled: enabled,
          // اسم المستخدم لاتيني دائماً، حتى في الواجهة العربية.
          textDirection: TextDirection.ltr,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.newUsername],
          inputFormatters: [
            FilteringTextInputFormatter.deny(RegExp(r'\s')),
            LengthLimitingTextInputFormatter(UsernamePolicy.maxLength),
          ],
          validator: (v) => switch (v ?? '') {
            final u when !UsernamePolicy.isValid(u) => l10n.usernameInvalid,
            // اسم المستخدم يراه الزملاء، فلا يكون رقم جوال.
            final u when ChatContactFilter.hasContactInfo(u) =>
              l10n.contactInfoFieldError,
            _ => null,
          },
        ),
        AppLabeledTextField(
          label: l10n.passwordLabel,
          icon: Icons.lock_outline,
          controller: password,
          enabled: enabled,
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
          label: l10n.confirmPasswordShortLabel,
          icon: Icons.lock_outline,
          controller: confirm,
          enabled: enabled,
          obscureText: !state.isConfirmVisible,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.newPassword],
          suffix: PasswordVisibilityButton(
            isVisible: state.isConfirmVisible,
            onPressed: cubit.toggleConfirmVisibility,
          ),
          validator: (v) =>
              v == password.text ? null : l10n.passwordsDoNotMatch,
        ),
      ],
    );
  }
}

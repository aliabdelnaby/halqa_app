import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../../shared/widgets/app_section_title.dart';
import '../model/contact_target_model.dart';
import '../viewmodel/register_cubit.dart';
import 'auth_prompt_link.dart';
import 'gender_selector.dart';
import 'register_account_fields.dart';
import 'register_contact_section.dart';

/// بطاقة إنشاء الحساب: بيانات الحساب، ووسيلة التحقق، والجنس، وزر الإرسال.
class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key, required this.onLogin});

  final VoidCallback onLogin;

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _formKey = GlobalKey<FormState>();
  final _username = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _contact = TextEditingController();

  @override
  void dispose() {
    for (final c in [_username, _password, _confirm, _contact]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    context.read<RegisterCubit>().submit(
      username: _username.text,
      password: _password.text,
      contact: _contact.text,
    );
  }

  void _changeChannel(ContactChannel channel) {
    // الحقل يتغير من جوال لبريد، فنبدأ بقيمة فارغة.
    _contact.clear();
    context.read<RegisterCubit>().channelChanged(channel);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final cubit = context.read<RegisterCubit>();
    final state = context.watch<RegisterCubit>().state;
    const divider = Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
      child: Divider(height: 1),
    );
    return AppCard(
      elevated: true,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Form(
        key: _formKey,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppSectionTitle(
                text: l10n.registerAccountSection,
                color: colors.primary,
              ),
              const SizedBox(height: AppSpacing.md),
              RegisterAccountFields(
                username: _username,
                password: _password,
                confirm: _confirm,
              ),
              divider,
              RegisterContactSection(
                controller: _contact,
                onChannelChanged: _changeChannel,
              ),
              divider,
              GenderSelector(
                value: state.gender,
                onChanged: cubit.genderChanged,
                enabled: !state.isSubmitting,
              ),
              const SizedBox(height: AppSpacing.xl),
              AppPrimaryButton(
                label: l10n.registerSubmit,
                trailingIcon: Icons.person_add_alt,
                isLoading: state.isSubmitting,
                onPressed: _submit,
              ),
              divider,
              AuthPromptLink(
                question: l10n.registerHaveAccount,
                actionLabel: l10n.loginButton,
                onPressed: widget.onLogin,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

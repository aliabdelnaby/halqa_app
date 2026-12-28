import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../../shared/widgets/app_segmented_tabs.dart';
import '../model/contact_target_model.dart';
import '../viewmodel/recover_account_cubit.dart';
import 'contact_field.dart';

/// بطاقة اختيار وسيلة الاستعادة وإدخالها، وزر إرسال الرمز.
class RecoverAccountForm extends StatefulWidget {
  const RecoverAccountForm({super.key});

  @override
  State<RecoverAccountForm> createState() => _RecoverAccountFormState();
}

class _RecoverAccountFormState extends State<RecoverAccountForm> {
  final _formKey = GlobalKey<FormState>();
  final _contact = TextEditingController();

  @override
  void dispose() {
    _contact.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    context.read<RecoverAccountCubit>().submit(_contact.text);
  }

  void _changeChannel(int index) {
    // الحقل يتغير من جوال لبريد، فنبدأ بقيمة فارغة وبلا أخطاء سابقة.
    _contact.clear();
    _formKey.currentState?.reset();
    context.read<RecoverAccountCubit>().channelChanged(
      ContactChannel.values[index],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = context.watch<RecoverAccountCubit>().state;
    return AppCard(
      elevated: true,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.lg,
          children: [
            if (appContactChannels.length > 1)
              AppSegmentedTabs(
                labels: [l10n.recoveryByPhone, l10n.recoveryByEmail],
                selectedIndex: state.channel.index,
                onChanged: state.isSubmitting ? (_) {} : _changeChannel,
              ),
            ContactField(
              channel: state.channel,
              controller: _contact,
              phoneLabel: l10n.recoveryPhoneLabel,
              emailLabel: l10n.recoveryEmailLabel,
              enabled: !state.isSubmitting,
              onSubmitted: _submit,
            ),
            AppPrimaryButton(
              label: l10n.recoverySendCode,
              isLoading: state.isSubmitting,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}

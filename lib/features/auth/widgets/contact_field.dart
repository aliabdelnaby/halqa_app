import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_labeled_text_field.dart';
import '../model/contact_target_model.dart';
import '../model/country_dial_code_model.dart';
import 'country_code_badge.dart';

/// حقل وسيلة التواصل (في التسجيل والاستعادة): جوال بمفتاح الدولة، أو بريد.
class ContactField extends StatelessWidget {
  const ContactField({
    super.key,
    required this.channel,
    required this.controller,
    required this.phoneLabel,
    required this.emailLabel,
    this.onSubmitted,
    this.enabled = true,
    this.textInputAction = TextInputAction.done,
  });

  static final emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  final ContactChannel channel;
  final TextEditingController controller;
  final String phoneLabel;
  final String emailLabel;
  final VoidCallback? onSubmitted;
  final bool enabled;
  final TextInputAction textInputAction;

  @override
  Widget build(BuildContext context) {
    const country = appCountryDialCode;
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;

    if (channel == ContactChannel.email) {
      return AppLabeledTextField(
        key: const ValueKey(ContactChannel.email),
        label: emailLabel,
        hint: l10n.recoveryEmailHint,
        controller: controller,
        enabled: enabled,
        keyboardType: TextInputType.emailAddress,
        textDirection: TextDirection.ltr,
        textInputAction: textInputAction,
        autofillHints: const [AutofillHints.email],
        onSubmitted: (_) => onSubmitted?.call(),
        validator: (v) => emailPattern.hasMatch(v?.trim() ?? '')
            ? null
            : l10n.recoveryEmailInvalid,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Text(
          phoneLabel,
          style: Theme.of(context).textTheme.labelLarge
              ?.copyWith(color: colors.onSurface),
        ),
        // الرقم الدولي يُقرأ من اليسار: المفتاح أولاً ثم الرقم، في اللغتين.
        Directionality(
          textDirection: TextDirection.ltr,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.sm,
            children: [
              const CountryCodeBadge(),
              Expanded(
                child: AppLabeledTextField(
                  key: const ValueKey(ContactChannel.phone),
                  hint: country.hint,
                  controller: controller,
                  enabled: enabled,
                  keyboardType: TextInputType.phone,
                  textDirection: TextDirection.ltr,
                  textInputAction: textInputAction,
                  autofillHints: const [AutofillHints.telephoneNumberNational],
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(country.localLength),
                  ],
                  onSubmitted: (_) => onSubmitted?.call(),
                  validator: (v) => country.isValidLocal(v ?? '')
                      ? null
                      : l10n.recoveryPhoneInvalid,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

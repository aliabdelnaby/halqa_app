import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';
import '../model/exchange_request_model.dart';
import 'request_section_card.dart';

/// رسالة اختيارية للزميل بحد أقصى للطول وعدّاد تحت الحقل.
class ExchangeMessageCard extends StatelessWidget {
  const ExchangeMessageCard({
    super.key,
    required this.gender,
    required this.hasContactInfo,
    required this.onChanged,
  });

  final StudentGender gender;

  /// فيها رقم جوال أو رابط أو بريد.
  final bool hasContactInfo;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final border = OutlineInputBorder(
      borderRadius: AppRadius.cardAll,
      borderSide: BorderSide(color: colors.outlineVariant),
    );
    return RequestSectionCard(
      title: l10n.exchangeMessageTitle(gender.name),
      child: TextField(
        onChanged: onChanged,
        minLines: 4,
        maxLines: 6,
        maxLength: ExchangeRequestModel.maxMessageLength,
        keyboardType: TextInputType.multiline,
        textInputAction: TextInputAction.newline,
        style: Theme.of(context).textTheme.bodyMedium
            ?.copyWith(color: colors.onSurface),
        decoration: InputDecoration(
          hintText: l10n.exchangeMessageHint(gender.name),
          hintMaxLines: 3,
          errorText: hasContactInfo ? l10n.contactInfoFieldError : null,
          errorMaxLines: 2,
          fillColor: context.extraColors.purpleSoft,
          border: border,
          enabledBorder: border,
          focusedBorder: border.copyWith(
            borderSide: BorderSide(color: colors.primary),
          ),
        ),
      ),
    );
  }
}

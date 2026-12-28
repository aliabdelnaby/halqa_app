import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../auth/model/contact_target_model.dart';
import 'contact_detail_row.dart';
import 'settings_section_card.dart';

/// وسيلة التواصل الموثقة: نوعها والبيانات مخفية جزئياً وحالة التوثيق.
class VerifiedContactCard extends StatelessWidget {
  const VerifiedContactCard({
    super.key,
    required this.contact,
    required this.isVerified,
    this.onChange,
  });

  final ContactTargetModel contact;
  final bool isVerified;

  /// بلا قيمة يختفي الزر (التغيير يحتاج تحققاً جديداً لم يُبنَ بعد).
  final VoidCallback? onChange;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final isPhone = contact.channel == ContactChannel.phone;
    return SettingsSectionCard(
      title: l10n.settingsContactTitle,
      trailing: isVerified
          ? AppStatusChip(
              label: l10n.settingsVerifiedTag,
              tone: AppChipTone.success,
            )
          : null,
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: context.extraColors.purpleSoft,
            borderRadius: AppRadius.buttonAll,
          ),
          child: Column(
            spacing: AppSpacing.md,
            children: [
              ContactDetailRow(
                label: l10n.settingsContactMethodLabel,
                value: isPhone ? l10n.contactByPhone : l10n.contactByEmail,
                valueStyle: text.labelLarge?.copyWith(color: colors.primary),
              ),
              ContactDetailRow(
                label: l10n.settingsContactValueLabel,
                value: contact.masked,
                valueDirection: TextDirection.ltr,
                valueStyle: AppTextStyles.monoSmall.copyWith(
                  color: colors.onSurface,
                ),
              ),
              if (isVerified)
                ContactDetailRow(
                  label: l10n.settingsContactStatusLabel,
                  value: l10n.settingsContactStatusValue,
                  valueStyle: text.labelLarge?.copyWith(
                    color: colors.secondary,
                  ),
                ),
            ],
          ),
        ),
        if (onChange != null)
          OutlinedButton(
            onPressed: onChange,
            style: OutlinedButton.styleFrom(
              foregroundColor: colors.secondary,
              side: BorderSide(color: colors.secondary),
            ),
            child: Text(
              l10n.settingsChangeContact,
              textAlign: TextAlign.center,
            ),
          ),
        Text(
          l10n.settingsContactNote,
          style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
        ),
      ],
    );
  }
}

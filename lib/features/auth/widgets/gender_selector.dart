import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_field_tag.dart';
import '../../../shared/widgets/app_section_title.dart';
import '../model/registration_model.dart';

/// اختيار الجنس (ذكر/أنثى) كحقل في النموذج، يظهر خطؤه إن لم يُختر.
class GenderSelector extends StatelessWidget {
  const GenderSelector({
    super.key,
    required this.value,
    required this.onChanged,
    this.enabled = true,
  });

  final StudentGender? value;
  final ValueChanged<StudentGender> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final labels = {
      StudentGender.male: l10n.genderMale,
      StudentGender.female: l10n.genderFemale,
    };
    return FormField<StudentGender>(
      initialValue: value,
      validator: (_) => value == null ? l10n.genderRequired : null,
      builder: (field) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          AppSectionTitle(
            text: l10n.genderSection,
            color: colors.primary,
            trailing: AppFieldTag(text: l10n.genderPrivacyTag, isPrivacy: true),
          ),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.md,
              children: [
                for (final MapEntry(key: gender, value: label)
                    in labels.entries)
                  Expanded(child: _option(context, gender, label, field)),
              ],
            ),
          ),
          if (field.hasError)
            Text(
              field.errorText!,
              style: text.bodySmall?.copyWith(color: colors.error),
            ),
          Text(
            l10n.genderNote,
            style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  Widget _option(
    BuildContext context,
    StudentGender gender,
    String label,
    FormFieldState<StudentGender> field,
  ) {
    final colors = Theme.of(context).colorScheme;
    final selected = value == gender;
    final borderColor = selected
        ? colors.primary
        : field.hasError
        ? colors.error
        : colors.outlineVariant;
    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: Material(
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardAll,
          side: BorderSide(color: borderColor, width: selected ? 2 : 1),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: enabled
              ? () {
                  onChanged(gender);
                  field.didChange(gender);
                }
              : null,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: AppSizes.inputHeight),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.md,
              ),
              child: Row(
                spacing: AppSpacing.sm,
                children: [
                  Icon(
                    selected
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    size: AppSizes.iconLg,
                    color: selected ? colors.primary : colors.onSurfaceVariant,
                  ),
                  Expanded(
                    child: Text(
                      label,
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(color: colors.onSurface),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

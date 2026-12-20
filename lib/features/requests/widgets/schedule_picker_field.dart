import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';

/// حقل يُملأ بالاختيار لا بالكتابة (تاريخ أو وقت): عنوان فوقه، وكبسولة
/// تعرض القيمة أو التلميح، ورسالة خطأ اختيارية تحتها.
class SchedulePickerField extends StatelessWidget {
  const SchedulePickerField({
    super.key,
    required this.label,
    required this.hint,
    required this.value,
    required this.onTap,
    this.errorText,
  });

  final String label;
  final String hint;
  final String? value;
  final VoidCallback onTap;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final hasError = errorText != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Text(label, style: text.labelLarge?.copyWith(color: colors.onSurface)),
        Semantics(
          button: true,
          label: label,
          child: Material(
            color: context.extraColors.purpleSoft,
            shape: StadiumBorder(
              side: BorderSide(
                color: hasError ? colors.error : colors.outlineVariant,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              borderRadius: AppRadius.pillAll,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  minHeight: AppSizes.inputHeight,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xl,
                    vertical: AppSpacing.sm,
                  ),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      value ?? hint,
                      style: text.bodyMedium?.copyWith(
                        color: value == null
                            ? colors.onSurfaceVariant
                            : colors.onSurface,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (hasError)
          Text(
            errorText!,
            style: text.bodySmall?.copyWith(color: colors.error),
          ),
      ],
    );
  }
}

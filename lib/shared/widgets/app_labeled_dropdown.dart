import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';

/// قائمة اختيار بعنوان فوقها، بشكل حقول الإدخال نفسه (من inputDecorationTheme).
class AppLabeledDropdown<T> extends StatelessWidget {
  const AppLabeledDropdown({
    super.key,
    required this.label,
    required this.hint,
    required this.items,
    required this.value,
    required this.onChanged,
    this.validator,
    this.enabled = true,
    this.isRequired = false,
  });

  final String label;
  final String hint;

  /// القيم ونصوصها بالترتيب الظاهر.
  final Map<T, String> items;
  final T? value;
  final ValueChanged<T> onChanged;
  final FormFieldValidator<T>? validator;
  final bool enabled;

  /// نجمة حمراء بعد العنوان للحقل الإلزامي.
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final style = text.bodyLarge?.copyWith(color: colors.onSurface);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Text.rich(
          TextSpan(
            text: label,
            children: [
              if (isRequired)
                TextSpan(
                  text: ' *',
                  style: TextStyle(color: colors.error),
                ),
            ],
          ),
          style: text.labelLarge?.copyWith(color: colors.onSurface),
        ),
        DropdownButtonFormField<T>(
          // المفتاح يعيد بناء الحقل عند تغيّر القيم (مثل صفوف مرحلة أخرى).
          key: ValueKey(items.keys.join()),
          initialValue: value,
          isExpanded: true,
          validator: validator,
          onChanged: enabled ? (v) => v == null ? null : onChanged(v) : null,
          icon: Icon(
            Icons.expand_more,
            size: AppSizes.iconMd,
            color: colors.onSurfaceVariant,
          ),
          style: style,
          hint: Text(hint, maxLines: 1, overflow: TextOverflow.ellipsis),
          decoration: const InputDecoration(
            constraints: BoxConstraints(minHeight: AppSizes.inputHeight),
            errorMaxLines: 2,
          ),
          items: [
            for (final MapEntry(:key, value: name) in items.entries)
              DropdownMenuItem(
                value: key,
                child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
              ),
          ],
        ),
      ],
    );
  }
}

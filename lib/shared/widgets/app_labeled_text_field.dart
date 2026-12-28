import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';

/// حقل إدخال بعنوان اختياري فوقه (وبجانبه وسم مثل «اختياري»)، وأيقونة
/// اختيارية في بدايته، وزر في نهايته، وشرح صغير تحته.
/// الشكل (الحدود والزاوية والتعبئة) يأتي من inputDecorationTheme.
class AppLabeledTextField extends StatelessWidget {
  const AppLabeledTextField({
    super.key,
    this.label,
    this.hint,
    this.icon,
    this.controller,
    this.validator,
    this.suffix,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.inputFormatters,
    this.textDirection,
    this.onSubmitted,
    this.enabled = true,
    this.labelTrailing,
    this.helperText,
    this.readOnly = false,
    this.onTap,
    this.initialValue,
    this.onChanged,
    this.errorText,
    this.maxLength,
  });

  /// النص الأول بلا controller (مثل حقول تعديل الملف).
  final String? initialValue;
  final ValueChanged<String>? onChanged;

  /// خطأ يأتي من الحالة لا من validator، فيظهر دون Form.
  final String? errorText;

  /// حد الأحرف بلا عدّاد ظاهر تحت الحقل.
  final int? maxLength;

  final String? label;
  final String? hint;
  final IconData? icon;
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;
  final Widget? suffix;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final List<TextInputFormatter>? inputFormatters;

  /// للحقول اللاتينية دائماً (الجوال والبريد) حتى في الواجهة العربية.
  final TextDirection? textDirection;
  final ValueChanged<String>? onSubmitted;
  final bool enabled;

  /// يظهر في نهاية سطر العنوان (مثل AppFieldTag).
  final Widget? labelTrailing;
  final String? helperText;

  /// للحقول التي تُملأ باختيار لا بكتابة (مثل التاريخ)، مع [onTap].
  final bool readOnly;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final field = TextFormField(
      controller: controller,
      initialValue: initialValue,
      onChanged: onChanged,
      maxLength: maxLength,
      validator: validator,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      autofillHints: autofillHints,
      inputFormatters: inputFormatters,
      textDirection: textDirection,
      onFieldSubmitted: onSubmitted,
      enabled: enabled,
      readOnly: readOnly,
      onTap: onTap,
      style: text.bodyLarge?.copyWith(color: colors.onSurface),
      decoration: InputDecoration(
        hintText: hint,
        hintTextDirection: textDirection,
        helperText: helperText,
        helperMaxLines: 3,
        errorText: errorText,
        errorMaxLines: 3,
        counterText: maxLength == null ? null : '',
        // ارتفاع أدنى لا ثابت، حتى يكبر الحقل مع تكبير الخط.
        constraints: const BoxConstraints(minHeight: AppSizes.inputHeight),
        prefixIcon: icon == null
            ? null
            : Icon(icon, size: AppSizes.iconMd, color: colors.onSurfaceVariant),
        suffixIcon: suffix,
      ),
    );
    if (label == null) return field;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Row(
          spacing: AppSpacing.sm,
          children: [
            Expanded(
              child: Text(
                label!,
                style: text.labelLarge?.copyWith(color: colors.onSurface),
              ),
            ),
            // الوسم يلتفّ لسطر جديد بدل التجاوز في الشاشات الضيقة.
            if (labelTrailing case final tag?) Flexible(child: tag),
          ],
        ),
        field,
      ],
    );
  }
}

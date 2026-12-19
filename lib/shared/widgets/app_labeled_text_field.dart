import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';

/// حقل إدخال بعنوان فوقه، وأيقونة في بدايته، وزر اختياري في نهايته.
/// الشكل (الحدود والزاوية والتعبئة) يأتي من inputDecorationTheme.
class AppLabeledTextField extends StatelessWidget {
  const AppLabeledTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    this.controller,
    this.validator,
    this.suffix,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.onSubmitted,
    this.enabled = true,
  });

  final String label;
  final String hint;
  final IconData icon;
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;
  final Widget? suffix;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final ValueChanged<String>? onSubmitted;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Text(label, style: text.labelLarge?.copyWith(color: colors.onSurface)),
        TextFormField(
          controller: controller,
          validator: validator,
          obscureText: obscureText,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          autofillHints: autofillHints,
          onFieldSubmitted: onSubmitted,
          enabled: enabled,
          style: text.bodyLarge?.copyWith(color: colors.onSurface),
          decoration: InputDecoration(
            hintText: hint,
            // ارتفاع أدنى لا ثابت، حتى يكبر الحقل مع تكبير الخط.
            constraints: const BoxConstraints(minHeight: AppSizes.inputHeight),
            prefixIcon: Icon(
              icon,
              size: AppSizes.iconMd,
              color: colors.onSurfaceVariant,
            ),
            suffixIcon: suffix,
          ),
        ),
      ],
    );
  }
}

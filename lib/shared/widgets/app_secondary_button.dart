import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_extra_colors.dart';
import '../../core/theme/app_sizes.dart';

/// لون الزر الثانوي في التصميم.
enum AppSecondaryTone {
  /// أبيض بحدود فاتحة (مثل «لدي حساب مسبق» في الترحيب).
  neutral,

  /// تركوازي فاتح بحدود تركوازية (مثل «إنشاء حساب» في بوابة الدخول).
  teal,

  /// بنفسجي فاتح بنص أساسي (مثل «إرسال طلب آخر» في الدعم).
  purple,
}

/// الزر الثانوي: بعرض كامل ونص داكن، وأيقونة اختيارية بعد النص.
/// المقاس الأدنى والزاوية يأتيان من ثيم OutlinedButton.
class AppSecondaryButton extends StatelessWidget {
  const AppSecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.tone = AppSecondaryTone.neutral,
    this.trailingIcon,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppSecondaryTone tone;

  /// استخدم أيقونة تنعكس مع الاتجاه (مثل arrow_forward).
  final IconData? trailingIcon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final (background, foreground, border) = switch (tone) {
      AppSecondaryTone.neutral => (
        colors.surfaceContainerLowest,
        colors.onSurface,
        colors.surfaceContainerHigh,
      ),
      AppSecondaryTone.teal => (
        extra.turquoiseSoft,
        colors.onSurface,
        colors.secondary,
      ),
      AppSecondaryTone.purple => (
        extra.purpleSoft,
        colors.primary,
        colors.surfaceContainerHighest,
      ),
    };
    final style = OutlinedButton.styleFrom(
      backgroundColor: background,
      foregroundColor: foreground,
      iconSize: AppSizes.iconSm,
      side: BorderSide(color: border),
    );
    final text = Text(label, textAlign: TextAlign.center);
    return SizedBox(
      width: double.infinity,
      child: trailingIcon == null
          ? OutlinedButton(onPressed: onPressed, style: style, child: text)
          : OutlinedButton.icon(
              onPressed: onPressed,
              style: style,
              icon: Icon(trailingIcon),
              iconAlignment: IconAlignment.end,
              label: text,
            ),
    );
  }
}

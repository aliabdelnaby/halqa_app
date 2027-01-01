import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_extra_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';

/// الزر الرئيسي في التصميم: بعرض كامل، بتدرّج الهوية ونص أبيض،
/// وأيقونة اختيارية بعد النص أو قبله. مع [expanded] = false يأخذ عرض محتواه
/// (مثل «+ إضافة» في رأس مهاراتي).
class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.trailingIcon,
    this.leadingIcon,
    this.expanded = true,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;

  /// استخدم أيقونة تنعكس مع الاتجاه (مثل arrow_forward) حتى تشير للأمام في اللغتين.
  final IconData? trailingIcon;

  /// أيقونة قبل النص (مثل علامة الإضافة).
  final IconData? leadingIcon;
  final bool expanded;

  /// أثناء الإرسال: مؤشر تحميل مكان الأيقونة، والزر لا يستقبل ضغطاً.
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme.labelLarge;
    // المعطّل (بلا onPressed وليس أثناء التحميل): بنفسجي فاتح بلا ظل كما في التصميم.
    final isDisabled = onPressed == null && !isLoading;
    final foreground = isDisabled ? colors.onSurfaceVariant : context.extraColors.onBrandGradient;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: isDisabled ? null : context.extraColors.brandGradient,
        color: isDisabled ? colors.surfaceContainer : null,
        borderRadius: AppRadius.buttonAll,
        boxShadow: isDisabled ? null : AppShadows.md(colors.shadow),
      ),
      // Material شفاف حتى يظهر أثر اللمس فوق التدرّج.
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: AppRadius.buttonAll,
          // ارتفاع أدنى لا ثابت: يكبر الزر مع تكبير الخط بدل أن يُقص النص.
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: expanded ? AppSizes.buttonHeight : AppSizes.iconButton,
              minWidth: expanded ? double.infinity : 0,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: expanded ? AppSpacing.lg : AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              child: Row(
                mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: expanded ? AppSpacing.sm : AppSpacing.xs,
                children: [
                  if (leadingIcon != null && !isLoading)
                    Icon(leadingIcon, size: AppSizes.iconSm, color: foreground),
                  Flexible(
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      style: textStyle?.copyWith(color: foreground),
                    ),
                  ),
                  if (isLoading)
                    SizedBox.square(
                      dimension: AppSizes.iconSm,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: context.extraColors.onBrandGradient,
                      ),
                    )
                  else if (trailingIcon != null)
                    Icon(
                      trailingIcon,
                      size: AppSizes.iconSm,
                      color: foreground,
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

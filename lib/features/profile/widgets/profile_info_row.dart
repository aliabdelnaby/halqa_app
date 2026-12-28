import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';

/// صف معلومة للقراءة فقط (المرحلة، الصف، وسيلة التحقق) بتسمية وقيمة وعنصر في
/// النهاية، أو رابط بلا تسمية مع [onTap] (تغيير كلمة المرور).
class ProfileInfoRow extends StatelessWidget {
  const ProfileInfoRow({
    super.key,
    required this.value,
    required this.trailing,
    this.label,
    this.valueDirection,
    this.onTap,
  });

  final String? label;
  final String value;

  /// الرقم الدولي يُقرأ من اليسار في اللغتين.
  final TextDirection? valueDirection;
  final Widget trailing;

  /// الرابط بخلفية بيضاء وقيمة عريضة، والمعلومة بخلفية رمادية فاتحة.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final isLink = onTap != null;
    return Material(
      color: isLink ? colors.surfaceContainerLowest : colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.buttonAll,
        side: BorderSide(color: colors.surfaceContainerHigh),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSizes.inputHeight),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            child: Row(
              spacing: AppSpacing.md,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.xs,
                    children: [
                      if (label case final title?)
                        Text(
                          title,
                          style: text.labelMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      Text(
                        value,
                        textDirection: valueDirection,
                        style: isLink
                            ? text.titleSmall?.copyWith(color: colors.onSurface)
                            : text.bodyLarge?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                      ),
                    ],
                  ),
                ),
                trailing,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

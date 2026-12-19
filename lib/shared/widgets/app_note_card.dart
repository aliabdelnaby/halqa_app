import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_extra_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';

/// بطاقة تنبيه بنفسجية فاتحة: أيقونة في البداية ونص، وجزء أخير عريض اختياري.
class AppNoteCard extends StatelessWidget {
  const AppNoteCard({
    super.key,
    required this.icon,
    required this.text,
    this.emphasis,
  });

  final IconData icon;
  final String text;

  /// جملة تُلحق بالنص بخط عريض (للتأكيد على ما يهم الطالب).
  final String? emphasis;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final style = Theme.of(context).textTheme.bodyMedium
        ?.copyWith(color: colors.onSurfaceVariant);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: context.extraColors.purpleSoft,
        borderRadius: AppRadius.cardAll,
        border: Border.all(color: colors.surfaceContainerHighest),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.md,
        children: [
          Icon(icon, size: AppSizes.iconMd, color: colors.primary),
          Expanded(
            child: Text.rich(
              TextSpan(
                text: text,
                children: [
                  if (emphasis != null)
                    TextSpan(
                      text: ' $emphasis',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: colors.onSurface,
                      ),
                    ),
                ],
              ),
              style: style,
            ),
          ),
        ],
      ),
    );
  }
}

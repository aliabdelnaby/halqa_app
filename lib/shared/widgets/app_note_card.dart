import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_extra_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';

/// لون بطاقة التنبيه.
enum AppNoteTone { purple, success, teal }

/// بطاقة تنبيه فاتحة: أيقونة في البداية ونص، وجزء أخير عريض اختياري.
class AppNoteCard extends StatelessWidget {
  const AppNoteCard({
    super.key,
    required this.icon,
    required this.text,
    this.emphasis,
    this.tone = AppNoteTone.purple,
  });

  final IconData icon;
  final String text;

  /// جملة تُلحق بالنص بخط عريض (للتأكيد على ما يهم الطالب).
  final String? emphasis;

  /// أخضر للتطمين بالخصوصية والأمان، وتركوازي للمعلومات، وإلا بنفسجي.
  final AppNoteTone tone;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final (background, iconColor, textColor) = switch (tone) {
      AppNoteTone.purple => (
        extra.purpleSoft,
        colors.primary,
        colors.onSurfaceVariant,
      ),
      AppNoteTone.success => (
        extra.successContainer,
        extra.onSuccessContainer,
        extra.onSuccessContainer,
      ),
      // تركوازي فاتح للمعلومات المحايدة (مثل ملاحظة الموعد في طلب التبادل).
      AppNoteTone.teal => (
        extra.turquoiseSoft,
        colors.secondary,
        colors.onSurface,
      ),
    };
    final style = Theme.of(context).textTheme.bodyMedium
        ?.copyWith(color: textColor);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: background,
        borderRadius: AppRadius.cardAll,
        border: tone == AppNoteTone.purple
            ? Border.all(color: colors.surfaceContainerHighest)
            : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.md,
        children: [
          Icon(icon, size: AppSizes.iconMd, color: iconColor),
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

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';

/// مربع موافقة واحد: شارة ملونة و«إلزامي»، ثم دائرة الاختيار والنص.
/// تحديده ليس تحققاً حقيقياً من ولي الأمر.
class ConsentTile extends StatelessWidget {
  const ConsentTile({
    super.key,
    required this.badge,
    required this.text,
    required this.isChecked,
    required this.onToggle,
    this.isTeal = false,
  });

  final String badge;
  final String text;
  final bool isChecked;

  /// null أثناء الإرسال.
  final VoidCallback? onToggle;

  /// موافقة ولي الأمر بنفسجية، وإقرار الطالب تركوازي.
  final bool isTeal;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final textTheme = Theme.of(context).textTheme;
    final accent = isTeal ? colors.secondary : colors.primary;
    return Semantics(
      checked: isChecked,
      child: Material(
        color: isTeal ? extra.turquoiseSoft : extra.purpleSoft,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardAll,
          side: BorderSide(
            color: isChecked ? accent : accent.withValues(alpha: 0.3),
            width: isChecked ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onToggle,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.md,
              children: [
                Row(
                  spacing: AppSpacing.sm,
                  children: [
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.xs,
                        ),
                        decoration: BoxDecoration(
                          color: accent,
                          borderRadius: AppRadius.pillAll,
                        ),
                        child: Text(
                          badge,
                          style: textTheme.labelLarge?.copyWith(
                            color: colors.onPrimary,
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      l10n.consentRequired,
                      style: textTheme.labelMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.md,
                  children: [
                    Icon(
                      isChecked ? Icons.check_circle : Icons.circle_outlined,
                      size: AppSizes.iconLg,
                      color: isChecked ? accent : colors.outline,
                    ),
                    Expanded(
                      child: Text(
                        text,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

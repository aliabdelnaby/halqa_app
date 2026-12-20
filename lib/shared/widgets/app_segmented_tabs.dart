import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_extra_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

/// تبويبات متجاورة داخل كبسولة بنفسجية فاتحة، والمختار ممتلئ بالأساسي.
/// مع [counts] تظهر بعد كل اسم دائرة بالعدد (مثل الطلبات الواردة والمرسلة).
class AppSegmentedTabs extends StatelessWidget {
  const AppSegmentedTabs({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
    this.counts,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  /// بنفس ترتيب [labels].
  final List<int>? counts;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xs),
      decoration: BoxDecoration(
        color: context.extraColors.purpleSoft,
        borderRadius: AppRadius.pillAll,
      ),
      // IntrinsicHeight حتى تتساوى التبويبات إن التفّ نص أحدها.
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < labels.length; i++)
              Expanded(
                child: Semantics(
                  selected: i == selectedIndex,
                  button: true,
                  child: Material(
                    color: i == selectedIndex
                        ? colors.primary
                        : Colors.transparent,
                    shape: const StadiumBorder(),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => onChanged(i),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          minHeight: AppSizes.iconButton,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: AppSpacing.xs,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: AppSpacing.sm,
                            children: [
                              Flexible(
                                child: Text(
                                  labels[i],
                                  textAlign: TextAlign.center,
                                  style: text.bodyMedium?.copyWith(
                                    color: i == selectedIndex
                                        ? colors.onPrimary
                                        : colors.onSurfaceVariant,
                                  ),
                                ),
                              ),
                              if (counts case final values?)
                                _CountBadge(
                                  count: values[i],
                                  selected: i == selectedIndex,
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// دائرة العدد: تركوازية فوق التبويب المختار، وبنفسجية فاتحة فوق غيره.
class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count, required this.selected});

  final int count;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      constraints: const BoxConstraints(
        minWidth: AppSizes.iconLg,
        minHeight: AppSizes.iconLg,
      ),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected ? colors.secondary : colors.surfaceContainer,
        borderRadius: AppRadius.pillAll,
      ),
      child: Text(
        '$count',
        style: AppTextStyles.labelCairo.copyWith(
          color: selected ? colors.onSecondary : colors.primary,
        ),
      ),
    );
  }
}

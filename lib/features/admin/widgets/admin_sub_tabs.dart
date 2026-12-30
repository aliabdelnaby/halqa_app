import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';

/// تبويبات فرعية صغيرة بعدّاد («مفتوحة 2 / مغلقة 1»): المختار في كبسولة
/// بنفسجية فاتحة، وتحتها خط فاصل.
class AdminSubTabs extends StatelessWidget {
  const AdminSubTabs({
    super.key,
    required this.labels,
    required this.counts,
    required this.selectedIndex,
    required this.onChanged,
  });

  final List<String> labels;
  final List<int> counts;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          children: [
            for (var i = 0; i < labels.length; i++)
              Semantics(
                selected: i == selectedIndex,
                button: true,
                child: Material(
                  color: i == selectedIndex
                      ? context.extraColors.purpleSoft
                      : Colors.transparent,
                  borderRadius: AppRadius.pillAll,
                  child: InkWell(
                    borderRadius: AppRadius.pillAll,
                    onTap: () => onChanged(i),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        minHeight: AppSizes.iconButton,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                          vertical: AppSpacing.xs,
                        ),
                        child: Text(
                          '${labels[i]} ${counts[i]}',
                          style: text.labelLarge?.copyWith(
                            color: i == selectedIndex
                                ? colors.primary
                                : colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        Divider(height: 1, color: colors.surfaceContainerHigh),
      ],
    );
  }
}

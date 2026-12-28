import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';

/// خانة في الجدول الأسبوعي: تركوازية بعلامة صح حين تُختار، وإلا فارغة بحدود.
class AvailabilitySlotCell extends StatelessWidget {
  const AvailabilitySlotCell({
    super.key,
    required this.selected,
    required this.semanticsLabel,
    required this.onTap,
  });

  final bool selected;
  final String semanticsLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Semantics(
      label: semanticsLabel,
      checked: selected,
      button: true,
      excludeSemantics: true,
      child: Material(
        color: selected ? colors.secondary : colors.surfaceContainerLowest,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.inputAll,
          side: selected
              ? BorderSide.none
              : BorderSide(color: colors.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: AppSizes.availabilityCell,
            child: selected
                ? Icon(
                    Icons.check,
                    size: AppSizes.iconMd,
                    color: colors.onSecondary,
                  )
                : null,
          ),
        ),
      ),
    );
  }
}

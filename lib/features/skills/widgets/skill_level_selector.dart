import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/my_skill_model.dart';
import 'skill_level_text.dart';

/// «مستوى إتقانك» (أو [title]): ثلاث كبسولات متجاورة، والمختارة ممتلئة بالتركوازي.
class SkillLevelSelector extends StatelessWidget {
  const SkillLevelSelector({
    super.key,
    required this.selected,
    required this.onSelect,
    this.title,
  });

  final SkillLevel? selected;
  final ValueChanged<SkillLevel> onSelect;

  /// الافتراضي «مستوى إتقانك».
  final String? title;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Text(
          title ?? l10n.skillFormTeachLevel,
          style: text.labelLarge?.copyWith(color: colors.onSurface),
        ),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.sm,
            children: [
              for (final level in SkillLevel.values)
                Expanded(child: _option(context, level)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _option(BuildContext context, SkillLevel level) {
    final colors = Theme.of(context).colorScheme;
    final isSelected = level == selected;
    return Semantics(
      selected: isSelected,
      inMutuallyExclusiveGroup: true,
      child: Material(
        color: isSelected ? colors.secondary : colors.surfaceContainerLowest,
        shape: StadiumBorder(
          side: BorderSide(
            color: isSelected ? colors.secondary : colors.outlineVariant,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => onSelect(level),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: AppSizes.iconButton),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.xs,
                vertical: AppSpacing.xs,
              ),
              child: Center(
                child: Text(
                  level.label(context.l10n),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: isSelected ? colors.onSecondary : colors.onSurface,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

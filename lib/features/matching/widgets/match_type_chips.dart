import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../viewmodel/matches_state.dart';
import 'match_choice_pill.dart';

/// شرائح نوع التبادل، وفي آخرها «تصفية» التي تفتح اللوحة (بنقطة إن كانت
/// التصفية مفعّلة). تتمرر أفقياً في الشاشات الضيقة.
class MatchTypeChips extends StatelessWidget {
  const MatchTypeChips({
    super.key,
    required this.selected,
    required this.allCount,
    required this.filterActive,
    required this.onSelect,
    required this.onFilter,
  });

  final MatchTypeFilter selected;
  final int allCount;
  final bool filterActive;
  final ValueChanged<MatchTypeFilter> onSelect;
  final VoidCallback onFilter;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final labels = {
      MatchTypeFilter.all: l10n.matchesTypeAll(allCount),
      MatchTypeFilter.mutual: l10n.matchesTypeMutual,
      MatchTypeFilter.oneWay: l10n.matchesTypeOneWay,
    };
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        spacing: AppSpacing.sm,
        children: [
          for (final MapEntry(key: type, value: label) in labels.entries)
            MatchChoicePill(
              label: label,
              selected: type == selected,
              background: type == selected
                  ? colors.primary
                  : colors.surfaceContainerLowest,
              foreground: type == selected
                  ? colors.onPrimary
                  : colors.onSurface,
              onTap: () => onSelect(type),
            ),
          Badge(
            isLabelVisible: filterActive,
            smallSize: AppSizes.badgeDot,
            backgroundColor: colors.error,
            child: MatchChoicePill(
              label: l10n.matchesFilter,
              icon: Icons.tune,
              selected: false,
              background: context.extraColors.turquoiseSoft,
              foreground: colors.secondary,
              borderless: true,
              onTap: onFilter,
            ),
          ),
        ],
      ),
    );
  }
}

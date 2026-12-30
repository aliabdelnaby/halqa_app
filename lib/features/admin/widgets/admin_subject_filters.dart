import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../matching/widgets/match_choice_pill.dart';
import '../viewmodel/admin_subjects_state.dart';

/// شرائح «الكل، مفعّلة، موقوفة» بعدد كل منها، تتمرر أفقياً في الشاشة الضيقة.
class AdminSubjectFilters extends StatelessWidget {
  const AdminSubjectFilters({
    super.key,
    required this.state,
    required this.onSelect,
  });

  final AdminSubjectsState state;
  final ValueChanged<AdminSubjectFilter> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    String label(AdminSubjectFilter f) => switch (f) {
      AdminSubjectFilter.all => l10n.adminSubjectFilterAll(state.count(f)),
      AdminSubjectFilter.active => l10n.adminSubjectFilterActive(
        state.count(f),
      ),
      AdminSubjectFilter.inactive => l10n.adminSubjectFilterInactive(
        state.count(f),
      ),
    };
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        spacing: AppSpacing.sm,
        children: [
          for (final filter in AdminSubjectFilter.values)
            MatchChoicePill(
              label: label(filter),
              selected: filter == state.filter,
              background: filter == state.filter
                  ? colors.primary
                  : colors.surfaceContainerLowest,
              foreground: filter == state.filter
                  ? colors.onPrimary
                  : colors.onSurface,
              onTap: () => onSelect(filter),
            ),
        ],
      ),
    );
  }
}

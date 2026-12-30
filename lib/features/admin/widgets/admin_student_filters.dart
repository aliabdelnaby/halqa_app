import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../matching/widgets/match_choice_pill.dart';
import '../viewmodel/admin_students_state.dart';

/// شرائح «الكل، طلاب، طالبات، موقوفون»، تتمرر أفقياً في الشاشة الضيقة.
class AdminStudentFilters extends StatelessWidget {
  const AdminStudentFilters({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  final AdminStudentFilter selected;
  final ValueChanged<AdminStudentFilter> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final labels = {
      AdminStudentFilter.all: l10n.adminFilterAll,
      AdminStudentFilter.male: l10n.adminFilterMale,
      AdminStudentFilter.female: l10n.adminFilterFemale,
      AdminStudentFilter.suspended: l10n.adminFilterSuspended,
    };
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        spacing: AppSpacing.sm,
        children: [
          for (final MapEntry(key: filter, value: label) in labels.entries)
            MatchChoicePill(
              label: label,
              selected: filter == selected,
              background: filter == selected
                  ? colors.primary
                  : colors.surfaceContainerLowest,
              foreground: filter == selected
                  ? colors.onPrimary
                  : colors.onSurface,
              onTap: () => onSelect(filter),
            ),
        ],
      ),
    );
  }
}

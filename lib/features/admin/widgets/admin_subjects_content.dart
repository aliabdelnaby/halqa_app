import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../moderation/widgets/help_search_field.dart';
import '../model/admin_subject_model.dart';
import '../viewmodel/admin_subjects_state.dart';
import 'admin_empty_card.dart';
import 'admin_subject_filters.dart';
import 'admin_subject_group_card.dart';

/// صفحة المواد: البحث، والشرائح، ثم بطاقة لكل مجموعة فيها مواد ظاهرة، أو
/// حالة فارغة.
class AdminSubjectsContent extends StatelessWidget {
  const AdminSubjectsContent({
    super.key,
    required this.state,
    required this.onSearch,
    required this.onFilter,
    required this.onEdit,
    required this.onActiveChanged,
  });

  final AdminSubjectsState state;
  final ValueChanged<String> onSearch;
  final ValueChanged<AdminSubjectFilter> onFilter;
  final ValueChanged<AdminSubjectModel> onEdit;
  final void Function(AdminSubjectModel subject, bool active) onActiveChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final visible = state.visible;
    return AppScrollPage(
      children: [
        HelpSearchField(
          initialQuery: state.query,
          onChanged: onSearch,
          hint: l10n.adminSubjectsSearchHint,
        ),
        AdminSubjectFilters(state: state, onSelect: onFilter),
        if (visible.isEmpty)
          AdminEmptyCard(
            icon: Icons.menu_book_outlined,
            title: state.subjects.isEmpty
                ? l10n.adminSubjectsEmpty
                : l10n.adminSubjectsNoResults,
          )
        else
          for (final group in AdminSubjectGroup.values)
            if (visible.where((s) => s.group == group).toList() case final items
                when items.isNotEmpty)
              AdminSubjectGroupCard(
                key: ValueKey(group),
                group: group,
                subjects: items,
                enabled: !state.isBusy,
                onEdit: onEdit,
                onActiveChanged: onActiveChanged,
              ),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../moderation/widgets/help_search_field.dart';
import '../viewmodel/admin_students_state.dart';
import 'admin_empty_card.dart';
import 'admin_student_filters.dart';
import 'admin_student_tile.dart';

/// قائمة الطلاب: البحث، والشرائح، ثم الطلاب أو «لا يوجد طالب بهذا الاسم».
class AdminStudentsContent extends StatelessWidget {
  const AdminStudentsContent({
    super.key,
    required this.state,
    required this.onSearch,
    required this.onFilter,
    required this.onOpen,
  });

  final AdminStudentsState state;
  final ValueChanged<String> onSearch;
  final ValueChanged<AdminStudentFilter> onFilter;
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final visible = state.visible;
    return AppScrollPage(
      children: [
        HelpSearchField(
          initialQuery: state.query,
          onChanged: onSearch,
          hint: l10n.adminStudentsSearchHint,
        ),
        AdminStudentFilters(selected: state.filter, onSelect: onFilter),
        if (visible.isEmpty)
          AdminEmptyCard(
            icon: Icons.person_search,
            title: state.query.trim().isEmpty
                ? l10n.adminStudentsEmpty
                : l10n.adminStudentsNoResults,
          )
        else
          for (final student in visible)
            AdminStudentTile(
              key: ValueKey(student.id),
              student: student,
              onTap: () => onOpen(student.id),
            ),
      ],
    );
  }
}

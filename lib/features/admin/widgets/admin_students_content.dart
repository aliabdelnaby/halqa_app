import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_paged_scroll_page.dart';
import '../../moderation/widgets/help_search_field.dart';
import '../model/admin_student_model.dart';
import '../viewmodel/admin_students_state.dart';
import 'admin_empty_card.dart';
import 'admin_student_filters.dart';
import 'admin_student_tile.dart';

/// قائمة الطلاب: البحث، والشرائح، ثم الطلاب صفحةً بعد صفحة أو «لا يوجد طالب
/// بهذا الاسم».
class AdminStudentsContent extends StatelessWidget {
  const AdminStudentsContent({
    super.key,
    required this.state,
    required this.onSearch,
    required this.onFilter,
    required this.onOpen,
    required this.onLoadMore,
  });

  final AdminStudentsState state;
  final ValueChanged<String> onSearch;
  final ValueChanged<AdminStudentFilter> onFilter;
  final ValueChanged<String> onOpen;
  final VoidCallback onLoadMore;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppPagedScrollPage<AdminStudentModel>(
      header: [
        HelpSearchField(
          initialQuery: state.query,
          onChanged: onSearch,
          hint: l10n.adminStudentsSearchHint,
        ),
        AdminStudentFilters(selected: state.filter, onSelect: onFilter),
      ],
      page: state.page,
      onLoadMore: onLoadMore,
      empty: AdminEmptyCard(
        icon: Icons.person_search,
        title: state.query.trim().isEmpty
            ? l10n.adminStudentsEmpty
            : l10n.adminStudentsNoResults,
      ),
      itemBuilder: (context, student) => AdminStudentTile(
        key: ValueKey(student.id),
        student: student,
        onTap: () => onOpen(student.id),
      ),
    );
  }
}

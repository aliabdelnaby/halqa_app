import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../model/admin_subject_model.dart';
import 'admin_entry_card.dart';
import 'admin_stat_icon.dart';

/// «المواد الدراسية» في الإعدادات: ملخص بعدد المفعّلة والموقوفة، والضغط
/// يفتح صفحة المواد حيث الإضافة والتعديل والإيقاف.
class AdminSubjectsCard extends StatelessWidget {
  const AdminSubjectsCard({
    super.key,
    required this.subjects,
    required this.onOpen,
  });

  final List<AdminSubjectModel> subjects;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final active = subjects.where((s) => s.isActive).length;
    return AdminEntryCard(
      icon: Icons.menu_book_outlined,
      tone: AdminStatTone.purple,
      title: l10n.adminSubjectsTitle,
      subtitle: l10n.adminSubjectsSummary(active, subjects.length - active),
      onOpen: onOpen,
    );
  }
}

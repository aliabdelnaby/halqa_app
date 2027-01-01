import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_paged_scroll_page.dart';
import '../model/admin_skill_review_model.dart';
import '../viewmodel/admin_skill_reviews_state.dart';
import 'admin_empty_card.dart';
import 'admin_note_box.dart';
import 'admin_skill_review_card.dart';

/// قسم «مهارات للمراجعة»: [header] (تبديل القسم)، وسطر يشرح القسم، ثم
/// المهارات صفحةً بعد صفحة أو بطاقة فارغة.
class AdminSkillReviewsContent extends StatelessWidget {
  const AdminSkillReviewsContent({
    super.key,
    required this.header,
    required this.state,
    required this.onApprove,
    required this.onDelete,
    required this.onOpenStudent,
    required this.onLoadMore,
  });

  final Widget header;
  final AdminSkillReviewsState state;
  final ValueChanged<AdminSkillReviewModel> onApprove;
  final ValueChanged<AdminSkillReviewModel> onDelete;
  final ValueChanged<String> onOpenStudent;
  final VoidCallback onLoadMore;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final now = DateTime.now();
    final idle = state.busyId == null;
    return AppPagedScrollPage<AdminSkillReviewModel>(
      header: [
        header,
        if (state.skills.isNotEmpty)
          AdminNoteBox(text: l10n.adminSkillReviewsHint),
      ],
      page: state.page,
      onLoadMore: onLoadMore,
      empty: AdminEmptyCard(
        icon: Icons.task_alt,
        teal: true,
        title: l10n.adminSkillReviewsEmptyTitle,
        body: l10n.adminSkillReviewsEmptyBody,
      ),
      itemBuilder: (context, skill) => AdminSkillReviewCard(
        key: ValueKey(skill.id),
        skill: skill,
        now: now,
        isBusy: state.busyId == skill.id,
        onApprove: idle ? () => onApprove(skill) : null,
        onDelete: idle ? () => onDelete(skill) : null,
        onOpenStudent: () => onOpenStudent(skill.ownerId),
      ),
    );
  }
}

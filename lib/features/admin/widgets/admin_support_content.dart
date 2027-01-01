import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_paged_scroll_page.dart';
import '../../moderation/model/support_report_model.dart';
import '../../moderation/widgets/support_report_text.dart';
import '../model/admin_support_request_model.dart';
import '../viewmodel/admin_support_state.dart';
import 'admin_empty_card.dart';
import 'admin_sub_tabs.dart';
import 'admin_support_card.dart';

/// قسم طلبات الدعم: [header] (تبديل القسم)، وتبويبا «قيد المراجعة / تم الحل»
/// بعدّاد، ثم الطلبات صفحةً بعد صفحة أو بطاقة فارغة.
class AdminSupportContent extends StatelessWidget {
  const AdminSupportContent({
    super.key,
    required this.header,
    required this.state,
    required this.onTab,
    required this.onResolve,
    required this.onOpenStudent,
    required this.onLoadMore,
  });

  final Widget header;
  final AdminSupportState state;
  final ValueChanged<SupportReportStatus> onTab;
  final ValueChanged<AdminSupportRequestModel> onResolve;
  final ValueChanged<String> onOpenStudent;
  final VoidCallback onLoadMore;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final now = DateTime.now();
    final open = state.tab == SupportReportStatus.inReview;
    const tabs = SupportReportStatus.values;
    return AppPagedScrollPage<AdminSupportRequestModel>(
      header: [
        header,
        AdminSubTabs(
          labels: [for (final s in tabs) s.label(l10n)],
          counts: [for (final s in tabs) state.countOf(s)],
          selectedIndex: state.tab.index,
          onChanged: (i) => onTab(tabs[i]),
        ),
      ],
      page: state.page,
      onLoadMore: onLoadMore,
      empty: AdminEmptyCard(
        icon: open ? Icons.task_alt : Icons.inbox_outlined,
        teal: open,
        title: open
            ? l10n.adminSupportEmptyOpenTitle
            : l10n.adminSupportEmptyResolvedTitle,
        body: open
            ? l10n.adminSupportEmptyOpenBody
            : l10n.adminSupportEmptyResolvedBody,
      ),
      itemBuilder: (context, request) => AdminSupportCard(
        key: ValueKey(request.id),
        request: request,
        now: now,
        isBusy: state.busyId == request.id,
        onResolve: state.busyId == null ? () => onResolve(request) : null,
        onOpenStudent: onOpenStudent,
      ),
    );
  }
}

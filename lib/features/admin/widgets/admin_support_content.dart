import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../moderation/model/support_report_model.dart';
import '../../moderation/widgets/support_report_text.dart';
import '../model/admin_support_request_model.dart';
import '../viewmodel/admin_support_state.dart';
import 'admin_empty_card.dart';
import 'admin_sub_tabs.dart';
import 'admin_support_card.dart';

/// قسم طلبات الدعم: [header] (تبديل القسم)، وتبويبا «قيد المراجعة / تم الحل»
/// بعدّاد، ثم الطلبات أو بطاقة فارغة.
class AdminSupportContent extends StatelessWidget {
  const AdminSupportContent({
    super.key,
    required this.header,
    required this.state,
    required this.onTab,
    required this.onResolve,
    required this.onOpenStudent,
  });

  final Widget header;
  final AdminSupportState state;
  final ValueChanged<SupportReportStatus> onTab;
  final ValueChanged<AdminSupportRequestModel> onResolve;
  final ValueChanged<String> onOpenStudent;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final now = DateTime.now();
    final open = state.tab == SupportReportStatus.inReview;
    const tabs = SupportReportStatus.values;
    return AppScrollPage(
      children: [
        header,
        AdminSubTabs(
          labels: [for (final s in tabs) s.label(l10n)],
          counts: [for (final s in tabs) state.countOf(s)],
          selectedIndex: state.tab.index,
          onChanged: (i) => onTab(tabs[i]),
        ),
        if (state.visible.isEmpty)
          AdminEmptyCard(
            icon: open ? Icons.task_alt : Icons.inbox_outlined,
            teal: open,
            title: open
                ? l10n.adminSupportEmptyOpenTitle
                : l10n.adminSupportEmptyResolvedTitle,
            body: open
                ? l10n.adminSupportEmptyOpenBody
                : l10n.adminSupportEmptyResolvedBody,
          )
        else
          for (final request in state.visible)
            AdminSupportCard(
              key: ValueKey(request.id),
              request: request,
              now: now,
              isBusy: state.busyId == request.id,
              onResolve: state.busyId == null ? () => onResolve(request) : null,
              onOpenStudent: onOpenStudent,
            ),
      ],
    );
  }
}

import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../../../core/utils/paged_items.dart';
import '../model/admin_list_counts_model.dart';
import '../model/admin_report_model.dart';

/// إجراء المدير على بلاغ، لرسالة النجاح بعده.
enum AdminReportAction { closed, suspended, unsuspended }

/// حالة لوحة البلاغات: التبويب الظاهر وصفحاته المحمّلة، وعدّادا التبويبين،
/// والبلاغ الذي يُنفَّذ عليه إجراء الآن.
class AdminReportsState extends Equatable {
  const AdminReportsState({
    this.status = LoadStatus.loading,
    this.page = const PagedItems(),
    this.counts = const AdminListCountsModel(),
    this.tab = AdminReportStatus.open,
    this.busyId,
  });

  final LoadStatus status;

  /// بلاغات التبويب الظاهر، الأحدث أولاً.
  final PagedItems<AdminReportModel> page;
  final AdminListCountsModel counts;
  final AdminReportStatus tab;
  final String? busyId;

  List<AdminReportModel> get visible => page.items;

  int countOf(AdminReportStatus status) => counts.reports(status);

  AdminReportsState copyWith({
    LoadStatus? status,
    PagedItems<AdminReportModel>? page,
    AdminListCountsModel? counts,
    AdminReportStatus? tab,
    String? Function()? busyId,
  }) => AdminReportsState(
    status: status ?? this.status,
    page: page ?? this.page,
    counts: counts ?? this.counts,
    tab: tab ?? this.tab,
    busyId: busyId != null ? busyId() : this.busyId,
  );

  @override
  List<Object?> get props => [status, page, counts, tab, busyId];
}

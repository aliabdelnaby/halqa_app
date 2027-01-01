import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../../../core/utils/paged_items.dart';
import '../../moderation/model/support_report_model.dart';
import '../model/admin_list_counts_model.dart';
import '../model/admin_support_request_model.dart';

/// حالة طلبات الدعم: التبويب الظاهر وصفحاته المحمّلة، وعدّادا التبويبين،
/// والطلب الذي يُحل الآن.
class AdminSupportState extends Equatable {
  const AdminSupportState({
    this.status = LoadStatus.loading,
    this.page = const PagedItems(),
    this.counts = const AdminListCountsModel(),
    this.tab = SupportReportStatus.inReview,
    this.busyId,
  });

  final LoadStatus status;
  final PagedItems<AdminSupportRequestModel> page;
  final AdminListCountsModel counts;
  final SupportReportStatus tab;
  final String? busyId;

  List<AdminSupportRequestModel> get visible => page.items;

  int countOf(SupportReportStatus status) => counts.support(status);

  AdminSupportState copyWith({
    LoadStatus? status,
    PagedItems<AdminSupportRequestModel>? page,
    AdminListCountsModel? counts,
    SupportReportStatus? tab,
    String? Function()? busyId,
  }) => AdminSupportState(
    status: status ?? this.status,
    page: page ?? this.page,
    counts: counts ?? this.counts,
    tab: tab ?? this.tab,
    busyId: busyId != null ? busyId() : this.busyId,
  );

  @override
  List<Object?> get props => [status, page, counts, tab, busyId];
}

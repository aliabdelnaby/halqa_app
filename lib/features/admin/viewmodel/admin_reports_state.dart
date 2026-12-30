import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/admin_report_model.dart';

/// إجراء المدير على بلاغ، لرسالة النجاح بعده.
enum AdminReportAction { closed, suspended, unsuspended }

/// حالة لوحة البلاغات: كل البلاغات، والتبويب الظاهر، والبلاغ الذي يُنفَّذ
/// عليه إجراء الآن.
class AdminReportsState extends Equatable {
  const AdminReportsState({
    this.status = LoadStatus.loading,
    this.reports = const [],
    this.tab = AdminReportStatus.open,
    this.busyId,
  });

  final LoadStatus status;

  /// الأحدث أولاً.
  final List<AdminReportModel> reports;
  final AdminReportStatus tab;
  final String? busyId;

  List<AdminReportModel> get visible => [
    for (final r in reports)
      if (r.status == tab) r,
  ];

  int countOf(AdminReportStatus status) =>
      reports.where((r) => r.status == status).length;

  AdminReportsState copyWith({
    LoadStatus? status,
    List<AdminReportModel>? reports,
    AdminReportStatus? tab,
    String? Function()? busyId,
  }) => AdminReportsState(
    status: status ?? this.status,
    reports: reports ?? this.reports,
    tab: tab ?? this.tab,
    busyId: busyId != null ? busyId() : this.busyId,
  );

  @override
  List<Object?> get props => [status, reports, tab, busyId];
}

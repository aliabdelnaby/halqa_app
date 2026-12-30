import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../../moderation/model/support_report_model.dart';
import '../model/admin_support_request_model.dart';

/// حالة طلبات الدعم: كلها، والتبويب الظاهر، والطلب الذي يُحل الآن.
class AdminSupportState extends Equatable {
  const AdminSupportState({
    this.status = LoadStatus.loading,
    this.requests = const [],
    this.tab = SupportReportStatus.inReview,
    this.busyId,
  });

  final LoadStatus status;
  final List<AdminSupportRequestModel> requests;
  final SupportReportStatus tab;
  final String? busyId;

  List<AdminSupportRequestModel> get visible => [
    for (final r in requests)
      if (r.status == tab) r,
  ];

  int countOf(SupportReportStatus status) =>
      requests.where((r) => r.status == status).length;

  AdminSupportState copyWith({
    LoadStatus? status,
    List<AdminSupportRequestModel>? requests,
    SupportReportStatus? tab,
    String? Function()? busyId,
  }) => AdminSupportState(
    status: status ?? this.status,
    requests: requests ?? this.requests,
    tab: tab ?? this.tab,
    busyId: busyId != null ? busyId() : this.busyId,
  );

  @override
  List<Object?> get props => [status, requests, tab, busyId];
}

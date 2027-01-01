import 'package:equatable/equatable.dart';

import '../../moderation/model/support_report_model.dart';
import 'admin_report_model.dart';

/// مجاميع القوائم التي تُقرأ على صفحات: عدّادات التبويبات الفرعية وعدد
/// الطلاب في الرأس، لأن الصفحة الظاهرة لا تعرف المجموع.
class AdminListCountsModel extends Equatable {
  const AdminListCountsModel({
    this.students = 0,
    this.openReports = 0,
    this.closedReports = 0,
    this.supportInReview = 0,
    this.supportResolved = 0,
  });

  factory AdminListCountsModel.fromMap(Map<String, dynamic> map) =>
      AdminListCountsModel(
        students: map['students'] as int? ?? 0,
        openReports: map['open_reports'] as int? ?? 0,
        closedReports: map['closed_reports'] as int? ?? 0,
        supportInReview: map['support_in_review'] as int? ?? 0,
        supportResolved: map['support_resolved'] as int? ?? 0,
      );

  final int students;
  final int openReports;
  final int closedReports;
  final int supportInReview;
  final int supportResolved;

  int reports(AdminReportStatus status) => switch (status) {
    AdminReportStatus.open => openReports,
    AdminReportStatus.closed => closedReports,
  };

  int support(SupportReportStatus status) => switch (status) {
    SupportReportStatus.inReview => supportInReview,
    SupportReportStatus.resolved => supportResolved,
  };

  @override
  List<Object?> get props => [
    students,
    openReports,
    closedReports,
    supportInReview,
    supportResolved,
  ];
}

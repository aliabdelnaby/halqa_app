import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/admin_repository.dart';
import '../model/admin_report_model.dart';
import 'admin_reports_state.dart';

/// لوحة المدير لبلاغات الطلاب: التحميل، والتبويبان، وإغلاق البلاغ، وإيقاف
/// المُبلَّغ عنه أو إعادته. بعد كل إجراء تُعاد القائمة من المستودع حتى تتحدث
/// الأعداد وحالة الإيقاف في كل بلاغات الطالب نفسه.
class AdminReportsCubit extends Cubit<AdminReportsState> {
  AdminReportsCubit(this._repository) : super(const AdminReportsState());

  final AdminRepository _repository;

  /// [quiet] للسحب للتحديث: تبقى البيانات الظاهرة، وعند الفشل يرجع false.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    if (!keep) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final reports = await _repository.fetchReports();
      if (!isClosed) {
        emit(state.copyWith(status: LoadStatus.success, reports: reports));
      }
      return true;
    } catch (_) {
      if (!isClosed && !keep) emit(state.copyWith(status: LoadStatus.failure));
      return false;
    }
  }

  void selectTab(AdminReportStatus tab) => emit(state.copyWith(tab: tab));

  /// يرجع الإجراء الذي تم لتعرض الشاشة رسالته، أو null عند الفشل.
  Future<AdminReportAction?> closeReport(AdminReportModel report) => _run(
    report,
    AdminReportAction.closed,
    () => _repository.closeReport(report.id),
  );

  Future<AdminReportAction?> toggleSuspension(AdminReportModel report) {
    final suspend = !report.reportedSuspended;
    return _run(
      report,
      suspend ? AdminReportAction.suspended : AdminReportAction.unsuspended,
      () => _repository.setSuspended(report.reportedId!, suspended: suspend),
    );
  }

  Future<AdminReportAction?> _run(
    AdminReportModel report,
    AdminReportAction action,
    Future<void> Function() call,
  ) async {
    if (state.busyId != null) return null;
    emit(state.copyWith(busyId: () => report.id));
    try {
      await call();
      final reports = await _repository.fetchReports();
      if (!isClosed) {
        emit(state.copyWith(reports: reports, busyId: () => null));
      }
      return action;
    } catch (_) {
      if (!isClosed) emit(state.copyWith(busyId: () => null));
      return null;
    }
  }
}

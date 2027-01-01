import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../../../core/utils/paged_items.dart';
import '../data/admin_repository.dart';
import '../model/admin_report_model.dart';
import 'admin_reports_state.dart';

/// لوحة المدير لبلاغات الطلاب: التبويبان على صفحات، وإغلاق البلاغ، وإيقاف
/// المُبلَّغ عنه أو إعادته. بعد كل إجراء يُعاد ما حُمِّل من المستودع حتى
/// تتحدث الأعداد وحالة الإيقاف في كل بلاغات الطالب نفسه.
class AdminReportsCubit extends Cubit<AdminReportsState> {
  AdminReportsCubit(this._repository) : super(const AdminReportsState());

  final AdminRepository _repository;

  /// يزيد مع كل بداية جديدة، فتُهمل صفحة وصلت لتبويب سابق.
  int _generation = 0;

  Future<PageResult<AdminReportModel>> _fetch(int offset, int limit) =>
      _repository.fetchReports(state.tab, offset: offset, limit: limit);

  /// [quiet] للسحب للتحديث وبعد الإجراءات: تبقى البيانات الظاهرة بكل ما
  /// حُمِّل منها، وعند الفشل يرجع false.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    final generation = ++_generation;
    if (!keep) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final limit = keep ? state.page.reloadLimit : PageResult.size;
      final (page, counts) = await (
        _fetch(0, limit),
        _repository.fetchListCounts(),
      ).wait;
      if (!isClosed && generation == _generation) {
        emit(
          state.copyWith(
            status: LoadStatus.success,
            page: PagedItems.of(page),
            counts: counts,
          ),
        );
      }
      return true;
    } catch (_) {
      if (!isClosed && !keep && generation == _generation) {
        emit(state.copyWith(status: LoadStatus.failure));
      }
      return false;
    }
  }

  Future<void> loadMore() async {
    final page = state.page;
    if (!page.hasMore || page.loadingMore) return;
    final generation = _generation;
    emit(state.copyWith(page: page.startedMore));
    try {
      final next = await _fetch(page.items.length, PageResult.size);
      if (isClosed || generation != _generation) return;
      emit(state.copyWith(page: state.page.appended(next, (r) => r.id)));
    } catch (_) {
      if (!isClosed && generation == _generation) {
        emit(state.copyWith(page: state.page.failed));
      }
    }
  }

  /// يبقى الرأس والتبويبان ظاهرين، ويظهر التحميل مكان البلاغات.
  Future<void> selectTab(AdminReportStatus tab) async {
    if (tab == state.tab) return;
    final generation = ++_generation;
    emit(state.copyWith(tab: tab, page: const PagedItems.loading()));
    try {
      final page = await _fetch(0, PageResult.size);
      if (!isClosed && generation == _generation) {
        emit(state.copyWith(page: PagedItems.of(page)));
      }
    } catch (_) {
      if (!isClosed && generation == _generation) {
        emit(state.copyWith(page: state.page.failed));
      }
    }
  }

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
      await load(quiet: true);
      if (!isClosed) emit(state.copyWith(busyId: () => null));
      return action;
    } catch (_) {
      if (!isClosed) emit(state.copyWith(busyId: () => null));
      return null;
    }
  }
}

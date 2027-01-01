import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../../../core/utils/paged_items.dart';
import '../data/admin_repository.dart';
import '../model/admin_alert_model.dart';
import 'admin_alerts_state.dart';

/// «التنبيهات» عند المدير على صفحات: التحميل، وقراءة تنبيه عند فتحه، و«قراءة
/// الكل». القراءة تظهر فوراً، وتُطلق `AdminRepository.changes` فتختفي نقطة
/// الجرس.
class AdminAlertsCubit extends Cubit<AdminAlertsState> {
  AdminAlertsCubit(this._repository) : super(const AdminAlertsState());

  final AdminRepository _repository;

  /// يزيد مع كل إعادة تحميل، فتُهمل صفحة تالية طُلبت قبلها.
  int _generation = 0;

  /// [quiet] للسحب للتحديث: تبقى البيانات الظاهرة بكل ما حُمِّل منها، وعند
  /// الفشل يرجع false.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    final generation = ++_generation;
    if (!keep) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final page = await _repository.fetchAlerts(
        limit: keep ? state.page.reloadLimit : PageResult.size,
      );
      if (!isClosed && generation == _generation) {
        emit(
          state.copyWith(status: LoadStatus.success, page: PagedItems.of(page)),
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
      final next = await _repository.fetchAlerts(offset: page.items.length);
      if (isClosed || generation != _generation) return;
      emit(state.copyWith(page: state.page.appended(next, (a) => a.id)));
    } catch (_) {
      if (!isClosed && generation == _generation) {
        emit(state.copyWith(page: state.page.failed));
      }
    }
  }

  void _setAlerts(List<AdminAlertModel> alerts) =>
      emit(state.copyWith(page: state.page.withItems(alerts)));

  /// عند فتح التنبيه. الفشل لا يمنع فتح صفحته، فيبقى مقروءاً هنا فقط.
  Future<void> markRead(AdminAlertModel alert) async {
    if (alert.isRead) return;
    _setAlerts([
      for (final a in state.alerts) a.id == alert.id ? a.markRead() : a,
    ]);
    try {
      await _repository.markAlertRead(alert.id);
    } catch (_) {
      // تعود غير مقروءة مع التحميل التالي.
    }
  }

  /// يقرأ الكل على الخادم، حتى ما لم يُحمَّل بعد من الصفحات التالية.
  Future<void> markAllRead() async {
    if (!state.hasUnread) return;
    final before = state.alerts;
    _setAlerts([for (final a in before) a.markRead()]);
    try {
      await _repository.markAllAlertsRead();
    } catch (_) {
      if (!isClosed) _setAlerts(before);
    }
  }
}

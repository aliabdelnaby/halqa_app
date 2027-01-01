import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/admin_repository.dart';
import '../model/admin_alert_model.dart';
import 'admin_alerts_state.dart';

/// «التنبيهات» عند المدير: التحميل، وقراءة تنبيه عند فتحه، و«قراءة الكل».
/// القراءة تظهر فوراً، وتُطلق `AdminRepository.changes` فتختفي نقطة الجرس.
class AdminAlertsCubit extends Cubit<AdminAlertsState> {
  AdminAlertsCubit(this._repository) : super(const AdminAlertsState());

  final AdminRepository _repository;

  /// [quiet] للسحب للتحديث: تبقى البيانات الظاهرة، وعند الفشل يرجع false.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    if (!keep) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final alerts = await _repository.fetchAlerts();
      if (!isClosed) {
        emit(state.copyWith(status: LoadStatus.success, alerts: alerts));
      }
      return true;
    } catch (_) {
      if (!isClosed && !keep) emit(state.copyWith(status: LoadStatus.failure));
      return false;
    }
  }

  /// عند فتح التنبيه. الفشل لا يمنع فتح صفحته، فيبقى مقروءاً هنا فقط.
  Future<void> markRead(AdminAlertModel alert) async {
    if (alert.isRead) return;
    emit(
      state.copyWith(
        alerts: [
          for (final a in state.alerts) a.id == alert.id ? a.markRead() : a,
        ],
      ),
    );
    try {
      await _repository.markAlertRead(alert.id);
    } catch (_) {
      // تعود غير مقروءة مع التحميل التالي.
    }
  }

  Future<void> markAllRead() async {
    if (!state.hasUnread) return;
    final before = state.alerts;
    emit(state.copyWith(alerts: [for (final a in before) a.markRead()]));
    try {
      await _repository.markAllAlertsRead();
    } catch (_) {
      if (!isClosed) emit(state.copyWith(alerts: before));
    }
  }
}

import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/admin_repository.dart';
import '../model/admin_overview_model.dart';

/// أرقام `admin_overview` لما يتحدث فوق التبويبات: عدّاد تبويب «البلاغات»
/// (`awaitingReview`: البلاغات المفتوحة وطلبات الدعم والمهارات)، ونقطة جرس
/// التنبيهات في الرئيسية (`unreadAlerts`).
/// يتحدث بعد كل إغلاق أو حل من `AdminRepository.changes`، وبالفحص الدوري
/// من `AdminPendingRefresher` لما يصل من الطلاب.
class AdminPendingCubit extends Cubit<AdminOverviewModel> {
  AdminPendingCubit(this._admin) : super(const AdminOverviewModel()) {
    _subscription = _admin.changes.listen((_) => refresh());
  }

  final AdminRepository _admin;
  late final StreamSubscription<void> _subscription;
  bool _loading = false;

  /// عند الفشل تبقى الأرقام السابقة، فلا يختفي العدّاد بانقطاع مؤقت.
  Future<void> refresh() async {
    if (_loading) return;
    _loading = true;
    try {
      final overview = await _admin.fetchOverview();
      if (!isClosed) emit(overview);
    } catch (_) {
      // نتجاهل: المحاولة التالية بعد دقيقة.
    } finally {
      _loading = false;
    }
  }

  @override
  Future<void> close() async {
    await _subscription.cancel();
    return super.close();
  }
}

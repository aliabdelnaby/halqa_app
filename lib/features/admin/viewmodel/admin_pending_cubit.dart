import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/admin_repository.dart';

/// عدّاد تبويب «البلاغات»: البلاغات المفتوحة وطلبات الدعم قيد المراجعة
/// والمهارات المكتوبة التي لم تُراجع.
/// يتحدث بعد كل إغلاق أو حل من `AdminRepository.changes`، وبالفحص الدوري
/// من `AdminPendingRefresher` لما يصل من الطلاب.
class AdminPendingCubit extends Cubit<int> {
  AdminPendingCubit(this._admin) : super(0) {
    _subscription = _admin.changes.listen((_) => refresh());
  }

  final AdminRepository _admin;
  late final StreamSubscription<void> _subscription;
  bool _loading = false;

  /// عند الفشل يبقى العدد السابق، فلا يختفي العدّاد بانقطاع مؤقت.
  Future<void> refresh() async {
    if (_loading) return;
    _loading = true;
    try {
      final overview = await _admin.fetchOverview();
      if (!isClosed) emit(overview.awaitingReview);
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

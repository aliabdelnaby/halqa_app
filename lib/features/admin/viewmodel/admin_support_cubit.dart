import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../../moderation/model/support_report_model.dart';
import '../data/admin_repository.dart';
import '../model/admin_support_request_model.dart';
import 'admin_support_state.dart';

/// طلبات «تواصل مع فريق الدعم» عند المدير: التحميل، والتبويبان، و«تم الحل».
class AdminSupportCubit extends Cubit<AdminSupportState> {
  AdminSupportCubit(this._repository) : super(const AdminSupportState());

  final AdminRepository _repository;

  /// [quiet] للسحب للتحديث: تبقى البيانات الظاهرة، وعند الفشل يرجع false.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    if (!keep) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final requests = await _repository.fetchSupportRequests();
      if (!isClosed) {
        emit(state.copyWith(status: LoadStatus.success, requests: requests));
      }
      return true;
    } catch (_) {
      if (!isClosed && !keep) emit(state.copyWith(status: LoadStatus.failure));
      return false;
    }
  }

  void selectTab(SupportReportStatus tab) => emit(state.copyWith(tab: tab));

  /// [reply] رد اختياري يراه صاحب الطلب. يرجع false عند الفشل لتعرض الشاشة
  /// رسالة.
  Future<bool> resolve(
    AdminSupportRequestModel request, {
    String? reply,
  }) async {
    if (state.busyId != null) return false;
    emit(state.copyWith(busyId: () => request.id));
    try {
      await _repository.resolveSupport(request.id, reply: reply);
      final requests = await _repository.fetchSupportRequests();
      if (!isClosed) {
        emit(state.copyWith(requests: requests, busyId: () => null));
      }
      return true;
    } catch (_) {
      if (!isClosed) emit(state.copyWith(busyId: () => null));
      return false;
    }
  }
}

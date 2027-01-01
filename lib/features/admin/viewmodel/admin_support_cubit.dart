import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../../../core/utils/paged_items.dart';
import '../../moderation/model/support_report_model.dart';
import '../data/admin_repository.dart';
import '../model/admin_support_request_model.dart';
import 'admin_support_state.dart';

/// طلبات «تواصل مع فريق الدعم» عند المدير: التبويبان على صفحات، و«تم الحل».
class AdminSupportCubit extends Cubit<AdminSupportState> {
  AdminSupportCubit(this._repository) : super(const AdminSupportState());

  final AdminRepository _repository;

  /// يزيد مع كل بداية جديدة، فتُهمل صفحة وصلت لتبويب سابق.
  int _generation = 0;

  Future<PageResult<AdminSupportRequestModel>> _fetch(int offset, int limit) =>
      _repository.fetchSupportRequests(state.tab, offset: offset, limit: limit);

  /// [quiet] للسحب للتحديث وبعد «تم الحل»: تبقى البيانات الظاهرة بكل ما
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

  /// يبقى الرأس والتبويبان ظاهرين، ويظهر التحميل مكان الطلبات.
  Future<void> selectTab(SupportReportStatus tab) async {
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
      await load(quiet: true);
      if (!isClosed) emit(state.copyWith(busyId: () => null));
      return true;
    } catch (_) {
      if (!isClosed) emit(state.copyWith(busyId: () => null));
      return false;
    }
  }
}

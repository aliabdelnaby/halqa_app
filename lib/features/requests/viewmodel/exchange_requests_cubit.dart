import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/exchange_requests_repository.dart';
import '../model/exchange_request_item_model.dart';
import '../model/rejection_reason_model.dart';
import 'exchange_requests_state.dart';

/// طلبات التبادل الواردة والمرسلة، والرد على الوارد وإلغاء المرسل.
class ExchangeRequestsCubit extends Cubit<ExchangeRequestsState> {
  ExchangeRequestsCubit(this._repository)
    : super(const ExchangeRequestsState());

  final ExchangeRequestsRepository _repository;

  /// [quiet] للسحب للتحديث: تبقى البيانات الظاهرة، وعند الفشل لا تُستبدل بصفحة
  /// الخطأ بل يرجع false لتعرض الشاشة رسالة.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    if (!keep) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final (incoming, sent) = await (
        _repository.fetchIncoming(),
        _repository.fetchSent(),
      ).wait;
      // قد يُغلق الطالب الصفحة قبل وصول البيانات.
      if (isClosed) return false;
      emit(
        state.copyWith(
          status: LoadStatus.success,
          incoming: incoming,
          sent: sent,
        ),
      );
      return true;
    } catch (_) {
      if (!isClosed && !keep) emit(state.copyWith(status: LoadStatus.failure));
      return false;
    }
  }

  void selectTab(RequestsTab tab) => emit(state.copyWith(tab: tab));

  Future<void> accept(String requestId) => _reply(
    requestId,
    () => _repository.acceptRequest(requestId),
    (r) => r.copyWith(status: RequestStatus.accepted),
    RequestReplyResult.accepted,
  );

  Future<void> reject(String requestId, RejectionReasonModel reason) {
    // السبب إجباري، و«سبب آخر» بلا نص لا يُقبل.
    if (!reason.isValid) return Future.value();
    final trimmed = RejectionReasonModel(
      reason: reason.reason,
      note: reason.reason == RejectionReason.other ? reason.note!.trim() : null,
    );
    return _reply(
      requestId,
      () => _repository.rejectRequest(requestId, trimmed),
      (r) => r.copyWith(status: RequestStatus.rejected, rejection: trimmed),
      RequestReplyResult.rejected,
    );
  }

  /// المرسل يلغي طلبه ما دام ينتظر الرد.
  Future<void> cancel(String requestId) => _reply(
    requestId,
    () => _repository.cancelRequest(requestId),
    (r) => r.copyWith(status: RequestStatus.cancelled),
    RequestReplyResult.cancelled,
    sent: true,
  );

  /// يرسل الرد على طلب ينتظر (وارد، أو مرسل عند الإلغاء)، ثم يحدّث بطاقته.
  Future<void> _reply(
    String requestId,
    Future<void> Function() send,
    ExchangeRequestItemModel Function(ExchangeRequestItemModel) update,
    RequestReplyResult result, {
    bool sent = false,
  }) async {
    final list = sent ? state.sent : state.incoming;
    final canReply =
        state.busyRequestId == null &&
        list.any((r) => r.id == requestId && r.status == RequestStatus.pending);
    if (!canReply) return;
    emit(
      state.copyWith(
        busyRequestId: () => requestId,
        replyResult: RequestReplyResult.none,
      ),
    );
    try {
      await send();
      if (isClosed) return;
      emit(
        state.copyWith(
          incoming: sent ? null : _updated(state.incoming, requestId, update),
          sent: sent ? _updated(state.sent, requestId, update) : null,
          busyRequestId: () => null,
          replyResult: result,
        ),
      );
    } on ExchangeConflictException {
      // القبول فقط يرفضه الخادم بتعارض؛ البطاقة تبقى منتظرة ليرفضها.
      if (isClosed) return;
      emit(
        state.copyWith(
          busyRequestId: () => null,
          replyResult: RequestReplyResult.conflict,
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(
        state.copyWith(
          busyRequestId: () => null,
          replyResult: RequestReplyResult.failed,
        ),
      );
    }
  }
}

List<ExchangeRequestItemModel> _updated(
  List<ExchangeRequestItemModel> list,
  String id,
  ExchangeRequestItemModel Function(ExchangeRequestItemModel) update,
) => [for (final r in list) r.id == id ? update(r) : r];

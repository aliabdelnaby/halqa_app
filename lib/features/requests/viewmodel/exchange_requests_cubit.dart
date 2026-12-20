import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/exchange_requests_repository.dart';
import '../model/exchange_request_item_model.dart';
import '../model/rejection_reason_model.dart';
import 'exchange_requests_state.dart';

/// طلبات التبادل الواردة والمرسلة، والرد على الوارد منها.
class ExchangeRequestsCubit extends Cubit<ExchangeRequestsState> {
  ExchangeRequestsCubit(this._repository)
    : super(const ExchangeRequestsState());

  final ExchangeRequestsRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    try {
      final (incoming, sent) = await (
        _repository.fetchIncoming(),
        _repository.fetchSent(),
      ).wait;
      // قد يُغلق الطالب الصفحة قبل وصول البيانات.
      if (isClosed) return;
      emit(
        state.copyWith(
          status: LoadStatus.success,
          incoming: incoming,
          sent: sent,
        ),
      );
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.failure));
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

  /// يرسل الرد على طلب وارد ينتظر، ثم يحدّث بطاقته في القائمة.
  Future<void> _reply(
    String requestId,
    Future<void> Function() send,
    ExchangeRequestItemModel Function(ExchangeRequestItemModel) update,
    RequestReplyResult result,
  ) async {
    final canReply =
        state.busyRequestId == null &&
        state.incoming.any(
          (r) => r.id == requestId && r.status == RequestStatus.pending,
        );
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
          incoming: [
            for (final r in state.incoming) r.id == requestId ? update(r) : r,
          ],
          busyRequestId: () => null,
          replyResult: result,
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

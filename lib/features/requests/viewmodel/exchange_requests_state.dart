import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/exchange_request_item_model.dart';

/// تبويبا الصفحة بترتيبهما (الواردة أولاً).
enum RequestsTab { incoming, sent }

/// نتيجة آخر رد على طلب (أو إلغائه)، لعرض رسالة بعده.
enum RequestReplyResult {
  none,
  accepted,
  rejected,
  cancelled,
  failed,
  conflict,
}

class ExchangeRequestsState extends Equatable {
  const ExchangeRequestsState({
    this.status = LoadStatus.loading,
    this.tab = RequestsTab.incoming,
    this.incoming = const [],
    this.sent = const [],
    this.busyRequestId,
    this.replyResult = RequestReplyResult.none,
  });

  final LoadStatus status;
  final RequestsTab tab;
  final List<ExchangeRequestItemModel> incoming;
  final List<ExchangeRequestItemModel> sent;

  /// الطلب الذي يُرسل الرد عليه أو إلغاؤه الآن (أزراره معطّلة).
  final String? busyRequestId;
  final RequestReplyResult replyResult;

  /// عدد الواردة التي تنتظر رد الطالب (شارة التبويب).
  int get pendingIncomingCount =>
      incoming.where((r) => r.status == RequestStatus.pending).length;

  List<ExchangeRequestItemModel> get visible =>
      tab == RequestsTab.incoming ? incoming : sent;

  ExchangeRequestsState copyWith({
    LoadStatus? status,
    RequestsTab? tab,
    List<ExchangeRequestItemModel>? incoming,
    List<ExchangeRequestItemModel>? sent,
    String? Function()? busyRequestId,
    RequestReplyResult? replyResult,
  }) => ExchangeRequestsState(
    status: status ?? this.status,
    tab: tab ?? this.tab,
    incoming: incoming ?? this.incoming,
    sent: sent ?? this.sent,
    busyRequestId: busyRequestId == null ? this.busyRequestId : busyRequestId(),
    replyResult: replyResult ?? this.replyResult,
  );

  @override
  List<Object?> get props => [
    status,
    tab,
    incoming,
    sent,
    busyRequestId,
    replyResult,
  ];
}

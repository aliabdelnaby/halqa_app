import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/requests/data/mock_exchange_requests_repository.dart';
import 'package:halqa_app/features/requests/model/exchange_request_item_model.dart';
import 'package:halqa_app/features/requests/model/rejection_reason_model.dart';
import 'package:halqa_app/features/requests/viewmodel/exchange_requests_cubit.dart';
import 'package:halqa_app/features/requests/viewmodel/exchange_requests_state.dart';

/// يسجّل الردود، ويفشل عند الطلب.
class _RecordingRepository extends MockExchangeRequestsRepository {
  _RecordingRepository() : super(delay: Duration.zero);

  final accepted = <String>[];
  final rejected = <String, RejectionReasonModel>{};
  bool fail = false;

  @override
  Future<void> acceptRequest(String requestId) async {
    if (fail) throw StateError('offline');
    accepted.add(requestId);
  }

  @override
  Future<void> rejectRequest(
    String requestId,
    RejectionReasonModel reason,
  ) async {
    if (fail) throw StateError('offline');
    rejected[requestId] = reason;
  }
}

void main() {
  late _RecordingRepository repository;
  late ExchangeRequestsCubit cubit;

  setUp(() async {
    repository = _RecordingRepository();
    cubit = ExchangeRequestsCubit(repository);
    await cubit.load();
  });

  tearDown(() => cubit.close());

  RequestStatus statusOf(String id) =>
      cubit.state.incoming.firstWhere((r) => r.id == id).status;

  test('يحمّل الواردة والمرسلة، والعدّاد للواردة المنتظرة', () {
    expect(cubit.state.status, LoadStatus.success);
    expect(cubit.state.incoming, hasLength(2));
    expect(cubit.state.sent.map((r) => r.status), [
      RequestStatus.pending,
      RequestStatus.accepted,
      RequestStatus.rejected,
    ]);
    expect(cubit.state.pendingIncomingCount, 2);
    expect(cubit.state.visible, cubit.state.incoming);
    cubit.selectTab(RequestsTab.sent);
    expect(cubit.state.visible, cubit.state.sent);
  });

  test('القبول يغيّر الحالة وينقص العدّاد', () async {
    await cubit.accept('in-1');
    expect(repository.accepted, ['in-1']);
    expect(statusOf('in-1'), RequestStatus.accepted);
    expect(cubit.state.pendingIncomingCount, 1);
    expect(cubit.state.replyResult, RequestReplyResult.accepted);
    expect(cubit.state.busyRequestId, isNull);
    // لا رد ثانٍ على طلب تم الرد عليه.
    await cubit.accept('in-1');
    expect(repository.accepted, ['in-1']);
  });

  test('الرفض يحفظ السبب، و«سبب آخر» بلا نص لا يُقبل', () async {
    await cubit.reject(
      'in-2',
      const RejectionReasonModel(reason: RejectionReason.other, note: '  '),
    );
    expect(repository.rejected, isEmpty);
    expect(statusOf('in-2'), RequestStatus.pending);

    await cubit.reject(
      'in-2',
      const RejectionReasonModel(
        reason: RejectionReason.other,
        note: '  عندي اختبارات  ',
      ),
    );
    final saved = cubit.state.incoming.firstWhere((r) => r.id == 'in-2');
    expect(saved.status, RequestStatus.rejected);
    expect(saved.rejection?.note, 'عندي اختبارات');
    expect(repository.rejected['in-2']?.note, 'عندي اختبارات');
  });

  test('السبب الجاهز لا يحمل نصاً', () async {
    await cubit.reject(
      'in-1',
      const RejectionReasonModel(
        reason: RejectionReason.scheduleNotSuitable,
        note: 'نص بقي من «سبب آخر»',
      ),
    );
    expect(repository.rejected['in-1']?.note, isNull);
  });

  test('فشل الرد يبقي الطلب منتظراً', () async {
    repository.fail = true;
    await cubit.accept('in-1');
    expect(statusOf('in-1'), RequestStatus.pending);
    expect(cubit.state.replyResult, RequestReplyResult.failed);
    expect(cubit.state.busyRequestId, isNull);
  });

  test('إغلاق الصفحة أثناء الرد لا يرمي خطأً', () async {
    final pending = cubit.accept('in-1');
    await cubit.close();
    await expectLater(pending, completes);
  });
}

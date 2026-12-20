import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/requests/data/exchange_requests_repository.dart';
import 'package:halqa_app/features/requests/data/mock_exchange_requests_repository.dart';
import 'package:halqa_app/features/requests/model/exchange_request_model.dart';
import 'package:halqa_app/features/requests/model/exchange_request_options_model.dart';
import 'package:halqa_app/features/requests/viewmodel/exchange_request_cubit.dart';
import 'package:halqa_app/features/requests/viewmodel/exchange_request_state.dart';

/// يحفظ آخر طلب مرسل حتى نتحقق من محتواه.
class _RecordingRepository implements ExchangeRequestsRepository {
  final _mock = const MockExchangeRequestsRepository(delay: Duration.zero);
  ExchangeRequestModel? sent;

  @override
  Future<ExchangeRequestOptionsModel> fetchOptions(String peerId) =>
      _mock.fetchOptions(peerId);

  @override
  Future<void> sendRequest(ExchangeRequestModel request) async =>
      sent = request;
}

void main() {
  // الساعة الثالثة عصراً يوم 20 ديسمبر.
  final now = DateTime(2026, 12, 20, 15);
  late _RecordingRepository repository;
  late ExchangeRequestCubit cubit;

  setUp(() async {
    repository = _RecordingRepository();
    cubit = ExchangeRequestCubit(repository, 'mock-1', now: () => now);
    await cubit.load();
  });

  tearDown(() => cubit.close());

  test('يحمّل الخيارات ويختار أول مهارة من كل جهة', () {
    final options = cubit.state.options!;
    expect(cubit.state.status, LoadStatus.success);
    expect(options.peer.firstName, 'فهد');
    expect(options.teachOptions.map((s) => s.title), [
      'العلوم',
      'برمجة Python',
    ]);
    expect(options.learnOptions.map((s) => s.title), [
      'التصميم',
      'الخط العربي',
    ]);
    expect(cubit.state.teachSkill, 'العلوم');
    expect(cubit.state.learnSkill, 'التصميم');
    expect(cubit.state.canSubmit, isFalse);
  });

  test('مدى التقويم من اليوم حتى 30 يوماً', () {
    expect(cubit.firstDate, DateTime(2026, 12, 20));
    expect(cubit.lastDate, DateTime(2027, 1, 19));
  });

  test('وقت مضى اليوم يمنع الإرسال، ووقت لاحق يسمح به', () {
    cubit.selectDate(DateTime(2026, 12, 20));
    cubit.selectStartMinutes(10 * 60);
    expect(cubit.state.isTimeInPast, isTrue);
    expect(cubit.state.canSubmit, isFalse);

    cubit.selectStartMinutes(18 * 60);
    expect(cubit.state.isTimeInPast, isFalse);
    expect(cubit.state.canSubmit, isTrue);

    // اليوم التالي يجعل أي وقت مقبولاً.
    cubit.selectStartMinutes(9 * 60);
    cubit.selectDate(DateTime(2026, 12, 21));
    expect(cubit.state.canSubmit, isTrue);
  });

  test('الإرسال يحمل الاختيارات والموعد والرسالة المقصوصة', () async {
    cubit
      ..selectTeachSkill('برمجة Python')
      ..selectLearnSkill('الخط العربي')
      ..selectDate(DateTime(2026, 12, 22))
      ..selectStartMinutes(16 * 60 + 30)
      ..updateMessage('  مرحباً  ');
    await cubit.submit();

    expect(cubit.state.submitStatus, SubmitStatus.success);
    expect(
      repository.sent,
      ExchangeRequestModel(
        peerId: 'mock-1',
        teachSkill: 'برمجة Python',
        learnSkill: 'الخط العربي',
        startsAt: DateTime(2026, 12, 22, 16, 30),
        message: 'مرحباً',
      ),
    );
    expect(repository.sent!.toMap()['duration_minutes'], 60);
  });

  test('رسالة فارغة لا تُرسل، والإرسال بلا موعد لا يحدث', () async {
    await cubit.submit();
    expect(repository.sent, isNull);

    cubit
      ..selectDate(DateTime(2026, 12, 21))
      ..selectStartMinutes(8 * 60)
      ..updateMessage('   ');
    await cubit.submit();
    expect(repository.sent?.message, isNull);
  });

  test('زميل غير موجود يعرض الخطأ', () async {
    final missing = ExchangeRequestCubit(repository, 'missing');
    addTearDown(missing.close);
    await missing.load();
    expect(missing.state.status, LoadStatus.failure);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/requests/data/mock_exchange_requests_repository.dart';
import 'package:halqa_app/features/requests/model/exchange_request_model.dart';
import 'package:halqa_app/features/requests/viewmodel/exchange_request_cubit.dart';
import 'package:halqa_app/features/requests/viewmodel/exchange_request_state.dart';

/// يحفظ آخر طلب مرسل حتى نتحقق من محتواه.
class _RecordingRepository extends MockExchangeRequestsRepository {
  _RecordingRepository() : super(delay: Duration.zero);

  ExchangeRequestModel? sent;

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
      'برمجة Python',
      'الفيزياء',
      'مهارات الإلقاء',
    ]);
    expect(options.learnOptions.map((s) => s.title), [
      'التصميم',
      'الخط العربي',
    ]);
    expect(cubit.state.teachSkill, 'برمجة Python');
    expect(cubit.state.learnSkill, 'التصميم');
    expect(cubit.state.canSubmit, isFalse);
  });

  test('مدى التقويم من اليوم حتى 30 يوماً', () {
    expect(cubit.firstDate, DateTime(2026, 12, 20));
    expect(cubit.lastDate, DateTime(2027, 1, 19));
  });

  test('وقت مضى اليوم يمنع الإرسال، ووقت لاحق يسمح به', () {
    cubit.updateGoals(['قوانين نيوتن']);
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
      ..updateGoals(['  قوانين نيوتن ', '', 'مبادئ الخط الكوفي'])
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
        goals: const ['قوانين نيوتن', 'مبادئ الخط الكوفي'],
        message: 'مرحباً',
      ),
    );
    expect(repository.sent!.toMap()['duration_minutes'], 60);
  });

  test('الأهداف إلزامية: لا إرسال بلا هدف مكتوب', () async {
    cubit
      ..selectDate(DateTime(2026, 12, 21))
      ..selectStartMinutes(8 * 60)
      ..updateGoals(['   ']);
    expect(cubit.state.canSubmit, isFalse);
    await cubit.submit();
    expect(repository.sent, isNull);

    cubit.updateGoals(['', 'هدف']);
    expect(cubit.state.canSubmit, isTrue);
  });

  test('رقم أو رابط في الأهداف أو الرسالة يمنع الإرسال', () async {
    cubit
      ..selectDate(DateTime(2026, 12, 21))
      ..selectStartMinutes(8 * 60)
      ..updateGoals(['هدف', 'me@mail.com']);
    expect(cubit.state.contactGoalIndexes, {1});
    expect(cubit.state.canSubmit, isFalse);

    cubit
      ..updateGoals(['هدف'])
      ..updateMessage('واتساب 055 123 4567');
    expect(cubit.state.messageHasContact, isTrue);
    await cubit.submit();
    expect(repository.sent, isNull);

    cubit.updateMessage('أهلًا');
    expect(cubit.state.canSubmit, isTrue);
  });

  test('رسالة فارغة لا تُرسل، والإرسال بلا موعد لا يحدث', () async {
    await cubit.submit();
    expect(repository.sent, isNull);

    cubit
      ..selectDate(DateTime(2026, 12, 21))
      ..selectStartMinutes(8 * 60)
      ..updateGoals(['هدف'])
      ..updateMessage('   ');
    await cubit.submit();
    expect(repository.sent, isNotNull);
    expect(repository.sent!.message, isNull);
  });

  test('زميل غير موجود يعرض الخطأ', () async {
    final missing = ExchangeRequestCubit(repository, 'missing');
    addTearDown(missing.close);
    await missing.load();
    expect(missing.state.status, LoadStatus.failure);
  });
}

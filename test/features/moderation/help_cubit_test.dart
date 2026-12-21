import 'package:flutter_test/flutter_test.dart';

import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/moderation/data/mock_help_repository.dart';
import 'package:halqa_app/features/moderation/model/help_faq.dart';
import 'package:halqa_app/features/moderation/model/support_report_model.dart';
import 'package:halqa_app/features/moderation/viewmodel/help_cubit.dart';
import 'package:halqa_app/features/moderation/viewmodel/help_state.dart';

/// مستودع يفشل في الإرسال فقط.
class _FailingSubmit extends MockHelpRepository {
  _FailingSubmit() : super(delay: Duration.zero);

  @override
  Future<SupportReportModel> submitRequest({
    required SupportRequestType type,
    required String subject,
    required String details,
  }) async => throw Exception();
}

void main() {
  test('load brings the six questions and the two mock reports', () async {
    final cubit = HelpCubit(MockHelpRepository(delay: Duration.zero));
    await cubit.load();
    expect(cubit.state.status, LoadStatus.success);
    expect(cubit.state.faqs, HelpFaq.values);
    expect(cubit.state.reports.map((r) => r.status), [
      SupportReportStatus.inReview,
      SupportReportStatus.resolved,
    ]);
  });

  test('submit trims, puts the report first and persists it', () async {
    final repository = MockHelpRepository(delay: Duration.zero);
    final cubit = HelpCubit(repository);
    await cubit.load();
    final ok = await cubit.submit(
      type: SupportRequestType.inquiry,
      subject: '  سؤال  ',
      details: ' تفاصيل ',
    );
    expect(ok, isTrue);
    expect(cubit.state.formStatus, SupportFormStatus.sent);
    final first = cubit.state.reports.first;
    expect(first.subject, 'سؤال');
    expect(first.details, 'تفاصيل');
    expect(first.status, SupportReportStatus.inReview);
    expect((await repository.fetchMyReports()).first.id, first.id);

    cubit.newRequest();
    expect(cubit.state.formStatus, SupportFormStatus.editing);
    expect(cubit.state.formVersion, 1);
  });

  test('failed submit keeps the form editable', () async {
    final cubit = HelpCubit(_FailingSubmit());
    await cubit.load();
    final ok = await cubit.submit(
      type: SupportRequestType.inquiry,
      subject: 'a',
      details: 'b',
    );
    expect(ok, isFalse);
    expect(cubit.state.formStatus, SupportFormStatus.editing);
    expect(cubit.state.reports, hasLength(2));
  });

  test('report map round trip', () {
    final report = SupportReportModel(
      id: 'x',
      type: SupportRequestType.reportStudent,
      subject: 's',
      details: 'd',
      status: SupportReportStatus.resolved,
      createdAt: DateTime(2026, 1, 2, 3, 4),
    );
    expect(SupportReportModel.fromMap(report.toMap()), report);
  });
}

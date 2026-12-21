import '../model/blocked_student_model.dart';
import '../model/student_report_model.dart';
import 'mock_moderation_store.dart';
import 'moderation_repository.dart';

/// تنفيذ وهمي: البلاغ يُحفظ في الذاكرة فقط (لا مراجعة حقيقية بعد).
class MockModerationRepository implements ModerationRepository {
  const MockModerationRepository({
    required this.store,
    this.delay = const Duration(milliseconds: 400),
  });

  final MockModerationStore store;
  final Duration delay;

  @override
  Future<void> reportStudent(
    String studentId,
    StudentReportModel report,
  ) async {
    await Future<void>.delayed(delay);
    store.reports.add((studentId, report));
  }

  @override
  Future<void> blockStudent(BlockedStudentModel student) async {
    await Future<void>.delayed(delay);
    store.block(student);
  }

  @override
  Future<void> unblockStudent(String studentId) async {
    await Future<void>.delayed(delay);
    store.unblock(studentId);
  }

  @override
  Future<List<BlockedStudentModel>> fetchBlocked() async {
    await Future<void>.delayed(delay);
    return store.blocked;
  }
}

import '../model/blocked_student_model.dart';
import '../model/student_report_model.dart';

/// البلاغات والحظر. المحظور يختفي من التطابقات والرئيسية حتى يُلغى حظره.
abstract interface class ModerationRepository {
  Future<void> reportStudent(String studentId, StudentReportModel report);

  Future<void> blockStudent(BlockedStudentModel student);

  Future<void> unblockStudent(String studentId);

  /// الأحدث حظراً أولاً.
  Future<List<BlockedStudentModel>> fetchBlocked();
}

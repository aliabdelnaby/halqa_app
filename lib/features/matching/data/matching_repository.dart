import '../model/match_overview_model.dart';
import '../model/student_public_profile_model.dart';

/// اقتراحات التبادل للطالب الحالي، والملفات العامة لزملائه.
abstract interface class MatchingRepository {
  Future<MatchOverviewModel> fetchOverview();

  /// الملف العام لطالب. يرمي خطأً إن لم يوجد الطالب أو لم يعد متاحاً.
  Future<StudentPublicProfileModel> fetchStudentProfile(String studentId);
}

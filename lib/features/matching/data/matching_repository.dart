import '../model/match_details_model.dart';
import '../model/match_overview_model.dart';
import '../model/student_public_profile_model.dart';

/// اقتراحات التبادل للطالب الحالي، والملفات العامة لزملائه.
abstract interface class MatchingRepository {
  Future<MatchOverviewModel> fetchOverview();

  /// تفاصيل تطابق واحد. يرمي خطأً إن لم يعد الطالب متاحاً (أو حُظر).
  Future<MatchDetailsModel> fetchMatchDetails(String studentId);

  /// الملف العام لطالب. يرمي خطأً إن لم يوجد الطالب أو لم يعد متاحاً.
  Future<StudentPublicProfileModel> fetchStudentProfile(String studentId);

  /// يُطلق عند تغيّر قائمة المقترحين (مثل الحظر وإلغائه) لإعادة التحميل.
  Stream<void> get changes;
}

import '../model/achievements_model.dart';

/// مصدر إنجازات الطالب الحالي، وحفظ هدفه الشهري.
abstract interface class AchievementsRepository {
  Future<AchievementsModel> fetchAchievements();

  /// null يزيل الهدف.
  Future<void> updateMonthlyGoal(int? goal);

  /// يُطلق بعد اكتمال تبادل جديد فيعيد تبويب إنجازاتي التحميل.
  Stream<void> get changes;
}

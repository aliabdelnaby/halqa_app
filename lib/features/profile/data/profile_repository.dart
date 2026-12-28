import '../model/profile_edit_model.dart';
import '../model/student_account_model.dart';
import '../model/weekly_availability_model.dart';

/// بيانات حساب الطالب الحالي.
abstract interface class ProfileRepository {
  Future<StudentAccountModel> fetchCurrentAccount();

  /// يحفظ البيانات العامة. يرمي UsernameTakenException إن كان اسم المستخدم
  /// لطالب آخر.
  Future<void> updateProfile(ProfileEditModel profile);

  /// يُطلق بعد كل تعديل على الحساب (البيانات العامة أو المهارات) فيعيد من
  /// يعرضه التحميل.
  Stream<void> get changes;

  /// الأوقات المتاحة أسبوعياً (إكمال الملف).
  Future<WeeklyAvailabilityModel> fetchAvailability();

  /// يحفظ الأوقات كاملة بعد كل اختيار، فلا زر حفظ في الصفحة.
  Future<void> updateAvailability(WeeklyAvailabilityModel availability);
}

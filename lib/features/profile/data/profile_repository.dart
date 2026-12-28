import '../model/profile_edit_model.dart';
import '../model/student_account_model.dart';

/// بيانات حساب الطالب الحالي.
abstract interface class ProfileRepository {
  Future<StudentAccountModel> fetchCurrentAccount();

  /// يحفظ البيانات العامة. يرمي UsernameTakenException إن كان اسم المستخدم
  /// لطالب آخر.
  Future<void> updateProfile(ProfileEditModel profile);

  /// يُطلق بعد كل تعديل على الحساب فيعيد من يعرضه التحميل.
  Stream<void> get changes;
}

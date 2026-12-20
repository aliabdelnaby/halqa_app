import '../model/student_account_model.dart';

/// بيانات حساب الطالب الحالي.
abstract interface class ProfileRepository {
  Future<StudentAccountModel> fetchCurrentAccount();
}

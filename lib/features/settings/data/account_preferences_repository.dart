import '../model/account_preferences_model.dart';

/// تفضيلات الإشعارات والخصوصية للطالب، محفوظة مع الحساب.
abstract interface class AccountPreferencesRepository {
  Future<AccountPreferencesModel> fetch();

  Future<void> save(AccountPreferencesModel preferences);
}

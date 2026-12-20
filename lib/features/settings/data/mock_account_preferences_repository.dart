import '../model/account_preferences_model.dart';
import 'account_preferences_repository.dart';

/// تفضيلات وهمية في الذاكرة (كلها مفعّلة كما في التصميم).
class MockAccountPreferencesRepository implements AccountPreferencesRepository {
  MockAccountPreferencesRepository({
    this.delay = const Duration(milliseconds: 300),
  });

  final Duration delay;
  AccountPreferencesModel _stored = const AccountPreferencesModel();

  @override
  Future<AccountPreferencesModel> fetch() async {
    await Future<void>.delayed(delay);
    return _stored;
  }

  @override
  Future<void> save(AccountPreferencesModel preferences) async {
    await Future<void>.delayed(delay);
    _stored = preferences;
  }
}

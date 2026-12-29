import 'package:supabase_flutter/supabase_flutter.dart';

import '../model/account_preferences_model.dart';
import 'account_preferences_repository.dart';

/// تفضيلات الإشعارات والخصوصية في أعمدة ملف الطالب في `profiles`.
/// الخادم يحترمها: لا يكتب إشعاراً من نوع مغلق، ولا يُظهر في التطابق من
/// أغلق «الظهور في التطابقات».
class SupabaseAccountPreferencesRepository
    implements AccountPreferencesRepository {
  SupabaseAccountPreferencesRepository(this._client);

  final SupabaseClient _client;

  String get _uid => _client.auth.currentUser!.id;

  @override
  Future<AccountPreferencesModel> fetch() async {
    final row = await _client
        .from('profiles')
        .select(
          'notify_matches, notify_requests, notify_sessions, show_in_matching',
        )
        .eq('id', _uid)
        .single();
    return AccountPreferencesModel.fromMap(row);
  }

  @override
  Future<void> save(AccountPreferencesModel preferences) async {
    await _client.from('profiles').update(preferences.toMap()).eq('id', _uid);
  }
}

import 'package:supabase_flutter/supabase_flutter.dart';

import '../model/achievements_model.dart';
import 'achievements_repository.dart';

/// إنجازاتي من دالة `my_achievements` (السجل والأوسمة والتقييم والهدف محسوبة
/// على الخادم)، والهدف الشهري عمود `monthly_goal` في ملف الطالب.
class SupabaseAchievementsRepository implements AchievementsRepository {
  SupabaseAchievementsRepository(this._client, {Stream<void>? sessionChanges})
    : _changes = sessionChanges ?? const Stream.empty();

  final SupabaseClient _client;

  /// تغيّر الجلسات (التقييم أو الإلغاء) يعيد تحميل الإنجازات.
  final Stream<void> _changes;

  @override
  Stream<void> get changes => _changes;

  @override
  Future<AchievementsModel> fetchAchievements() async {
    final map = await _client.rpc<Map<String, dynamic>>('my_achievements');
    return AchievementsModel.fromMap(map);
  }

  @override
  Future<void> updateMonthlyGoal(int? goal) async {
    await _client
        .from('profiles')
        .update({'monthly_goal': goal})
        .eq('id', _client.auth.currentUser!.id);
  }
}

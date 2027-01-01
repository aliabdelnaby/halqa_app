import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/utils/paged_items.dart';
import '../model/notification_model.dart';
import '../model/notifications_signal_model.dart';
import 'notifications_repository.dart';

/// إشعارات الطالب من جدول `notifications` (يكتبها الخادم وحده من دواله
/// ومشغلاته). تفاصيل كل نوع في عمود `payload` بمفاتيح `NotificationModel`،
/// والطالب لا يغيّر إلا `is_read`.
class SupabaseNotificationsRepository implements NotificationsRepository {
  SupabaseNotificationsRepository(this._client);

  final SupabaseClient _client;

  /// ما تراقبه نقطة الجرس: آخر 100 إشعار تكفي، فغير المقروء أقدم منها نادر.
  static const int _signalLimit = 100;

  /// الأحدث أولاً صفحةً بعد صفحة، بعنصر زائد يعني أن بعدها صفحة أخرى.
  @override
  Future<PageResult<NotificationModel>> fetchNotifications({
    int offset = 0,
    int limit = PageResult.size,
  }) async {
    final rows = await _client
        .from('notifications')
        .select('id, type, target_id, payload, is_read, created_at')
        .order('created_at', ascending: false)
        .order('id')
        // range يشمل طرفيه، فيرجع limit + 1.
        .range(offset, offset + limit);
    return PageResult.fromRows([
      for (final row in rows) _notification(row),
    ], limit);
  }

  /// الأوقات تصل بتوقيت UTC، والواجهة تعرضها بتوقيت الجهاز.
  static String? _local(Object? at) => switch (at) {
    final String value => DateTime.parse(value).toLocal().toIso8601String(),
    _ => null,
  };

  static NotificationModel _notification(Map<String, dynamic> row) {
    final payload = row['payload'] as Map<String, dynamic>? ?? const {};
    return NotificationModel.fromMap({
      ...payload,
      'id': row['id'],
      'type': row['type'],
      'target_id': row['target_id'],
      'is_read': row['is_read'],
      'created_at': _local(row['created_at']),
      'session_at': _local(payload['session_at']),
    });
  }

  @override
  Future<void> markRead(String id) async {
    await _client.from('notifications').update({'is_read': true}).eq('id', id);
  }

  @override
  Future<void> markAllRead() async {
    await _client
        .from('notifications')
        .update({'is_read': true})
        .eq('recipient_id', _client.auth.currentUser!.id)
        .eq('is_read', false);
  }

  // Realtime على الجدول يعيد كل صفوف الطالب بعد كل تغيير، فيكفي فحصها.
  // يكفي آخر [_signalLimit].
  @override
  Stream<NotificationsSignalModel> watchSignal() => _client
      .from('notifications')
      .stream(primaryKey: ['id'])
      .eq('recipient_id', _client.auth.currentUser!.id)
      .order('created_at', ascending: false)
      .limit(_signalLimit)
      .map(
        (rows) => NotificationsSignalModel(
          hasUnread: rows.any((row) => row['is_read'] == false),
          latestId: rows.isEmpty ? null : rows.first['id'] as String,
        ),
      );
}

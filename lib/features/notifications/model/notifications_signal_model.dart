import 'package:equatable/equatable.dart';

/// حال الإشعارات لحظياً: هل فيها غير مقروء (لنقطة الجرس)، ومعرّف أحدثها
/// (فتغيّره يعني وصول إشعار جديد، فيُعاد تحميل الحساب وعدّاداته).
class NotificationsSignalModel extends Equatable {
  const NotificationsSignalModel({required this.hasUnread, this.latestId});

  final bool hasUnread;

  /// null بلا إشعارات.
  final String? latestId;

  @override
  List<Object?> get props => [hasUnread, latestId];
}

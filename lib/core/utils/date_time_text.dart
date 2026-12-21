import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import 'l10n_extension.dart';

/// تنسيق التواريخ والأوقات بلغة التطبيق، في مكان واحد لكل الشاشات.
extension DateTimeTextX on BuildContext {
  String get _locale => Localizations.localeOf(this).toLanguageTag();

  /// «20 ديسمبر 2026».
  String longDate(DateTime date) => DateFormat.yMMMMd(_locale).format(date);

  /// «10 ديسمبر» (سجل الإنجازات).
  String dayMonth(DateTime date) => DateFormat.MMMMd(_locale).format(date);

  /// «الأربعاء».
  String weekday(DateTime date) => DateFormat.EEEE(_locale).format(date);

  /// «5:00 م» حسب إعداد الساعة في الجهاز.
  String timeOfDay(DateTime date) => TimeOfDay.fromDateTime(date).format(this);

  /// وقت نسبي من [now]: «الآن»، «منذ 10 دقائق»، «أمس • 4:15 م»،
  /// «قبل يومين»، «قبل أسبوعين» (الإشعارات والبلاغات).
  String timeAgo(DateTime at, DateTime now) {
    final l10n = this.l10n;
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(at.year, at.month, at.day);
    // فرق الأيام بالتقويم (بالساعات بعد التقريب حتى لا يربكه التوقيت الصيفي).
    final days = (today.difference(day).inHours / 24).round();
    final elapsed = now.difference(at);
    if (days <= 0) {
      if (elapsed.inMinutes < 1) return l10n.notificationJustNow;
      if (elapsed.inHours < 1) {
        return l10n.notificationMinutesAgo(elapsed.inMinutes);
      }
      return l10n.notificationHoursAgo(elapsed.inHours);
    }
    if (days == 1) return l10n.notificationYesterdayAt(timeOfDay(at));
    if (days < 7) return l10n.notificationDaysAgo(days);
    return l10n.notificationWeeksAgo(days ~/ 7);
  }
}

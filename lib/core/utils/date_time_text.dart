import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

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
}

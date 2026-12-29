/// يمنع مشاركة وسائل التواصل في الشات (الجلسات داخل المنصة فقط): الروابط،
/// والبريد، وأرقام الجوال. القاعدة نفسها في مشغّل `block_contact_info` على
/// الخادم، وهنا لتنبيه فوري يُبقي النص في الحقل.
abstract final class ChatContactFilter {
  // رابط بـ http أو www، أو نطاق شائع مثل example.com أو wa.me.
  static final _link = RegExp(
    r'(https?://|www\.|\b[a-z0-9-]+\.(com|net|org|me|io|sa|app|ly|gg|co|info|link)\b)',
    caseSensitive: false,
  );
  static final _email = RegExp(
    r'[^\s@]+@[^\s@]+\.[a-z]{2,}',
    caseSensitive: false,
  );

  // الفواصل التي تُكتب بين أرقام الجوال.
  static final _separators = RegExp(r'[\s\-.()+]');

  /// أقل عدد أرقام متتالية يُعد رقم جوال (السعودي 9 أو 10)، فلا تُمنع
  /// التواريخ والأرقام القصيرة في الدروس.
  static const int minPhoneDigits = 9;
  static final _phone = RegExp('[0-9]{$minPhoneDigits,}');

  static bool hasContactInfo(String text) {
    if (_link.hasMatch(text) || _email.hasMatch(text)) return true;
    return _phone.hasMatch(_westernDigits(text).replaceAll(_separators, ''));
  }

  // الأرقام العربية والفارسية تُكتب أيضاً لتجاوز المنع.
  static String _westernDigits(String text) {
    final buffer = StringBuffer();
    for (final rune in text.runes) {
      buffer.writeCharCode(switch (rune) {
        >= 0x0660 && <= 0x0669 => rune - 0x0660 + 0x30,
        >= 0x06F0 && <= 0x06F9 => rune - 0x06F0 + 0x30,
        _ => rune,
      });
    }
    return buffer.toString();
  }
}

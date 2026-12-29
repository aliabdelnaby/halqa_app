import 'package:flutter_test/flutter_test.dart';

import 'package:halqa_app/features/sessions/model/chat_contact_filter.dart';

void main() {
  group('يُمنع', () {
    for (final text in [
      '0551234567',
      'كلمني على 055 123 4567',
      '+966 55-123-4567',
      'رقمي ٠٥٥١٢٣٤٥٦٧',
      'رقمي ۰۵۵۱۲۳۴۵۶۷',
      'https://example.com',
      'ادخل www.youtube.com',
      'wa.me/966551234567',
      'حسابي instagram.com/ali',
      'ali@gmail.com',
    ]) {
      test(text, () => expect(ChatContactFilter.hasContactInfo(text), isTrue));
    }
  });

  group('يُسمح', () {
    for (final text in [
      'مرحبا، نبدأ بالمتغيرات؟',
      'حل التمرين 3 صفحة 45',
      'الجلسة يوم 2027-01-03 الساعة 4',
      'ناتج 12345678 × 2',
      'شاهدت node.js أمس',
      '@fahad_design شكراً',
    ]) {
      test(text, () => expect(ChatContactFilter.hasContactInfo(text), isFalse));
    }
  });
}

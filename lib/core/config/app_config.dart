/// إعدادات البيئة. القيم تُمرَّر عند التشغيل عبر --dart-define
/// (أو --dart-define-from-file=.env.json) ولا تُكتب في أي ملف مرفوع.
abstract final class AppConfig {
  static const String supabaseUrl = String.fromEnvironment('SUPABASE_URL');

  /// المفتاح العام (publishable) وحده. المفتاح السري لا يدخل التطبيق أبداً.
  static const String supabasePublishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
  );

  /// بلا مفاتيح يعمل التطبيق بالبيانات الوهمية (التطوير والاختبارات).
  static bool get hasSupabase =>
      supabaseUrl.isNotEmpty && supabasePublishableKey.isNotEmpty;
}

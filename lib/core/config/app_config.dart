/// إعدادات البيئة. القيم تُمرَّر عند التشغيل عبر --dart-define
/// ولا تُكتب في أي ملف.
abstract final class AppConfig {
  static const String supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
  );
}

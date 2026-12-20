/// شرط اسم المستخدم في التصميم: حروف إنجليزية وأرقام بلا مسافات.
/// نسمح بالشرطة السفلية لأنها في مثال التصميم (khaled_learn).
abstract final class UsernamePolicy {
  static const int minLength = 3;
  static const int maxLength = 20;

  static final _pattern = RegExp(r'^[A-Za-z0-9_]+$');

  static bool isValid(String username) =>
      username.length >= minLength &&
      username.length <= maxLength &&
      _pattern.hasMatch(username);
}

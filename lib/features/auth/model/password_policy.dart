/// شرط كلمة المرور في التصميم: 8 أحرف على الأقل، وتتضمن حروفاً وأرقاماً.
abstract final class PasswordPolicy {
  static const int minLength = 8;

  static final _letter = RegExp(r'\p{L}', unicode: true);
  static final _digit = RegExp(r'\p{Nd}', unicode: true);

  static bool isValid(String password) =>
      password.length >= minLength &&
      _letter.hasMatch(password) &&
      _digit.hasMatch(password);
}

import 'package:equatable/equatable.dart';

import 'country_dial_code_model.dart';

/// وسيلة التواصل الموثقة بالحساب: وسيلة واحدة، جوال أو بريد.
enum ContactChannel { phone, email }

/// الوسائل المفعّلة للتحقق والاستعادة. البريد وحده الآن (رمز OTP من Supabase
/// Auth بلا مزود رسائل)، والجوال يعود بإضافته هنا بعد اختيار مزود SMS.
/// مع وسيلة واحدة تُخفى تبويبات الاختيار.
const appContactChannels = [ContactChannel.email];

/// وجهة رمز التحقق (في التسجيل والاستعادة): الوسيلة، والرقم الكامل بمفتاح
/// الدولة أو البريد.
class ContactTargetModel extends Equatable {
  const ContactTargetModel({required this.channel, required this.destination});

  // عدد الأرقام أو الحروف الظاهرة في النسخة المخفية.
  static const int _visibleDigits = 3;
  static const String _dot = '•';

  final ContactChannel channel;
  final String destination;

  /// الوجهة مخفية جزئياً للعرض: «+966 ••••••890» أو «r•••@mail.com».
  String get masked {
    if (channel == ContactChannel.email) {
      final at = destination.indexOf('@');
      if (at < 1) return destination;
      return '${destination[0]}${_dot * 3}${destination.substring(at)}';
    }
    final code = appCountryDialCode.dialCode;
    if (!destination.startsWith(code)) return destination;
    final local = destination.substring(code.length);
    if (local.length <= _visibleDigits) return destination;
    final hidden = _dot * (local.length - _visibleDigits);
    return '$code $hidden${local.substring(local.length - _visibleDigits)}';
  }

  @override
  List<Object> get props => [channel, destination];
}

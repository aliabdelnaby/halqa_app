import 'package:equatable/equatable.dart';

/// مفتاح دولة لحقل الجوال: العلم، والمفتاح، وطول الرقم المحلي ومقدمته.
class CountryDialCodeModel extends Equatable {
  const CountryDialCodeModel({
    required this.isoCode,
    required this.flag,
    required this.dialCode,
    required this.localLength,
    required this.localPrefix,
  });

  final String isoCode;
  final String flag;
  final String dialCode;

  /// عدد أرقام الرقم المحلي بلا صفر البداية (السعودية: 9).
  final int localLength;

  /// أول رقم في الرقم المحلي (السعودية: 5)، ويظهر في التلميح.
  final String localPrefix;

  /// تلميح الحقل كما في التصميم: 5XXXXXXXX.
  String get hint => localPrefix.padRight(localLength, 'X');

  bool isValidLocal(String number) =>
      number.length == localLength && number.startsWith(localPrefix);

  @override
  List<Object> get props => [isoCode];
}

// قرار المنتج: التطبيق موجّه للسعودية وحدها، فالمفتاح ثابت بلا اختيار.
const appCountryDialCode = CountryDialCodeModel(
  isoCode: 'SA',
  flag: '🇸🇦',
  dialCode: '+966',
  localLength: 9,
  localPrefix: '5',
);

/// مسارات ملفات assets في مكان واحد، حتى لا نكتب المسار نصاً داخل الودجتس.
abstract final class AppAssets {
  static const String _images = 'assets/images';

  /// شعار شاشة البداية كاملاً (BR-08 من Figma): مربع 80×80 داخل لوحة 90×90.
  static const String splashLogo = '$_images/halqa_splash_logo.svg';

  /// رمز الشعار فقط (الأسهم والنقطة) بلا خلفية، منسوخ من splashLogo كما هو.
  /// نرسم المربع والتدرّج في الكود لنضبط الزاوية على 24 كما في شاشة البداية.
  static const String logoMark = '$_images/halqa_logo_mark.svg';

  /// صور صفحات الترحيب الثلاث: الرسم وحده بدقة 2x (696×384)، وتُعرض 348×192.
  static const String onboarding1 = '$_images/onboarding1.png';
  static const String onboarding2 = '$_images/onboarding2.png';
  static const String onboarding3 = '$_images/onboarding3.png';
}

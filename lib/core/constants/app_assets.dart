/// مسارات ملفات assets في مكان واحد، حتى لا نكتب المسار نصاً داخل الودجتس.
abstract final class AppAssets {
  static const String _images = 'assets/images';

  /// شعار شاشة البداية كاملاً (BR-08 من Figma): مربع 80×80 داخل لوحة 90×90.
  static const String splashLogo = '$_images/halqa_splash_logo.svg';

  /// رمز الشعار فقط (الأسهم والنقطة) بلا خلفية، منسوخ من splashLogo كما هو.
  /// نرسم المربع والتدرّج في الكود لنضبط الزاوية على 24 كما في شاشة البداية.
  static const String logoMark = '$_images/halqa_logo_mark.svg';
}

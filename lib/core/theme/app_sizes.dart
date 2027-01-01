/// ارتفاعات ومقاسات المكونات المتكررة في Figma.
abstract final class AppSizes {
  static const double appBarHeight = 65;
  static const double bottomNavHeight = 65;

  /// الزر الأساسي.
  static const double buttonHeight = 44;

  /// حقل الإدخال.
  static const double inputHeight = 48;

  /// زر أيقونة دائري، وزر الرجوع.
  static const double iconButton = 36;
  static const double backButton = 40;

  /// شارة الشعار في الـ header.
  static const double logoBadge = 40;

  /// مقاسات الأيقونات المستخدمة.
  static const double iconSm = 16;
  static const double iconNav = 18;
  static const double iconMd = 20;
  static const double iconLg = 24;

  /// الصورة الشخصية الدائرية بمقاساتها الأربعة في التصميم، وسماكة حلقتها.
  static const double avatarSm = 36;
  static const double avatarMd = 48;
  static const double avatarLg = 56;
  static const double avatarXl = 96;
  static const double avatarRing = 2;

  /// الحلقة البيضاء العريضة حول الصورة الكبيرة في تعديل الملف.
  static const double avatarRingWide = 4;

  /// دائرة «التطابقات» في وسط شريط التنقل: قطرها، وارتفاعها فوق الشريط،
  /// وسماكة الحلقة بلون الخلفية حولها.
  static const double navCenterButton = 48;
  static const double navCenterLift = 20;
  static const double navCenterRing = 4;

  /// نقطة التنبيه الحمراء فوق زر الإشعارات.
  static const double badgeDot = 8;

  /// مربع أيقونة صفوف القوائم (حسابي).
  static const double menuIconBox = 36;

  /// مربع أيقونة بطاقات المجالات والمهارات (الاكتشاف).
  static const double featureIconBox = 40;

  // دائرة نسبة التطابق وسُمك حلقتها.
  static const double matchScoreRing = 56;
  static const double matchScoreStroke = 5;

  // مربع أيقونة رسائل الحالة (لا توجد تطابقات، أضف مهاراتك، الخطأ).
  static const double messageIconBox = 64;

  // دائرة نسبة إكمال الملف (أو الوسام عند الاكتمال)، وسُمك حلقتها.
  static const double completionRing = 56;
  static const double completionRingStroke = 4;

  // خانة الجدول الأسبوعي للأوقات المتاحة (أيقونة فقط بلا نص).
  static const double availabilityCell = 40;

  // شات الجلسة: الأزرار الدائرية حول حقل الرسالة، وأقصى عرض للفقاعة من
  // عرض الشاشة، وعرض صورة المرفق، وموجة الرسالة الصوتية (ارتفاعها وعرض العمود).
  static const double chatRoundButton = 44;
  static const double chatBubbleWidthFactor = 0.78;
  static const double chatImageWidth = 240;
  static const double voiceWaveHeight = 24;
  static const double voiceWaveBar = 3;

  // نجمة التقييم الكبيرة، ودائرة نجاح إرسال التقييم.
  static const double ratingStar = 40;
  static const double successCircle = 80;

  // ارتفاع شريط نسبة العامل في «كيف نحسب؟».
  static const double progressBar = 8;

  // كبسولة هيكلية في الرأس أثناء التحميل (مكان «قراءة الكل»).
  static const double headerSkeletonPill = 80;

  // أيقونة الحالة الفارغة داخل دائرتها الكبيرة (لا توجد إشعارات).
  static const double emptyStateIcon = 40;

  /// أقل عرض لبطاقة رقم في رئيسية المدير قبل أن تنزل للصف التالي.
  static const double adminStatMinWidth = 100;

  /// المسافة الباقية لآخر القائمة التي تبدأ عندها الصفحة التالية، فتصل
  /// قبل أن يبلغ الطالب النهاية.
  static const double loadMoreExtent = 600;
}

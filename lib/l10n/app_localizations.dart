import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// اسم التطبيق
  ///
  /// In ar, this message translates to:
  /// **'حلقة'**
  String get appTitle;

  /// اسم العلامة اللاتيني تحت الشعار (لا يُترجم)
  ///
  /// In ar, this message translates to:
  /// **'Halqa | SkillSwap'**
  String get brandSubtitle;

  /// الشعار النصي في شاشة البداية
  ///
  /// In ar, this message translates to:
  /// **'نتعلم من بعضنا، وننمو معًا'**
  String get splashTagline;

  /// وصف زر اللغة: اسم اللغة الأخرى كاملاً
  ///
  /// In ar, this message translates to:
  /// **'English'**
  String get toggleLanguageButton;

  /// زر تخطي صفحات الترحيب
  ///
  /// In ar, this message translates to:
  /// **'تخطي'**
  String get onboardingSkip;

  /// زر الانتقال لصفحة الترحيب التالية
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get onboardingNext;

  /// زر آخر صفحة ترحيب
  ///
  /// In ar, this message translates to:
  /// **'ابدأ الآن'**
  String get onboardingStart;

  /// زر تسجيل الدخول أسفل صفحات الترحيب
  ///
  /// In ar, this message translates to:
  /// **'لدي حساب مسبق • تسجيل الدخول'**
  String get onboardingHaveAccount;

  /// شريط صورة الترحيب الأولى
  ///
  /// In ar, this message translates to:
  /// **'تبادل ثنائي بين طالبين فقط'**
  String get onboarding1Banner;

  /// السطر الصغير فوق عنوان الترحيب الأول
  ///
  /// In ar, this message translates to:
  /// **'1 • منصة حلقة للتبادل المعرفي'**
  String get onboarding1Eyebrow;

  /// عنوان الترحيب الأول
  ///
  /// In ar, this message translates to:
  /// **'تعلّم مهارة وعلّم غيرك'**
  String get onboarding1Title;

  /// وصف الترحيب الأول
  ///
  /// In ar, this message translates to:
  /// **'ابدأ رحلتك بتبادل المعرفة مع زميل واحد، فكل منكما يملك مهارة يمكن أن تفيد الآخر.'**
  String get onboarding1Body;

  /// ميزة في الترحيب الأول
  ///
  /// In ar, this message translates to:
  /// **'بدون مقابل مالي'**
  String get onboarding1Feature1;

  /// ميزة في الترحيب الأول
  ///
  /// In ar, this message translates to:
  /// **'المناهج السعودية'**
  String get onboarding1Feature2;

  /// ميزة في الترحيب الأول
  ///
  /// In ar, this message translates to:
  /// **'إشراف مدرسي'**
  String get onboarding1Feature3;

  /// شريط صورة الترحيب الثاني
  ///
  /// In ar, this message translates to:
  /// **'تبادل مهارة مقابل مهارة بين طالبين'**
  String get onboarding2Banner;

  /// السطر الصغير فوق عنوان الترحيب الثاني
  ///
  /// In ar, this message translates to:
  /// **'2 • التبادل الثنائي للمهارات'**
  String get onboarding2Eyebrow;

  /// عنوان الترحيب الثاني
  ///
  /// In ar, this message translates to:
  /// **'مهارتك مقابل مهارته'**
  String get onboarding2Title;

  /// وصف الترحيب الثاني
  ///
  /// In ar, this message translates to:
  /// **'علّم زميلك ما تتقنه، وتعلّم منه مهارة جديدة تطوّر قدراتك.'**
  String get onboarding2Body;

  /// ميزة في الترحيب الثاني
  ///
  /// In ar, this message translates to:
  /// **'مهارات تقنية'**
  String get onboarding2Feature1;

  /// ميزة في الترحيب الثاني
  ///
  /// In ar, this message translates to:
  /// **'تصميم وإبداع'**
  String get onboarding2Feature2;

  /// ميزة في الترحيب الثاني
  ///
  /// In ar, this message translates to:
  /// **'مواد علمية'**
  String get onboarding2Feature3;

  /// شريط صورة الترحيب الثالث
  ///
  /// In ar, this message translates to:
  /// **'جلسات 60 دقيقة عبر الإنترنت داخل حلقة'**
  String get onboarding3Banner;

  /// السطر الصغير فوق عنوان الترحيب الثالث
  ///
  /// In ar, this message translates to:
  /// **'3 • التعلم الثنائي الآمن'**
  String get onboarding3Eyebrow;

  /// عنوان الترحيب الثالث
  ///
  /// In ar, this message translates to:
  /// **'تعلّم مع زميلك بأمان'**
  String get onboarding3Title;

  /// وصف الترحيب الثالث
  ///
  /// In ar, this message translates to:
  /// **'تجربة تعليمية ثنائية داخل منصة حلقة، بخصوصية وأمان.'**
  String get onboarding3Body;

  /// ميزة في الترحيب الثالث
  ///
  /// In ar, this message translates to:
  /// **'طالبان فقط'**
  String get onboarding3Feature1;

  /// ميزة في الترحيب الثالث
  ///
  /// In ar, this message translates to:
  /// **'جلسة 60 دقيقة'**
  String get onboarding3Feature2;

  /// ميزة في الترحيب الثالث
  ///
  /// In ar, this message translates to:
  /// **'إشراف ورقابة'**
  String get onboarding3Feature3;

  /// عنوان بطاقة الترحيب في بوابة الدخول
  ///
  /// In ar, this message translates to:
  /// **'مرحبًا بك في حلقة'**
  String get authGatewayTitle;

  /// وصف بطاقة الترحيب في بوابة الدخول
  ///
  /// In ar, this message translates to:
  /// **'ابدأ رحلتك في تبادل المهارات والمعرفة مع طلاب من مختلف المدارس.'**
  String get authGatewaySubtitle;

  /// عنوان بطاقة تسجيل الدخول في البوابة
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get authGatewayLoginTitle;

  /// وصف بطاقة تسجيل الدخول في البوابة
  ///
  /// In ar, this message translates to:
  /// **'لديك حساب بالفعل؟ تابع رحلتك التعليمية.'**
  String get authGatewayLoginSubtitle;

  /// زر الانتقال لتسجيل الدخول
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get loginButton;

  /// عنوان بطاقة إنشاء الحساب في البوابة
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب جديد'**
  String get authGatewayRegisterTitle;

  /// وصف بطاقة إنشاء الحساب في البوابة
  ///
  /// In ar, this message translates to:
  /// **'انضم إلى حلقة واكتشف مهارات جديدة.'**
  String get authGatewayRegisterSubtitle;

  /// زر الانتقال لإنشاء حساب
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب'**
  String get registerButton;

  /// السطر التعريفي أسفل بوابة الدخول
  ///
  /// In ar, this message translates to:
  /// **'منصة تعليمية رقمية مستقلة لجميع المراحل الدراسية'**
  String get authGatewayFooter;

  /// رابط صفحات الشروط والأمان
  ///
  /// In ar, this message translates to:
  /// **'الاطلاع على الشروط وسياسات الأمان'**
  String get termsAndSafetyLink;

  /// اختصار اللغة الأخرى على زر اللغة الصغير
  ///
  /// In ar, this message translates to:
  /// **'EN'**
  String get languageShortName;

  /// عنوان شاشة تسجيل الدخول
  ///
  /// In ar, this message translates to:
  /// **'مرحبًا بعودتك!'**
  String get loginTitle;

  /// وصف شاشة تسجيل الدخول
  ///
  /// In ar, this message translates to:
  /// **'سجّل دخولك لمتابعة مهاراتك وفرص التعلم المتاحة.'**
  String get loginSubtitle;

  /// عنوان بطاقة الأمان في شاشة الدخول
  ///
  /// In ar, this message translates to:
  /// **'دخول آمن لجميع المدارس'**
  String get loginSecureTitle;

  /// نص بطاقة الأمان في شاشة الدخول
  ///
  /// In ar, this message translates to:
  /// **'سجّل دخولك باسم المستخدم وكلمة المرور فقط، دون الحاجة لإدخال الجوال أو البريد.'**
  String get loginSecureBody;

  /// عنوان حقل اسم المستخدم
  ///
  /// In ar, this message translates to:
  /// **'اسم المستخدم'**
  String get usernameLabel;

  /// تلميح حقل اسم المستخدم
  ///
  /// In ar, this message translates to:
  /// **'أدخل اسم المستخدم'**
  String get usernameHint;

  /// خطأ عند ترك اسم المستخدم فارغاً
  ///
  /// In ar, this message translates to:
  /// **'اسم المستخدم مطلوب'**
  String get usernameRequired;

  /// عنوان حقل كلمة المرور
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get passwordLabel;

  /// تلميح حقل كلمة المرور
  ///
  /// In ar, this message translates to:
  /// **'أدخل كلمة المرور'**
  String get passwordHint;

  /// خطأ عند ترك كلمة المرور فارغة
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور مطلوبة'**
  String get passwordRequired;

  /// وصف زر إظهار كلمة المرور
  ///
  /// In ar, this message translates to:
  /// **'إظهار كلمة المرور'**
  String get showPassword;

  /// وصف زر إخفاء كلمة المرور
  ///
  /// In ar, this message translates to:
  /// **'إخفاء كلمة المرور'**
  String get hidePassword;

  /// رابط استعادة بيانات الدخول
  ///
  /// In ar, this message translates to:
  /// **'نسيت اسم المستخدم أو كلمة المرور؟'**
  String get forgotCredentials;

  /// سؤال قبل رابط إنشاء حساب في شاشة الدخول
  ///
  /// In ar, this message translates to:
  /// **'ليس لديك حساب؟'**
  String get loginNoAccount;

  /// رابط إنشاء حساب في شاشة الدخول
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب جديد'**
  String get loginCreateAccountLink;

  /// السطر التعريفي أسفل شاشة الدخول
  ///
  /// In ar, this message translates to:
  /// **'منصة تعليمية رقمية مستقلة وآمنة لجميع المراحل'**
  String get loginFooter;

  /// خطأ الدخول ببيانات خاطئة
  ///
  /// In ar, this message translates to:
  /// **'اسم المستخدم أو كلمة المرور غير صحيحة'**
  String get loginInvalidCredentials;

  /// رسالة مؤقتة بعد الدخول حتى تُبنى الرئيسية
  ///
  /// In ar, this message translates to:
  /// **'تم تسجيل الدخول. الصفحة الرئيسية قيد الإنشاء.'**
  String get loginSuccessPlaceholder;

  /// خطأ عام غير متوقع
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ، حاول مرة أخرى'**
  String get genericError;

  /// رسالة مؤقتة لروابط شاشات لم تُبنَ بعد
  ///
  /// In ar, this message translates to:
  /// **'هذه الصفحة قيد الإنشاء'**
  String get comingSoon;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

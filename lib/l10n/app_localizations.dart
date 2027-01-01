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
  /// **'سجّل دخولك باسم المستخدم أو بريدك الإلكتروني وكلمة المرور.'**
  String get loginSecureBody;

  /// No description provided for @loginIdentifierLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم المستخدم أو البريد الإلكتروني'**
  String get loginIdentifierLabel;

  /// No description provided for @loginIdentifierHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل اسم المستخدم أو البريد'**
  String get loginIdentifierHint;

  /// No description provided for @loginIdentifierRequired.
  ///
  /// In ar, this message translates to:
  /// **'أدخل اسم المستخدم أو البريد الإلكتروني'**
  String get loginIdentifierRequired;

  /// No description provided for @settingsLanguage.
  ///
  /// In ar, this message translates to:
  /// **'اللغة'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageSheetTitle.
  ///
  /// In ar, this message translates to:
  /// **'لغة التطبيق'**
  String get settingsLanguageSheetTitle;

  /// No description provided for @settingsTheme.
  ///
  /// In ar, this message translates to:
  /// **'المظهر'**
  String get settingsTheme;

  /// No description provided for @settingsThemeSheetTitle.
  ///
  /// In ar, this message translates to:
  /// **'مظهر التطبيق'**
  String get settingsThemeSheetTitle;

  /// No description provided for @themeModeSystem.
  ///
  /// In ar, this message translates to:
  /// **'حسب الجهاز'**
  String get themeModeSystem;

  /// No description provided for @themeModeLight.
  ///
  /// In ar, this message translates to:
  /// **'فاتح'**
  String get themeModeLight;

  /// No description provided for @themeModeDark.
  ///
  /// In ar, this message translates to:
  /// **'داكن'**
  String get themeModeDark;

  /// No description provided for @languageNameArabic.
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get languageNameArabic;

  /// No description provided for @languageNameEnglish.
  ///
  /// In ar, this message translates to:
  /// **'English'**
  String get languageNameEnglish;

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
  /// **'بيانات الدخول أو كلمة المرور غير صحيحة'**
  String get loginInvalidCredentials;

  /// رسالة دخول حساب أوقفه المدير
  ///
  /// In ar, this message translates to:
  /// **'تم إيقاف هذا الحساب لمخالفة قواعد المنصة.'**
  String get loginAccountSuspended;

  /// دخول باسم المستخدم لحساب لم يؤكد بريده
  ///
  /// In ar, this message translates to:
  /// **'لم يتم تأكيد بريدك بعد. ادخل ببريدك الإلكتروني لتصلك رسالة الرمز.'**
  String get loginEmailNotConfirmed;

  /// دخول بالبريد لحساب لم يؤكده، قبل صفحة الرمز
  ///
  /// In ar, this message translates to:
  /// **'لم يتم تأكيد بريدك بعد، أرسلنا لك رمزًا جديدًا.'**
  String get loginEmailCodeSent;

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

  /// عنوان الشريط في صفحة استعادة الحساب
  ///
  /// In ar, this message translates to:
  /// **'استعادة الحساب'**
  String get recoverAccountTitle;

  /// عنوان البطاقة الملونة في صفحة الاستعادة
  ///
  /// In ar, this message translates to:
  /// **'استعادة مباشرة وآمنة'**
  String get recoverAccountCardTitle;

  /// نص البطاقة الملونة في صفحة الاستعادة
  ///
  /// In ar, this message translates to:
  /// **'استعد اسم المستخدم أو كلمة المرور عبر وسيلة التواصل الموثقة مسبقًا بحسابك.'**
  String get recoverAccountCardBody;

  /// تبويب الاستعادة بالجوال
  ///
  /// In ar, this message translates to:
  /// **'الاستعادة برقم الجوال'**
  String get recoveryByPhone;

  /// تبويب الاستعادة بالبريد
  ///
  /// In ar, this message translates to:
  /// **'الاستعادة بالبريد الإلكتروني'**
  String get recoveryByEmail;

  /// عنوان حقل الجوال في الاستعادة
  ///
  /// In ar, this message translates to:
  /// **'رقم الجوال الموثق بالحساب'**
  String get recoveryPhoneLabel;

  /// خطأ رقم الجوال
  ///
  /// In ar, this message translates to:
  /// **'أدخل رقم جوال صحيحًا'**
  String get recoveryPhoneInvalid;

  /// عنوان حقل البريد في الاستعادة
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني الموثق بالحساب'**
  String get recoveryEmailLabel;

  /// تلميح حقل البريد (لا يُترجم)
  ///
  /// In ar, this message translates to:
  /// **'name@example.com'**
  String get recoveryEmailHint;

  /// خطأ صيغة البريد
  ///
  /// In ar, this message translates to:
  /// **'أدخل بريدًا إلكترونيًا صحيحًا'**
  String get recoveryEmailInvalid;

  /// زر إرسال رمز الاستعادة
  ///
  /// In ar, this message translates to:
  /// **'متابعة وإرسال رمز التحقق'**
  String get recoverySendCode;

  /// ملاحظة أسفل صفحة الاستعادة
  ///
  /// In ar, this message translates to:
  /// **'حفاظًا على الخصوصية، لا نكشف وجود الحساب قبل التحقق من الرمز.'**
  String get recoverAccountFooter;

  /// عنوان الشريط في صفحة الرمز
  ///
  /// In ar, this message translates to:
  /// **'التحقق من رمز الاستعادة'**
  String get recoveryOtpScreenTitle;

  /// عنوان بطاقة الرمز
  ///
  /// In ar, this message translates to:
  /// **'أدخل رمز الاستعادة'**
  String get recoveryOtpTitle;

  /// وصف بطاقة الرمز
  ///
  /// In ar, this message translates to:
  /// **'أدخل الرمز المرسل إلى وسيلتك الموثقة للمتابعة.'**
  String get recoveryOtpSubtitle;

  /// زر التحقق من الرمز
  ///
  /// In ar, this message translates to:
  /// **'تحقق ومتابعة'**
  String get recoveryVerify;

  /// رابط الرجوع لاختيار الوسيلة
  ///
  /// In ar, this message translates to:
  /// **'تغيير وسيلة الاستعادة'**
  String get recoveryChangeMethod;

  /// رابط إعادة إرسال الرمز
  ///
  /// In ar, this message translates to:
  /// **'إعادة إرسال الرمز'**
  String get recoveryResendCode;

  /// رسالة بعد إعادة إرسال الرمز
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال رمز جديد'**
  String get recoveryCodeResent;

  /// خطأ رمز التحقق
  ///
  /// In ar, this message translates to:
  /// **'الرمز غير صحيح أو انتهت صلاحيته'**
  String get recoveryInvalidCode;

  /// ملاحظة أسفل صفحة الرمز
  ///
  /// In ar, this message translates to:
  /// **'محاولات التحقق ومدة الصلاحية محدودة وفق إعدادات الأمان.'**
  String get recoveryOtpFooter;

  /// عنوان الشريط في صفحة كلمة المرور الجديدة
  ///
  /// In ar, this message translates to:
  /// **'إعادة تعيين كلمة المرور'**
  String get resetPasswordScreenTitle;

  /// عنوان بطاقة كلمة المرور الجديدة
  ///
  /// In ar, this message translates to:
  /// **'تعيين كلمة مرور جديدة'**
  String get resetPasswordTitle;

  /// حقل كلمة المرور الجديدة
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الجديدة'**
  String get newPasswordLabel;

  /// حقل تأكيد كلمة المرور
  ///
  /// In ar, this message translates to:
  /// **'تأكيد كلمة المرور الجديدة'**
  String get confirmPasswordLabel;

  /// شرط كلمة المرور، ويظهر خطأً إن لم يتحقق
  ///
  /// In ar, this message translates to:
  /// **'8 أحرف على الأقل وتتضمن حروفًا وأرقامًا.'**
  String get passwordRule;

  /// خطأ عدم تطابق التأكيد
  ///
  /// In ar, this message translates to:
  /// **'كلمتا المرور غير متطابقتين'**
  String get passwordsDoNotMatch;

  /// حقل كلمة المرور الحالية في تغييرها
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الحالية'**
  String get currentPasswordLabel;

  /// خطأ ترك الحالية فارغة
  ///
  /// In ar, this message translates to:
  /// **'أدخل كلمة المرور الحالية'**
  String get currentPasswordRequired;

  /// خطأ تطابق الجديدة مع الحالية
  ///
  /// In ar, this message translates to:
  /// **'يجب أن تختلف عن كلمة المرور الحالية'**
  String get changePasswordSameAsCurrent;

  /// رسالة الحالية الخاطئة
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الحالية غير صحيحة'**
  String get changePasswordWrongCurrent;

  /// رسالة نجاح تغيير كلمة المرور
  ///
  /// In ar, this message translates to:
  /// **'تم تغيير كلمة المرور'**
  String get changePasswordSuccess;

  /// No description provided for @changeEmailTitle.
  ///
  /// In ar, this message translates to:
  /// **'تغيير البريد الإلكتروني'**
  String get changeEmailTitle;

  /// No description provided for @changeEmailSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'سنرسل رمز تحقق إلى بريدك الجديد، ولن يتغير بريد حسابك حتى تُدخل الرمز.'**
  String get changeEmailSubtitle;

  /// No description provided for @changeEmailNewLabel.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني الجديد'**
  String get changeEmailNewLabel;

  /// No description provided for @changeEmailSend.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الرمز'**
  String get changeEmailSend;

  /// No description provided for @changeEmailTaken.
  ///
  /// In ar, this message translates to:
  /// **'هذا البريد مستخدم في حساب آخر'**
  String get changeEmailTaken;

  /// No description provided for @changeEmailSame.
  ///
  /// In ar, this message translates to:
  /// **'هذا هو بريد حسابك الحالي'**
  String get changeEmailSame;

  /// No description provided for @changeEmailCodeTitle.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رمز التحقق'**
  String get changeEmailCodeTitle;

  /// No description provided for @changeEmailCodeSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أرسلنا رمزًا من 6 أرقام إلى {email}'**
  String changeEmailCodeSubtitle(String email);

  /// No description provided for @changeEmailVerify.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد البريد الجديد'**
  String get changeEmailVerify;

  /// No description provided for @changeEmailEdit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل البريد'**
  String get changeEmailEdit;

  /// No description provided for @changeEmailSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم تغيير بريدك الإلكتروني'**
  String get changeEmailSuccess;

  /// زر حفظ كلمة المرور الجديدة
  ///
  /// In ar, this message translates to:
  /// **'حفظ كلمة المرور الجديدة'**
  String get resetPasswordSave;

  /// عنوان الشريط في صفحة النجاح
  ///
  /// In ar, this message translates to:
  /// **'تمت الاستعادة بنجاح'**
  String get recoverySuccessScreenTitle;

  /// عنوان صفحة النجاح
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث بيانات حسابك بنجاح'**
  String get recoverySuccessTitle;

  /// وصف صفحة النجاح
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال إشعار تأكيد إلى وسيلة التواصل الموثقة. يمكنك الآن تسجيل الدخول باستخدام كلمة المرور الجديدة.'**
  String get recoverySuccessBody;

  /// زر العودة لشاشة الدخول
  ///
  /// In ar, this message translates to:
  /// **'العودة إلى تسجيل الدخول'**
  String get backToLogin;

  /// ملاحظة أسفل صفحة النجاح
  ///
  /// In ar, this message translates to:
  /// **'حماية حسابك أولوية دائمة في منصة حلقة.'**
  String get recoverySuccessFooter;

  /// عنوان شاشة إنشاء الحساب
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب جديد'**
  String get registerTitle;

  /// وصف شاشة إنشاء الحساب
  ///
  /// In ar, this message translates to:
  /// **'أنشئ حسابك وابدأ رحلتك في التعلم وتبادل المهارات.'**
  String get registerSubtitle;

  /// عنوان قسم اسم المستخدم وكلمة المرور
  ///
  /// In ar, this message translates to:
  /// **'بيانات الحساب'**
  String get registerAccountSection;

  /// تلميح اسم المستخدم في التسجيل
  ///
  /// In ar, this message translates to:
  /// **'مثال: khaled_learn'**
  String get registerUsernameHint;

  /// شرح شرط اسم المستخدم تحت الحقل
  ///
  /// In ar, this message translates to:
  /// **'اختر اسم مستخدم باللغة الإنجليزية والأرقام بدون مسافات.'**
  String get usernameRule;

  /// خطأ صيغة اسم المستخدم
  ///
  /// In ar, this message translates to:
  /// **'من 3 إلى 20 حرفًا إنجليزيًا أو رقمًا أو _ بدون مسافات'**
  String get usernameInvalid;

  /// خطأ اسم مستخدم مستخدم سابقًا
  ///
  /// In ar, this message translates to:
  /// **'اسم المستخدم محجوز، جرّب اسمًا آخر'**
  String get usernameTaken;

  /// حقل تأكيد كلمة المرور في التسجيل
  ///
  /// In ar, this message translates to:
  /// **'تأكيد كلمة المرور'**
  String get confirmPasswordShortLabel;

  /// عنوان قسم وسيلة التحقق
  ///
  /// In ar, this message translates to:
  /// **'طريقة التحقق من الحساب'**
  String get registerVerificationSection;

  /// تبويب وعنوان حقل الجوال في التسجيل
  ///
  /// In ar, this message translates to:
  /// **'رقم الجوال'**
  String get contactByPhone;

  /// تبويب وعنوان حقل البريد في التسجيل
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get contactByEmail;

  /// ملاحظة تحت حقل وسيلة التواصل
  ///
  /// In ar, this message translates to:
  /// **'يُستخدم للتحقق واستعادة الحساب فقط ولا يظهر للطلاب.'**
  String get contactUsageNote;

  /// عنوان قسم الجنس
  ///
  /// In ar, this message translates to:
  /// **'الجنس'**
  String get genderSection;

  /// وسم سرية الجنس
  ///
  /// In ar, this message translates to:
  /// **'سري • للفصل في المطابقة'**
  String get genderPrivacyTag;

  /// خيار ذكر
  ///
  /// In ar, this message translates to:
  /// **'ذكر'**
  String get genderMale;

  /// خيار أنثى
  ///
  /// In ar, this message translates to:
  /// **'أنثى'**
  String get genderFemale;

  /// ملاحظة تحت اختيار الجنس
  ///
  /// In ar, this message translates to:
  /// **'يُستخدم لتعيين مجموعة المطابقة المنفصلة ولا يظهر في الملف العام ولا يمكن تغييره من الملف الشخصي.'**
  String get genderNote;

  /// خطأ عدم اختيار الجنس
  ///
  /// In ar, this message translates to:
  /// **'اختر الجنس للمتابعة'**
  String get genderRequired;

  /// زر إنشاء الحساب
  ///
  /// In ar, this message translates to:
  /// **'إرسال رمز التحقق والمتابعة'**
  String get registerSubmit;

  /// سؤال أسفل نموذج التسجيل
  ///
  /// In ar, this message translates to:
  /// **'لديك حساب بالفعل؟'**
  String get registerHaveAccount;

  /// ملاحظة أسفل شاشة التسجيل
  ///
  /// In ar, this message translates to:
  /// **'الخطوة التالية: تأكيد رمز OTP ثم إكمال الملف التعليمي'**
  String get registerFooter;

  /// عنوان شريط صفحة رمز التسجيل
  ///
  /// In ar, this message translates to:
  /// **'التحقق من الحساب'**
  String get verifyAccountScreenTitle;

  /// عنوان بطاقة رمز التسجيل
  ///
  /// In ar, this message translates to:
  /// **'تحقق من حسابك'**
  String get verifyAccountTitle;

  /// وصف بطاقة رمز التسجيل
  ///
  /// In ar, this message translates to:
  /// **'أرسلنا رمز التحقق إلى وسيلة التواصل التي اخترتها. أدخل الرمز لإكمال العملية.'**
  String get verifyAccountSubtitle;

  /// زر تأكيد رمز التسجيل
  ///
  /// In ar, this message translates to:
  /// **'تأكيد رمز التحقق'**
  String get verifyAccountConfirm;

  /// نص بجانب رابط إعادة الإرسال
  ///
  /// In ar, this message translates to:
  /// **'إعادة الإرسال متاحة خلال مهلة الانتظار'**
  String get resendAvailableNote;

  /// رابط الرجوع لتغيير وسيلة التواصل
  ///
  /// In ar, this message translates to:
  /// **'تغيير البريد الإلكتروني'**
  String get changeContactLink;

  /// ملاحظة أسفل صفحة رمز التسجيل
  ///
  /// In ar, this message translates to:
  /// **'صلاحية الرمز وحدود المحاولات تخضع لإعدادات الأمان القابلة للتهيئة.'**
  String get verifyAccountFooter;

  /// عنوان شريط صفحة نجاح التحقق
  ///
  /// In ar, this message translates to:
  /// **'نجاح التحقق'**
  String get contactVerifiedScreenTitle;

  /// عنوان صفحة نجاح التحقق
  ///
  /// In ar, this message translates to:
  /// **'تم التحقق من وسيلة التواصل بنجاح'**
  String get contactVerifiedTitle;

  /// وصف صفحة نجاح التحقق
  ///
  /// In ar, this message translates to:
  /// **'أصبحت وسيلة التواصل موثقة وآمنة لحسابك. أكمل الآن ملفك التعليمي لتحديد مرحلتك وصفك.'**
  String get contactVerifiedBody;

  /// زر الانتقال للملف التعليمي
  ///
  /// In ar, this message translates to:
  /// **'إكمال الملف التعليمي'**
  String get completeProfileButton;

  /// ملاحظة أسفل صفحة نجاح التحقق
  ///
  /// In ar, this message translates to:
  /// **'الخطوة التالية: تحديد المرحلة والصف وتاريخ الميلاد.'**
  String get contactVerifiedFooter;

  /// عنوان شريط صفحة الملف التعليمي
  ///
  /// In ar, this message translates to:
  /// **'أكمل ملفك التعليمي'**
  String get profileScreenTitle;

  /// نص بطاقة التنبيه في الملف التعليمي
  ///
  /// In ar, this message translates to:
  /// **'نطلب تاريخ الميلاد والمرحلة والصف لتطبيق التوافق العمري (بحد أقصى 24 شهرًا) والتوافق الدراسي في المطابقة.'**
  String get profileNoteBody;

  /// الجملة العريضة في بطاقة التنبيه
  ///
  /// In ar, this message translates to:
  /// **'لا يُعرض تاريخ ميلادك أو عمرك الدقيق للآخرين أبدًا.'**
  String get profileNoteEmphasis;

  /// عنوان بطاقة الملف التعليمي
  ///
  /// In ar, this message translates to:
  /// **'البيانات الأساسية والأهلية'**
  String get profileSectionTitle;

  /// حقل الاسم الظاهر
  ///
  /// In ar, this message translates to:
  /// **'اسم الطالب أو الاسم المعتمد للعرض'**
  String get displayNameLabel;

  /// تلميح الاسم الظاهر
  ///
  /// In ar, this message translates to:
  /// **'مثال: خالد الشهري'**
  String get displayNameHint;

  /// خطأ الاسم الفارغ
  ///
  /// In ar, this message translates to:
  /// **'اكتب الاسم الذي يظهر للطلاب'**
  String get displayNameRequired;

  /// حقل تاريخ الميلاد
  ///
  /// In ar, this message translates to:
  /// **'تاريخ الميلاد'**
  String get birthDateLabel;

  /// تلميح تاريخ الميلاد
  ///
  /// In ar, this message translates to:
  /// **'يوم/شهر/سنة'**
  String get birthDateHint;

  /// وسم سرية تاريخ الميلاد
  ///
  /// In ar, this message translates to:
  /// **'سري • لا يظهر علنًا'**
  String get birthDatePrivacyTag;

  /// خطأ تاريخ الميلاد الفارغ
  ///
  /// In ar, this message translates to:
  /// **'اختر تاريخ الميلاد'**
  String get birthDateRequired;

  /// حقل المرحلة
  ///
  /// In ar, this message translates to:
  /// **'المرحلة الدراسية'**
  String get stageLabel;

  /// تلميح المرحلة
  ///
  /// In ar, this message translates to:
  /// **'اختر المرحلة'**
  String get stageHint;

  /// حقل الصف
  ///
  /// In ar, this message translates to:
  /// **'الصف الدراسي'**
  String get gradeLabel;

  /// تلميح الصف
  ///
  /// In ar, this message translates to:
  /// **'اختر الصف'**
  String get gradeHint;

  /// خطأ عام لحقل اختيار مطلوب
  ///
  /// In ar, this message translates to:
  /// **'مطلوب'**
  String get fieldRequired;

  /// اسم المرحلة الابتدائية
  ///
  /// In ar, this message translates to:
  /// **'المرحلة الابتدائية'**
  String get stagePrimary;

  /// اسم المرحلة المتوسطة
  ///
  /// In ar, this message translates to:
  /// **'المرحلة المتوسطة'**
  String get stageIntermediate;

  /// اسم المرحلة الثانوية
  ///
  /// In ar, this message translates to:
  /// **'المرحلة الثانوية'**
  String get stageSecondary;

  /// وصف قصير يلي رقم الصف
  ///
  /// In ar, this message translates to:
  /// **'ابتدائي'**
  String get stageShortPrimary;

  /// وصف قصير يلي رقم الصف
  ///
  /// In ar, this message translates to:
  /// **'متوسط'**
  String get stageShortIntermediate;

  /// وصف قصير يلي رقم الصف
  ///
  /// In ar, this message translates to:
  /// **'ثانوي'**
  String get stageShortSecondary;

  /// اسم الصف: الترتيب ثم المرحلة، مثل «الثاني ثانوي»
  ///
  /// In ar, this message translates to:
  /// **'{number, select, 1{الأول} 2{الثاني} 3{الثالث} 4{الرابع} 5{الخامس} 6{السادس} other{-}} {stage}'**
  String gradeName(String number, String stage);

  /// حقل الفصل
  ///
  /// In ar, this message translates to:
  /// **'الفصل (عند الحاجة)'**
  String get classSectionLabel;

  /// تلميح الفصل
  ///
  /// In ar, this message translates to:
  /// **'مثال: أ (اختياري)'**
  String get classSectionHint;

  /// حقل المدرسة
  ///
  /// In ar, this message translates to:
  /// **'المدرسة'**
  String get schoolLabel;

  /// تلميح المدرسة
  ///
  /// In ar, this message translates to:
  /// **'اكتب اسم مدرستك (اختياري)'**
  String get schoolHint;

  /// وسم الحقل الاختياري
  ///
  /// In ar, this message translates to:
  /// **'اختياري'**
  String get optionalTag;

  /// زر حفظ الملف التعليمي
  ///
  /// In ar, this message translates to:
  /// **'حفظ ومتابعة التحقق والأهلية'**
  String get profileSave;

  /// عنوان صفحة الموافقات وبطاقتها
  ///
  /// In ar, this message translates to:
  /// **'الشروط والأحكام والموافقات'**
  String get consentsScreenTitle;

  /// نص البطاقة الملونة في صفحة الموافقات
  ///
  /// In ar, this message translates to:
  /// **'مرحبًا بك في منصة حلقة. يرجى الاطلاع على الوثائق التالية وقراءة الشروط والسياسات، ثم استكمال الموافقات المطلوبة للمتابعة.'**
  String get consentsHeroBody;

  /// تعريف المنصة في صفحة الموافقات
  ///
  /// In ar, this message translates to:
  /// **'حلقة منصة تعليمية مستقلة تتيح لطلاب المدارس من مختلف المراحل تبادل المهارات والمعرفة مجانًا، من خلال التعلم التعاوني والمطابقة الذكية.'**
  String get consentsAboutNote;

  /// عنوان قائمة الوثائق
  ///
  /// In ar, this message translates to:
  /// **'الوثائق والسياسات'**
  String get legalDocumentsTitle;

  /// عنوان بطاقة الموافقات
  ///
  /// In ar, this message translates to:
  /// **'الإقرارات والموافقات'**
  String get consentsSectionTitle;

  /// وسم الموافقة الإلزامية
  ///
  /// In ar, this message translates to:
  /// **'إلزامي'**
  String get consentRequired;

  /// شارة موافقة ولي الأمر
  ///
  /// In ar, this message translates to:
  /// **'موافقة ولي الأمر'**
  String get guardianConsentBadge;

  /// نص موافقة ولي الأمر
  ///
  /// In ar, this message translates to:
  /// **'أقر أنا ولي أمر الطالب بأنني اطلعت على الشروط والأحكام وسياسة الخصوصية وسياسات حماية الطلاب والجلسات، وأوافق على مشاركة الطالب في منصة حلقة وفق البنود الموضحة.'**
  String get guardianConsentText;

  /// شارة إقرار الطالب
  ///
  /// In ar, this message translates to:
  /// **'إقرار الطالب'**
  String get studentConsentBadge;

  /// نص إقرار الطالب
  ///
  /// In ar, this message translates to:
  /// **'أتعهد أنا الطالب باستخدام منصة حلقة للأغراض التعليمية، واحترام الآخرين، والمحافظة على الخصوصية، والالتزام بقواعد السلوك والتبادل المعرفي.'**
  String get studentConsentText;

  /// زر الموافقة وإنهاء التسجيل
  ///
  /// In ar, this message translates to:
  /// **'أوافق وأتابع'**
  String get consentsAccept;

  /// عنوان صفحة نجاح التسجيل
  ///
  /// In ar, this message translates to:
  /// **'تم التسجيل بنجاح!'**
  String get registrationSuccessTitle;

  /// ترحيب صفحة نجاح التسجيل
  ///
  /// In ar, this message translates to:
  /// **'مرحبًا بك في حلقة'**
  String get registrationWelcome;

  /// وصف صفحة نجاح التسجيل
  ///
  /// In ar, this message translates to:
  /// **'أصبحت الآن جزءًا من مجتمع يتبادل المعرفة والمهارات. تعلّم مهارة جديدة، وشارك ما تتقنه مع الآخرين.'**
  String get registrationSuccessBody;

  /// سطر الحساب في بطاقة النجاح
  ///
  /// In ar, this message translates to:
  /// **'تم إنشاء حسابك بنجاح'**
  String get registrationAccountCreated;

  /// سطر الموافقات في بطاقة النجاح
  ///
  /// In ar, this message translates to:
  /// **'تم تسجيل موافقاتك'**
  String get registrationConsentsSaved;

  /// زر صفحة نجاح التسجيل
  ///
  /// In ar, this message translates to:
  /// **'ابدأ رحلتك'**
  String get startJourney;

  /// كلمة تسبق رقم النسخة في رأس الوثيقة
  ///
  /// In ar, this message translates to:
  /// **'الإصدار'**
  String get legalVersionWord;

  /// تاريخ آخر تحديث في رأس الوثيقة
  ///
  /// In ar, this message translates to:
  /// **'آخر تحديث: يناير 2027'**
  String get legalLastUpdated;

  /// اسم وثيقة الشروط (الشريط والقائمة)
  ///
  /// In ar, this message translates to:
  /// **'شروط وأحكام الاستخدام'**
  String get legalTermsTitle;

  /// عنوان رأس وثيقة الشروط
  ///
  /// In ar, this message translates to:
  /// **'شروط وأحكام استخدام منصة حلقة | Halqa'**
  String get legalTermsHeroTitle;

  /// ملخص وثيقة الشروط
  ///
  /// In ar, this message translates to:
  /// **'تنظم هذه الوثيقة قواعد استخدام منصة حلقة، والتبادل المعرفي المجاني، والتوافق العمري والتعليمي، وسلوك الطلاب داخل المنصة.'**
  String get legalTermsSummary;

  /// وصف وثيقة الشروط في القائمة
  ///
  /// In ar, this message translates to:
  /// **'تعرف على شروط التسجيل وحقوق وواجبات المستخدمين وقواعد استخدام المنصة.'**
  String get legalTermsDescription;

  /// رابط قراءة الشروط
  ///
  /// In ar, this message translates to:
  /// **'قراءة الشروط والأحكام'**
  String get legalTermsRead;

  /// الشروط: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'مقدمة'**
  String get legalTermsS0Title;

  /// الشروط: نص القسم. «- » بند، «## » عنوان فرعي، «> » ملاحظة، «**مصطلح:**» عريض
  ///
  /// In ar, this message translates to:
  /// **'مرحبًا بك في منصة حلقة، وهي منصة تعليمية رقمية مستقلة تهدف إلى تعزيز التعلم التعاوني وتبادل المهارات والمعرفة بين طلاب المدارس من مختلف المراحل الدراسية.\nتتيح المنصة لكل طالب فرصة تعليم الآخرين مهارة يتقنها، مقابل تعلم مهارة أخرى يرغب في اكتسابها، دون أي مقابل مالي، وذلك من خلال المطابقة الذكية والجلسات التعليمية المنظمة.\nباستخدام المنصة، يلتزم المستخدم بقراءة الشروط والأحكام والسياسات ذات الصلة، والالتزام بالقواعد المعتمدة فيها.'**
  String get legalTermsS0Body;

  /// الشروط: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 1: التعريفات'**
  String get legalTermsS1Title;

  /// الشروط: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'> يقصد بالمصطلحات التالية المعاني الموضحة أمام كل منها:\n- **المنصة:** تطبيق حلقة | Halqa وجميع الخدمات والواجهات المرتبطة به.\n- **الطالب:** المستخدم المسجل الذي يستخدم المنصة لأغراض التعلم وتبادل المهارات.\n- **ولي الأمر:** الشخص المخول بالموافقة على مشاركة الطالب عندما تكون موافقته مطلوبة.\n- **مشرف المنصة:** الشخص المخول بمراجعة البلاغات ومتابعة سلامة الاستخدام.\n- **مدير النظام:** المسؤول عن إدارة إعدادات المنصة وحساباتها وصلاحياتها.\n- **التبادل المعرفي:** عملية تعليم طالب لزميله مهارة يتقنها مقابل تعلم مهارة أخرى.\n- **الجلسة:** لقاء تعليمي إلكتروني منظم داخل المنصة.\n- **المطابقة:** عملية اقتراح طالب متوافق من حيث العمر والمرحلة والجنس والمهارات والاهتمامات.'**
  String get legalTermsS1Body;

  /// الشروط: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 2: أهداف المنصة وطبيعة الخدمة'**
  String get legalTermsS2Title;

  /// الشروط: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'- تهدف حلقة إلى توفير بيئة تعليمية تشجع الطلاب على تبادل المعرفة.\n- تساعد المنصة في اكتشاف المهارات والمواهب وتطويرها.\n- تعزز التعلم من الأقران والتعاون والمسؤولية والثقة بالنفس.\n- تمثل المنصة وسيلة مساندة للتعلم، ولا تحل محل المعلم أو المدرسة أو المناهج التعليمية.\n- لا تضمن المنصة تحقيق نتيجة تعليمية محددة، وإنما توفر فرصًا للتعلم والتعاون.'**
  String get legalTermsS2Body;

  /// الشروط: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 3: الفئات المستهدفة وأهلية الاستخدام'**
  String get legalTermsS3Title;

  /// الشروط: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'> تستهدف المنصة طلاب المراحل الابتدائية والمتوسطة والثانوية.\n- يسجل الطالب باسم مستخدم وكلمة مرور، ويوثّق بريده الإلكتروني برمز تحقق.\n- يُطلب تاريخ الميلاد والمرحلة والصف والجنس للاستخدام الداخلي في المطابقة فقط.\n- تُطلب موافقة ولي الأمر وإقرار الطالب قبل البدء في استخدام المنصة.\n- اسم المدرسة اختياري، ولا يُشترط كود مدرسة للتسجيل.'**
  String get legalTermsS3Body;

  /// الشروط: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 4: الحساب وأمانه'**
  String get legalTermsS4Title;

  /// الشروط: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'- الطالب مسؤول عن سرية كلمة المرور وعدم مشاركتها مع أي شخص.\n- يجب أن تكون البيانات المدخلة صحيحة ومحدثة.\n- لا يجوز إنشاء أكثر من حساب للطالب الواحد، أو استخدام حساب شخص آخر.\n- يحق للمنصة إيقاف الحساب مؤقتًا أو نهائيًا عند مخالفة الشروط.'**
  String get legalTermsS4Body;

  /// الشروط: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 5: قواعد السلوك'**
  String get legalTermsS5Title;

  /// الشروط: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'- الاحترام المتبادل واستخدام لغة لائقة في جميع التفاعلات.\n- عدم مشاركة البيانات الشخصية أو وسائل التواصل الخاصة داخل المنصة.\n- عدم نشر محتوى مسيء أو مضلل أو مخالف للأنظمة.\n- الالتزام بالمواعيد المتفق عليها، وإبلاغ الطرف الآخر عند تعذر الحضور.\n- الإبلاغ عن أي سلوك غير لائق عبر أدوات الإبلاغ في المنصة.'**
  String get legalTermsS5Body;

  /// الشروط: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 6: تعديل الشروط'**
  String get legalTermsS6Title;

  /// الشروط: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'- يجوز تحديث هذه الشروط عند الحاجة، ويُشعَر المستخدمون بالتعديلات الجوهرية.\n- استمرار استخدام المنصة بعد التحديث يعني الموافقة على الشروط المعدلة.\n> للاستفسار عن هذه الشروط، تواصل مع فريق الدعم من «المساعدة والأمان والبلاغات» في حسابي.'**
  String get legalTermsS6Body;

  /// اسم وثيقة الخصوصية
  ///
  /// In ar, this message translates to:
  /// **'سياسة الخصوصية وحماية البيانات'**
  String get legalPrivacyTitle;

  /// عنوان رأس وثيقة الخصوصية
  ///
  /// In ar, this message translates to:
  /// **'سياسة الخصوصية وحماية البيانات — منصة حلقة'**
  String get legalPrivacyHeroTitle;

  /// ملخص وثيقة الخصوصية
  ///
  /// In ar, this message translates to:
  /// **'توضح هذه السياسة كيفية جمع البيانات واستخدامها وحمايتها، وصلاحيات الوصول، وحقوق الطلاب وأولياء الأمور.'**
  String get legalPrivacySummary;

  /// وصف وثيقة الخصوصية في القائمة
  ///
  /// In ar, this message translates to:
  /// **'تعرف على البيانات التي تجمعها المنصة وكيفية استخدامها وحمايتها.'**
  String get legalPrivacyDescription;

  /// رابط قراءة الخصوصية
  ///
  /// In ar, this message translates to:
  /// **'قراءة سياسة الخصوصية'**
  String get legalPrivacyRead;

  /// الخصوصية: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'مقدمة'**
  String get legalPrivacyS0Title;

  /// الخصوصية: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'توضح هذه السياسة كيفية تعامل منصة حلقة مع البيانات والمعلومات التي يقدمها المستخدمون أو تنتج عن استخدامهم للمنصة، والأغراض التي تستخدم من أجلها، والجهات المخولة بالوصول إليها، والحقوق المتعلقة بها.\nتهدف السياسة إلى توضيح ممارسات الخصوصية بطريقة مفهومة للطلاب وأولياء الأمور، مع مراعاة أن المنصة مخصصة لفئات عمرية مختلفة.'**
  String get legalPrivacyS0Body;

  /// الخصوصية: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 1: نطاق السياسة'**
  String get legalPrivacyS1Title;

  /// الخصوصية: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'- تسري هذه السياسة على الطلاب وأولياء الأمور ومشرفي المنصة ومديري النظام.\n- تشمل عمليات التسجيل والاستخدام والمطابقة والطلبات والجلسات والتقييمات والبلاغات.\n- تطبق السياسة على البيانات التي تتم معالجتها من خلال التطبيق والخدمات المرتبطة به.\n- يجب توضيح أي معالجة إضافية قبل تنفيذها.'**
  String get legalPrivacyS1Body;

  /// الخصوصية: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 2: أنواع البيانات التي قد تجمعها المنصة'**
  String get legalPrivacyS2Title;

  /// الخصوصية: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'> قد تشمل البيانات، بحسب الوظائف المستخدمة:\n## أ. بيانات الحساب\n- اسم المستخدم.\n- بيانات تسجيل الدخول.\n- معلومات التحقق المرتبطة بالحساب.\n## ب. بيانات التواصل\n- البريد الإلكتروني، لإرسال رمز التحقق واستعادة الحساب فقط.\n- حالة التحقق من البريد.\n> لا يظهر البريد لأي طالب، ولا يُطلب رقم الجوال.\n## ج. البيانات التعليمية\n- المرحلة الدراسية.\n- الصف الدراسي.\n- الفصل عند الحاجة.\n- اسم المدرسة إذا اختار الطالب تقديمه.\n- الاهتمامات والمقررات والمهارات.\n## د. بيانات المطابقة\n- المهارات التي يستطيع الطالب تعليمها.\n- المهارات التي يرغب في تعلمها.\n- تاريخ الميلاد والجنس، للاستخدام الداخلي في المطابقة فقط.\n## هـ. بيانات الاستخدام\n- طلبات التبادل والجلسات والتقييمات والبلاغات.'**
  String get legalPrivacyS2Body;

  /// الخصوصية: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 3: استخدام البيانات'**
  String get legalPrivacyS3Title;

  /// الخصوصية: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'- إنشاء الحساب وتأمينه والتحقق من وسيلة التواصل.\n- اقتراح مطابقات متوافقة في العمر والمرحلة والصف والجنس.\n- تنظيم طلبات التبادل والجلسات والتقييمات.\n- مراجعة البلاغات وحماية سلامة الطلاب.\n> لا تُستخدم البيانات لأغراض تجارية أو إعلانية.'**
  String get legalPrivacyS3Body;

  /// الخصوصية: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 4: بيانات لا تظهر للآخرين'**
  String get legalPrivacyS4Title;

  /// الخصوصية: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'> لا يظهر في الملف العام للطالب:\n- تاريخ الميلاد أو العمر الدقيق.\n- الجنس.\n- رقم الجوال أو البريد الإلكتروني.'**
  String get legalPrivacyS4Body;

  /// الخصوصية: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 5: الوصول إلى البيانات وحمايتها'**
  String get legalPrivacyS5Title;

  /// الخصوصية: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'- يقتصر الوصول على الجهات المخولة، وبقدر ما تتطلبه مهامها.\n- يطلع مشرف المنصة على البيانات اللازمة لمراجعة البلاغات فقط.\n- لا تُباع البيانات ولا تُشارك مع أي طرف خارجي لأغراض تسويقية.\n- تُحذف رسائل الجلسات بعد 90 يومًا، ومرفقاتها بعد 30 يومًا.\n- تُحذف البلاغات بعد سنة من إغلاقها.\n- يُحذف الحساب وبياناته فور طلب الطالب حذفه.'**
  String get legalPrivacyS5Body;

  /// الخصوصية: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 6: حقوق الطالب وولي الأمر'**
  String get legalPrivacyS6Title;

  /// الخصوصية: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'- الاطلاع على البيانات المسجلة وطلب تصحيحها.\n- طلب حذف الحساب وفق الإجراءات المعتمدة.\n- التواصل مع إدارة المنصة بشأن أي استفسار يتعلق بالخصوصية.'**
  String get legalPrivacyS6Body;

  /// اسم وثيقة الحماية
  ///
  /// In ar, this message translates to:
  /// **'سياسة حماية الطلاب وسلامة التفاعل'**
  String get legalSafetyTitle;

  /// عنوان رأس وثيقة الحماية
  ///
  /// In ar, this message translates to:
  /// **'سياسة حماية الطلاب وسلامة التفاعل — منصة حلقة'**
  String get legalSafetyHeroTitle;

  /// ملخص وثيقة الحماية
  ///
  /// In ar, this message translates to:
  /// **'تحدد هذه السياسة قواعد السلامة، والفصل بين المجموعات، والتوافق العمري، والسلوكيات المقبولة والمحظورة، وآليات الإبلاغ.'**
  String get legalSafetySummary;

  /// وصف وثيقة الحماية في القائمة
  ///
  /// In ar, this message translates to:
  /// **'تعرف على قواعد السلوك ومنع الإساءة والتنمر وآلية الإبلاغ عن المخالفات.'**
  String get legalSafetyDescription;

  /// رابط قراءة الحماية
  ///
  /// In ar, this message translates to:
  /// **'قراءة سياسة حماية الطلاب'**
  String get legalSafetyRead;

  /// الحماية: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'مقدمة'**
  String get legalSafetyS0Title;

  /// الحماية: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'تضع منصة حلقة سلامة الطلاب في مقدمة أولوياتها، وتسعى إلى توفير بيئة تعليمية رقمية تشجع التعاون والاحترام وتبادل المعرفة، وتحد من فرص الإساءة أو الاستغلال أو التواصل غير المناسب.\nتسري هذه السياسة على جميع الطلاب والمستخدمين والمشرفين والمسؤولين.'**
  String get legalSafetyS0Body;

  /// الحماية: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 1: مبادئ حماية الطلاب'**
  String get legalSafetyS1Title;

  /// الحماية: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'- احترام كرامة جميع الطلاب وحقوقهم.\n- حماية الخصوصية والبيانات الشخصية.\n- منع التنمر والإساءة والتحرش والاستغلال.\n- توفير وسائل واضحة للإبلاغ وطلب المساعدة.\n- التعامل الجاد مع المخاطر والبلاغات.\n- مراعاة اختلاف الأعمار والقدرات والاحتياجات التعليمية.\n- عدم استخدام المنصة للتواصل الشخصي خارج أهداف التعلم.'**
  String get legalSafetyS1Body;

  /// الحماية: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 2: الفصل بين الطلاب والطالبات'**
  String get legalSafetyS2Title;

  /// الحماية: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'- يختار الطالب الجنس ضمن بيانات التسجيل المطلوبة.\n- تستخدم هذه المعلومة داخليًا لتنظيم المطابقات.\n- تكون مطابقات الطلاب الذكور منفصلة عن مطابقات الطالبات.\n- يمنع إنشاء مطابقة أو تبادل مختلط.\n- يجب تطبيق الفصل في البحث ونتائج المطابقة واختيار المشاركين والجلسات.\n- لا يظهر الجنس في الملف العام.\n- يجب معالجة تصحيح البيانات الحساسة وفق آلية تحقق مناسبة، وليس من خلال تغيير عشوائي في الملف العام.'**
  String get legalSafetyS2Body;

  /// الحماية: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 3: التوافق العمري'**
  String get legalSafetyS3Title;

  /// الحماية: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'- يجب ألا يتجاوز فرق العمر بين طرفي التبادل 24 شهرًا تقويميًا.\n- يعتمد الحساب على تاريخ الميلاد المسجل.\n- تعطى الأولوية للصف نفسه.\n- يمكن أن تشمل المطابقة الصفوف المتجاورة داخل المرحلة نفسها عند تحقق شروط الأهلية.\n- لا تتم المطابقة التلقائية بين مراحل تعليمية مختلفة.\n- لا يجوز تجاوز شرط العمر بسبب ارتفاع درجة تشابه المهارات.\n- لا تظهر تواريخ الميلاد أو الأعمار الدقيقة للطلاب الآخرين.'**
  String get legalSafetyS3Body;

  /// الحماية: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 4: السلوكيات المحظورة'**
  String get legalSafetyS4Title;

  /// الحماية: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'- التنمر أو السخرية أو الإساءة بأي شكل.\n- طلب بيانات شخصية أو صور أو وسائل تواصل خارج المنصة.\n- محاولة نقل التواصل أو الجلسات إلى خارج المنصة.\n- ترتيب لقاءات حضورية، فالجلسات إلكترونية داخل المنصة فقط.\n- طلب مقابل مالي أو هدايا مقابل التعليم.'**
  String get legalSafetyS4Body;

  /// الحماية: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 5: الإبلاغ والمعالجة'**
  String get legalSafetyS5Title;

  /// الحماية: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'- يستطيع الطالب الإبلاغ عن أي سلوك مقلق من داخل الجلسة أو الملف أو الطلب.\n- يراجع فريق حلقة البلاغات بسرية وجدية.\n- قد يُقيَّد الحساب المخالف مؤقتًا أثناء المراجعة.\n- تُتخذ الإجراءات المناسبة وفق خطورة المخالفة، وقد تصل إلى إيقاف الحساب.'**
  String get legalSafetyS5Body;

  /// اسم وثيقة الجلسات
  ///
  /// In ar, this message translates to:
  /// **'سياسة الجلسات والتبادل المعرفي'**
  String get legalSessionsTitle;

  /// عنوان رأس وثيقة الجلسات
  ///
  /// In ar, this message translates to:
  /// **'سياسة الجلسات والتبادل المعرفي — منصة حلقة'**
  String get legalSessionsHeroTitle;

  /// ملخص وثيقة الجلسات
  ///
  /// In ar, this message translates to:
  /// **'تنظم هذه السياسة طلبات التبادل المعرفي، ومبدأ التعليم أولًا، والجلسات الإلكترونية، والحضور، والتقييم.'**
  String get legalSessionsSummary;

  /// وصف وثيقة الجلسات في القائمة
  ///
  /// In ar, this message translates to:
  /// **'تعرف على قواعد التبادل المجاني ومدة الجلسات والحضور والتقييم.'**
  String get legalSessionsDescription;

  /// رابط قراءة الجلسات
  ///
  /// In ar, this message translates to:
  /// **'قراءة سياسة الجلسات'**
  String get legalSessionsRead;

  /// الجلسات: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'مقدمة'**
  String get legalSessionsS0Title;

  /// الجلسات: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'تعتمد منصة حلقة على مبدأ التعلم من الأقران، بحيث يقدم كل طالب مهارة أو معرفة يستطيع مشاركتها، مقابل تعلم مهارة أخرى يرغب في اكتسابها.\nتهدف هذه السياسة إلى تنظيم الطلبات والجلسات والتقييم والنزاهة، وضمان وضوح التزامات جميع المشاركين.'**
  String get legalSessionsS0Body;

  /// الجلسات: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 1: مبدأ التبادل المجاني'**
  String get legalSessionsS1Title;

  /// الجلسات: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'- جميع عمليات التبادل المعرفي داخل حلقة مجانية بالكامل.\n- لا يجوز طلب أو تقديم مبالغ مالية مقابل التعليم.\n- يمنع تقديم خدمات تجارية أو عروض مدفوعة من خلال التبادل.\n- لا تمثل النقاط أو الأوسمة أو النجوم مقابلًا ماليًا أو حقًا في الحصول على أموال.\n- يقوم التبادل على المنفعة التعليمية المتبادلة.'**
  String get legalSessionsS1Body;

  /// الجلسات: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 2: المهارات والمقررات'**
  String get legalSessionsS2Title;

  /// الجلسات: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'- يستطيع الطالب إضافة مهارة يتقنها ويستطيع تعليمها.\n- يستطيع تحديد مهارة أخرى يرغب في تعلمها.\n- يجب تحديد مستوى المهارة والموضوعات التي تشملها.\n- يجب أن تكون المهارة مناسبة لعمر ومستوى المشاركين.\n- قد تخضع المهارات الجديدة لمراجعة قبل ظهورها في نتائج المطابقة.\n- لا يجوز تقديم معلومات مضللة عن المهارة أو مستوى إتقانها.\n- يجب تحديد ما سيقدمه كل طرف بوضوح قبل إرسال الطلب.'**
  String get legalSessionsS2Body;

  /// الجلسات: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 3: شروط أهلية التبادل'**
  String get legalSessionsS3Title;

  /// الجلسات: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'> لا يسمح بإنشاء مطابقة إلا عند تحقق الشروط الآتية:\n- اجتياز شروط الأهلية والتحقق اللازمة.\n- توافق الطرفين من حيث الجنس.\n- ألا يتجاوز فرق العمر بين الطرفين 24 شهرًا تقويميًا.\n- توافق المرحلة والصف وفق قواعد المطابقة.\n- وضوح المهارة المعروضة والمهارة المطلوبة.\n- عدم وجود قيد يمنع أحد الطرفين من المشاركة.\n> تطبق شروط الأهلية قبل إظهار التطابقات أو تأكيد الطلبات.'**
  String get legalSessionsS3Body;

  /// الجلسات: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 4: نوع التبادل'**
  String get legalSessionsS4Title;

  /// الجلسات: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'- التبادل ثنائي فقط: طالب واحد مع طالب واحد، ولا توجد مجموعات.\n- يبدأ مرسل الطلب بتعليم مهارته أولًا، ثم يعلّمه الطرف الآخر.\n- الجلسات إلكترونية داخل المنصة فقط، ولا توجد لقاءات حضورية.\n- تجري الجلسة في شات داخل المنصة: نص، ورسائل صوتية حتى دقيقتين، وصور، وملفات حتى 10 ميجابايت، بلا فيديو.'**
  String get legalSessionsS4Body;

  /// الجلسات: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 5: الطلب والموعد'**
  String get legalSessionsS5Title;

  /// الجلسات: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'- يحدد الطلب المهارة التي يعلّمها المرسل، والمهارة التي يريد تعلمها.\n- يتضمن الطلب موعدًا واحدًا بتاريخ مستقبلي ووقت بداية، ومدة الجلسة ثابتة 60 دقيقة.\n- يكتب المرسل من 1 إلى 3 أهداف للجلسة حتى يستعد الطرفان.\n- يمكن إرفاق رسالة اختيارية مع الطلب.\n- يقبل المستلم التبادل والموعد معًا، أو يرفض الطلب كاملًا مع ذكر السبب.'**
  String get legalSessionsS5Body;

  /// الجلسات: عنوان القسم
  ///
  /// In ar, this message translates to:
  /// **'المادة 6: الحضور والتقييم'**
  String get legalSessionsS6Title;

  /// الجلسات: نص القسم
  ///
  /// In ar, this message translates to:
  /// **'- يلتزم الطرفان بالحضور في الموعد المحدد.\n- التقييم بعد الجلسة إلزامي للطرفين.\n- لا يظهر التقييم إلا بعد أن يرسل الطرفان تقييمهما.\n- يجب أن يكون التقييم صادقًا ومحترمًا ومتعلقًا بالجلسة فقط.'**
  String get legalSessionsS6Body;

  /// تبويب الرئيسية في شريط التنقل
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get navHome;

  /// تبويب مهاراتي
  ///
  /// In ar, this message translates to:
  /// **'مهاراتي'**
  String get navSkills;

  /// تبويب التطابقات (الدائرة الوسطى)
  ///
  /// In ar, this message translates to:
  /// **'التطابقات'**
  String get navMatches;

  /// تبويب إنجازاتي
  ///
  /// In ar, this message translates to:
  /// **'إنجازاتي'**
  String get navAchievements;

  /// تبويب حسابي
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get navAccount;

  /// سطر تحت الشعار في رأس الرئيسية وحسابي
  ///
  /// In ar, this message translates to:
  /// **'Halqa | منصة تبادل المهارات'**
  String get brandTagline;

  /// زر الإشعارات في الرأس
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get notificationsTooltip;

  /// المرحلة ثم الصف في سطر واحد
  ///
  /// In ar, this message translates to:
  /// **'{stage} • {grade}'**
  String stageGradeLine(String stage, String grade);

  /// اسم الصف مسبوقاً بكلمة الصف، مثل «الصف الثاني ثانوي»
  ///
  /// In ar, this message translates to:
  /// **'الصف {grade}'**
  String gradeWithPrefix(String grade);

  /// زر إعادة التحميل بعد خطأ
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retry;

  /// رسالة فشل تحميل محتوى الصفحة
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل البيانات'**
  String get loadError;

  /// ترحيب بطاقة الرئيسية
  ///
  /// In ar, this message translates to:
  /// **'أهلاً، {name}'**
  String homeGreeting(String name);

  /// عدد الطلبات الواردة في بطاقة الترحيب
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{طلب واحد} other{{count} طلبات}}'**
  String homeRequestsCount(int count);

  /// عنوان مهارات الطالب التي يعلّمها
  ///
  /// In ar, this message translates to:
  /// **'أستطيع تعليمها:'**
  String get homeCanTeach;

  /// عنوان المهارات التي يريد تعلمها
  ///
  /// In ar, this message translates to:
  /// **'أريد تعلمها:'**
  String get homeWantToLearn;

  /// وسم بطاقة التطابق في الرئيسية
  ///
  /// In ar, this message translates to:
  /// **'التطابق الذكي المرجّح'**
  String get homeSmartMatchBadge;

  /// عدد فرص التبادل المتاحة
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{فرصة واحدة متاحة} other{{count} فرص متاحة}}'**
  String homeOpportunities(int count);

  /// عنوان بطاقة التطابق، يخاطب الطالب حسب جنسه
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تبادل ثنائي متوافق معكِ} other{تبادل ثنائي متوافق معك}}'**
  String homeHeroTitle(String gender);

  /// وصف بطاقة التطابق
  ///
  /// In ar, this message translates to:
  /// **'تبادل معرفي ثنائي مجاني وآمن بين طالبين عبر الإنترنت وفق ضوابط المنصة.'**
  String get homeHeroBody;

  /// زر بطاقة التطابق
  ///
  /// In ar, this message translates to:
  /// **'اكتشف فرص التبادل'**
  String get homeDiscoverButton;

  /// عنوان قسم المقترحين
  ///
  /// In ar, this message translates to:
  /// **'زملاء مناسبون للتبادل'**
  String get homeSuggestionsTitle;

  /// وصف قسم المقترحين
  ///
  /// In ar, this message translates to:
  /// **'اكتشف طلابًا يمتلكون مهارات يمكنك تعلمها، وشاركهم مهاراتك'**
  String get homeSuggestionsSubtitle;

  /// رابط عرض كل العناصر
  ///
  /// In ar, this message translates to:
  /// **'عرض الكل'**
  String get viewAll;

  /// نوع التطابق: كل طرف يعلّم الآخر
  ///
  /// In ar, this message translates to:
  /// **'تبادل متبادل'**
  String get matchMutual;

  /// نوع التطابق: من طرف واحد
  ///
  /// In ar, this message translates to:
  /// **'تطابق أحادي'**
  String get matchOneWay;

  /// وسم التوافق في بطاقة المقترح
  ///
  /// In ar, this message translates to:
  /// **'متوافق عمريًا ودراسيًا'**
  String get matchCompatible;

  /// سطر ما يعلّمه المقترح في بطاقته
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تُعلّم: {skills}} other{يُعلّم: {skills}}}'**
  String matchSuggestionTeaches(String gender, String skills);

  /// سطر ما يتعلمه المقترح في بطاقته
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تتعلم: {skills}} other{يتعلم: {skills}}}'**
  String matchSuggestionLearns(String gender, String skills);

  /// زر بطاقة المقترح
  ///
  /// In ar, this message translates to:
  /// **'عرض تفاصيل التطابق'**
  String get matchViewDetails;

  /// وصف شارة التوثيق لقارئ الشاشة
  ///
  /// In ar, this message translates to:
  /// **'حساب موثق'**
  String get accountVerified;

  /// سطر اسم المدرسة في بطاقة الحساب
  ///
  /// In ar, this message translates to:
  /// **'اسم المدرسة: {school}'**
  String accountSchoolLine(String school);

  /// عند عدم إدخال اسم المدرسة
  ///
  /// In ar, this message translates to:
  /// **'اختياري (غير محدد)'**
  String get accountSchoolNotSet;

  /// إحصائية عدد التبادلات
  ///
  /// In ar, this message translates to:
  /// **'تبادلات'**
  String get accountStatExchanges;

  /// إحصائية نقاط الإنجاز
  ///
  /// In ar, this message translates to:
  /// **'نقطة إنجاز'**
  String get accountStatPoints;

  /// إحصائية التقييم
  ///
  /// In ar, this message translates to:
  /// **'التقييم'**
  String get accountStatRating;

  /// بدل التقييم لطالب لم يُقيَّم بعد
  ///
  /// In ar, this message translates to:
  /// **'جديد'**
  String get ratingNew;

  /// صف في حسابي
  ///
  /// In ar, this message translates to:
  /// **'إكمال الملف والأوقات المتاحة'**
  String get accountCompleteProfile;

  /// صف طلبات التبادل مع عدد الواردة
  ///
  /// In ar, this message translates to:
  /// **'طلبات التبادل ({count} واردة)'**
  String accountExchangeRequests(int count);

  /// صف في حسابي
  ///
  /// In ar, this message translates to:
  /// **'جلسات التعلم النشطة'**
  String get accountActiveSessions;

  /// صف في حسابي وعنوان صفحة الإعدادات
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات والخصوصية'**
  String get accountSettings;

  /// No description provided for @adminNavHome.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get adminNavHome;

  /// No description provided for @adminNavStudents.
  ///
  /// In ar, this message translates to:
  /// **'الطلاب'**
  String get adminNavStudents;

  /// No description provided for @adminNavReports.
  ///
  /// In ar, this message translates to:
  /// **'البلاغات'**
  String get adminNavReports;

  /// No description provided for @adminNavSettings.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get adminNavSettings;

  /// No description provided for @adminHomeTitle.
  ///
  /// In ar, this message translates to:
  /// **'لوحة المدير'**
  String get adminHomeTitle;

  /// No description provided for @adminHomeNothingWaiting.
  ///
  /// In ar, this message translates to:
  /// **'لا شيء ينتظر مراجعتك الآن.'**
  String get adminHomeNothingWaiting;

  /// No description provided for @adminHomeStudentsSection.
  ///
  /// In ar, this message translates to:
  /// **'الطلاب'**
  String get adminHomeStudentsSection;

  /// No description provided for @adminHomeExchangesSection.
  ///
  /// In ar, this message translates to:
  /// **'التبادلات'**
  String get adminHomeExchangesSection;

  /// No description provided for @adminHomeReviewSection.
  ///
  /// In ar, this message translates to:
  /// **'الإشراف'**
  String get adminHomeReviewSection;

  /// No description provided for @adminStatStudents.
  ///
  /// In ar, this message translates to:
  /// **'إجمالي الطلاب'**
  String get adminStatStudents;

  /// No description provided for @adminStatNewWeek.
  ///
  /// In ar, this message translates to:
  /// **'جدد هذا الأسبوع'**
  String get adminStatNewWeek;

  /// No description provided for @adminStatMale.
  ///
  /// In ar, this message translates to:
  /// **'طلاب'**
  String get adminStatMale;

  /// No description provided for @adminStatFemale.
  ///
  /// In ar, this message translates to:
  /// **'طالبات'**
  String get adminStatFemale;

  /// No description provided for @adminStatUpcomingSessions.
  ///
  /// In ar, this message translates to:
  /// **'جلسات قادمة'**
  String get adminStatUpcomingSessions;

  /// No description provided for @adminStatCompletedSessions.
  ///
  /// In ar, this message translates to:
  /// **'جلسات مكتملة'**
  String get adminStatCompletedSessions;

  /// No description provided for @adminStatPendingRequests.
  ///
  /// In ar, this message translates to:
  /// **'طلبات منتظرة'**
  String get adminStatPendingRequests;

  /// No description provided for @adminStatOpenReports.
  ///
  /// In ar, this message translates to:
  /// **'بلاغات مفتوحة'**
  String get adminStatOpenReports;

  /// No description provided for @adminStatOpenSupport.
  ///
  /// In ar, this message translates to:
  /// **'طلبات دعم مفتوحة'**
  String get adminStatOpenSupport;

  /// No description provided for @adminStatSuspended.
  ///
  /// In ar, this message translates to:
  /// **'حسابات موقوفة'**
  String get adminStatSuspended;

  /// No description provided for @adminSignOutTitle.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج من لوحة المدير؟'**
  String get adminSignOutTitle;

  /// No description provided for @adminSignOutBody.
  ///
  /// In ar, this message translates to:
  /// **'ستحتاج إلى بيانات الدخول للعودة.'**
  String get adminSignOutBody;

  /// No description provided for @adminReportsTitle.
  ///
  /// In ar, this message translates to:
  /// **'البلاغات والدعم'**
  String get adminReportsTitle;

  /// No description provided for @adminReportsOpen.
  ///
  /// In ar, this message translates to:
  /// **'مفتوحة'**
  String get adminReportsOpen;

  /// No description provided for @adminReportsClosed.
  ///
  /// In ar, this message translates to:
  /// **'مغلقة'**
  String get adminReportsClosed;

  /// No description provided for @adminReportsEmptyOpenTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد بلاغات مفتوحة'**
  String get adminReportsEmptyOpenTitle;

  /// No description provided for @adminReportsEmptyOpenBody.
  ///
  /// In ar, this message translates to:
  /// **'كل البلاغات تمت مراجعتها.'**
  String get adminReportsEmptyOpenBody;

  /// No description provided for @adminReportsEmptyClosedTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد بلاغات مغلقة'**
  String get adminReportsEmptyClosedTitle;

  /// No description provided for @adminReportsEmptyClosedBody.
  ///
  /// In ar, this message translates to:
  /// **'البلاغات التي تغلقها تظهر هنا.'**
  String get adminReportsEmptyClosedBody;

  /// No description provided for @adminReportReporter.
  ///
  /// In ar, this message translates to:
  /// **'المُبلِّغ'**
  String get adminReportReporter;

  /// No description provided for @adminReportDeletedAccount.
  ///
  /// In ar, this message translates to:
  /// **'حساب محذوف'**
  String get adminReportDeletedAccount;

  /// No description provided for @adminReportSuspended.
  ///
  /// In ar, this message translates to:
  /// **'موقوف'**
  String get adminReportSuspended;

  /// عدد البلاغات المفتوحة على الطالب نفسه
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{بلاغ مفتوح} =2{بلاغان مفتوحان} few{{count} بلاغات مفتوحة} other{{count} بلاغًا مفتوحًا}}'**
  String adminReportOpenCount(int count);

  /// وقت إغلاق البلاغ النسبي مثل «منذ ساعة»
  ///
  /// In ar, this message translates to:
  /// **'أُغلق {time}'**
  String adminReportClosedAt(String time);

  /// No description provided for @adminReportClose.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق البلاغ'**
  String get adminReportClose;

  /// No description provided for @adminReportViewChat.
  ///
  /// In ar, this message translates to:
  /// **'عرض المحادثة'**
  String get adminReportViewChat;

  /// No description provided for @adminReportNoChats.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد محادثات بينهما'**
  String get adminReportNoChats;

  /// No description provided for @adminChatTitle.
  ///
  /// In ar, this message translates to:
  /// **'محادثة البلاغ'**
  String get adminChatTitle;

  /// No description provided for @adminChatReadOnly.
  ///
  /// In ar, this message translates to:
  /// **'للقراءة فقط، وتظهر محادثات الطالبين مع بعضهما فقط.'**
  String get adminChatReadOnly;

  /// No description provided for @adminChatReporter.
  ///
  /// In ar, this message translates to:
  /// **'صاحب البلاغ'**
  String get adminChatReporter;

  /// No description provided for @adminChatReported.
  ///
  /// In ar, this message translates to:
  /// **'المُبلَّغ عنه'**
  String get adminChatReported;

  /// No description provided for @adminChatCancelled.
  ///
  /// In ar, this message translates to:
  /// **'ملغاة'**
  String get adminChatCancelled;

  /// No description provided for @adminChatLoadFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل الرسائل. اضغط على الجلسة للمحاولة مجددًا.'**
  String get adminChatLoadFailed;

  /// No description provided for @adminChatScreenshot.
  ///
  /// In ar, this message translates to:
  /// **'أخذ {name} لقطة شاشة'**
  String adminChatScreenshot(String name);

  /// No description provided for @adminReportSuspend.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف الحساب'**
  String get adminReportSuspend;

  /// No description provided for @adminReportUnsuspend.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الإيقاف'**
  String get adminReportUnsuspend;

  /// No description provided for @adminSuspendConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف حساب {username}؟'**
  String adminSuspendConfirmTitle(String username);

  /// No description provided for @adminSuspendConfirmBody.
  ///
  /// In ar, this message translates to:
  /// **'سيخرج من التطبيق خلال دقيقة، وتُلغى طلباته المنتظرة وجلساته القادمة ويصل لزملائه إشعار بالإلغاء. يمكنك إلغاء الإيقاف لاحقًا.'**
  String get adminSuspendConfirmBody;

  /// No description provided for @adminSuspendCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get adminSuspendCancel;

  /// No description provided for @adminReportClosedDone.
  ///
  /// In ar, this message translates to:
  /// **'تم إغلاق البلاغ'**
  String get adminReportClosedDone;

  /// No description provided for @adminSuspendDone.
  ///
  /// In ar, this message translates to:
  /// **'تم إيقاف الحساب'**
  String get adminSuspendDone;

  /// No description provided for @adminUnsuspendDone.
  ///
  /// In ar, this message translates to:
  /// **'تم إلغاء إيقاف الحساب'**
  String get adminUnsuspendDone;

  /// No description provided for @adminActionFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تنفيذ الإجراء، حاول مرة أخرى.'**
  String get adminActionFailed;

  /// صف في حسابي
  ///
  /// In ar, this message translates to:
  /// **'المساعدة والأمان والبلاغات'**
  String get accountHelp;

  /// ملاحظة أسفل حسابي
  ///
  /// In ar, this message translates to:
  /// **'حسابك محمي بضوابط السلامة والخصوصية؛ لا تظهر بيانات الاتصال الخاصة أو تاريخ الميلاد لأي طالب.'**
  String get accountProtectedNote;

  /// زر المساعدة في رأس الإعدادات
  ///
  /// In ar, this message translates to:
  /// **'المساعدة'**
  String get settingsHelpTooltip;

  /// زر تعديل الملف في الإعدادات
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get settingsEdit;

  /// عنوان بطاقة وسيلة التواصل
  ///
  /// In ar, this message translates to:
  /// **'وسيلة التواصل الموثقة'**
  String get settingsContactTitle;

  /// وسم التوثيق
  ///
  /// In ar, this message translates to:
  /// **'موثق'**
  String get settingsVerifiedTag;

  /// تسمية نوع الوسيلة
  ///
  /// In ar, this message translates to:
  /// **'الوسيلة المعتمدة'**
  String get settingsContactMethodLabel;

  /// تسمية الرقم أو البريد
  ///
  /// In ar, this message translates to:
  /// **'بيانات التواصل الموثقة'**
  String get settingsContactValueLabel;

  /// تسمية حالة التوثيق
  ///
  /// In ar, this message translates to:
  /// **'حالة التوثيق'**
  String get settingsContactStatusLabel;

  /// قيمة حالة التوثيق
  ///
  /// In ar, this message translates to:
  /// **'موثق عبر رمز التحقق (OTP)'**
  String get settingsContactStatusValue;

  /// زر تغيير وسيلة التواصل
  ///
  /// In ar, this message translates to:
  /// **'تغيير البريد الإلكتروني'**
  String get settingsChangeContact;

  /// ملاحظة أسفل بطاقة وسيلة التواصل
  ///
  /// In ar, this message translates to:
  /// **'يُستخدم البريد الإلكتروني كوسيلة توثيق للحساب، ويتطلب تغييره التحقق عبر رمز OTP ولا يظهر للطلاب.'**
  String get settingsContactNote;

  /// عنوان بطاقة استعادة الحساب
  ///
  /// In ar, this message translates to:
  /// **'أمان الحساب'**
  String get settingsAccountDataTitle;

  /// صف الاستعادة
  ///
  /// In ar, this message translates to:
  /// **'استعادة اسم المستخدم أو كلمة المرور'**
  String get settingsRecovery;

  /// وصف صف الاستعادة
  ///
  /// In ar, this message translates to:
  /// **'استعادة ذاتية عبر OTP لوسيلة التواصل الموثقة'**
  String get settingsRecoveryHint;

  /// عنوان بطاقة الإشعارات
  ///
  /// In ar, this message translates to:
  /// **'تفضيلات الإشعارات'**
  String get settingsNotificationsTitle;

  /// خيار إشعار
  ///
  /// In ar, this message translates to:
  /// **'توصيات التطابق الذكي'**
  String get settingsNotifyMatches;

  /// وصف خيار الإشعار
  ///
  /// In ar, this message translates to:
  /// **'تنبيه عند توفر شريك تعلم متوافق'**
  String get settingsNotifyMatchesHint;

  /// خيار إشعار
  ///
  /// In ar, this message translates to:
  /// **'طلبات التبادل والردود'**
  String get settingsNotifyRequests;

  /// وصف خيار الإشعار
  ///
  /// In ar, this message translates to:
  /// **'إشعار فوري عند قبول أو رفض طلب'**
  String get settingsNotifyRequestsHint;

  /// خيار إشعار
  ///
  /// In ar, this message translates to:
  /// **'تذكير الجلسات (60 دقيقة)'**
  String get settingsNotifySessions;

  /// وصف خيار الإشعار
  ///
  /// In ar, this message translates to:
  /// **'تنبيه قبل موعد الجلسة بـ 15 دقيقة'**
  String get settingsNotifySessionsHint;

  /// عنوان بطاقة الخصوصية
  ///
  /// In ar, this message translates to:
  /// **'الخصوصية والأمان'**
  String get settingsPrivacyTitle;

  /// ملاحظة الخصوصية
  ///
  /// In ar, this message translates to:
  /// **'يُستخدم الجنس داخليًا للفصل بين الطلاب مع الالتزام بالتوافق العمري (≤ 24 شهرًا)، ويبقى الجنس وتاريخ الميلاد وبيانات التواصل مخفية في الملف العام.'**
  String get settingsPrivacyNote;

  /// خيار ثابت لا يتغير
  ///
  /// In ar, this message translates to:
  /// **'إظهار التقييمات بعد إكمال الطرفين'**
  String get settingsRatingsAfterBoth;

  /// وصف الخيار الثابت
  ///
  /// In ar, this message translates to:
  /// **'مفعل تلقائياً لضمان النزاهة'**
  String get settingsRatingsAfterBothHint;

  /// خيار خصوصية
  ///
  /// In ar, this message translates to:
  /// **'الظهور في نتائج التطابق الذكي'**
  String get settingsShowInMatching;

  /// وصف خيار الخصوصية
  ///
  /// In ar, this message translates to:
  /// **'السماح للنظام بترشيحك للطلاب المتوافقين'**
  String get settingsShowInMatchingHint;

  /// رابط الوثائق
  ///
  /// In ar, this message translates to:
  /// **'الوثائق والسياسات المعتمدة'**
  String get settingsDocuments;

  /// وصف رابط الوثائق
  ///
  /// In ar, this message translates to:
  /// **'الشروط، الخصوصية، حماية الطلاب، والجلسات'**
  String get settingsDocumentsHint;

  /// رابط الشروط
  ///
  /// In ar, this message translates to:
  /// **'الشروط والأحكام والموافقات'**
  String get settingsTermsConsents;

  /// رابط مركز المساعدة
  ///
  /// In ar, this message translates to:
  /// **'مركز المساعدة والأمان والبلاغات'**
  String get settingsHelpCenter;

  /// زر تسجيل الخروج
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get signOut;

  /// No description provided for @deleteAccount.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب'**
  String get deleteAccount;

  /// No description provided for @deleteAccountConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب نهائيًا؟'**
  String get deleteAccountConfirmTitle;

  /// No description provided for @deleteAccountConfirmBody.
  ///
  /// In ar, this message translates to:
  /// **'سيُحذف حسابك وملفك ومهاراتك وطلباتك وجلساتك ورسائلك، ولا يمكن التراجع عن ذلك.'**
  String get deleteAccountConfirmBody;

  /// No description provided for @deleteAccountCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get deleteAccountCancel;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In ar, this message translates to:
  /// **'حذف نهائيًا'**
  String get deleteAccountConfirm;

  /// No description provided for @deleteAccountFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر حذف الحساب، حاول مرة أخرى'**
  String get deleteAccountFailed;

  /// رسالة عند عدم وجود نتائج للبحث
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج مطابقة لبحثك'**
  String get exploreNoResults;

  /// مهارة متاحة لكل المراحل
  ///
  /// In ar, this message translates to:
  /// **'جميع المراحل'**
  String get stagesAll;

  /// مرحلتان معاً
  ///
  /// In ar, this message translates to:
  /// **'المرحلة {first} و{second}'**
  String stagesPair(String first, String second);

  /// صفة المرحلة في عبارة مركبة
  ///
  /// In ar, this message translates to:
  /// **'الابتدائية'**
  String get stageAdjPrimary;

  /// صفة المرحلة في عبارة مركبة
  ///
  /// In ar, this message translates to:
  /// **'المتوسطة'**
  String get stageAdjIntermediate;

  /// صفة المرحلة في عبارة مركبة
  ///
  /// In ar, this message translates to:
  /// **'الثانوية'**
  String get stageAdjSecondary;

  /// فاصل عناصر القائمة في سطر واحد
  ///
  /// In ar, this message translates to:
  /// **'، '**
  String get listSeparator;

  /// عنوان صفحة الملف العام لطالب
  ///
  /// In ar, this message translates to:
  /// **'الملف الشخصي للطالب'**
  String get studentProfileTitle;

  /// No description provided for @studentProfileAbout.
  ///
  /// In ar, this message translates to:
  /// **'نبذة عني'**
  String get studentProfileAbout;

  /// No description provided for @studentProfileTeachTitle.
  ///
  /// In ar, this message translates to:
  /// **'المهارات التي أستطيع تعليمها'**
  String get studentProfileTeachTitle;

  /// No description provided for @studentProfileLearnTitle.
  ///
  /// In ar, this message translates to:
  /// **'المهارات التي أرغب في تعلمها'**
  String get studentProfileLearnTitle;

  /// No description provided for @studentProfileActivityTitle.
  ///
  /// In ar, this message translates to:
  /// **'نشاطي في حلقة'**
  String get studentProfileActivityTitle;

  /// No description provided for @studentProfileSessionsStat.
  ///
  /// In ar, this message translates to:
  /// **'جلسة مكتملة'**
  String get studentProfileSessionsStat;

  /// No description provided for @studentProfileSkillsStat.
  ///
  /// In ar, this message translates to:
  /// **'مهارات يشاركها'**
  String get studentProfileSkillsStat;

  /// No description provided for @studentProfilePointsStat.
  ///
  /// In ar, this message translates to:
  /// **'نقطة مكتسبة'**
  String get studentProfilePointsStat;

  /// No description provided for @exchangeHowTitle.
  ///
  /// In ar, this message translates to:
  /// **'كيف يتم التبادل؟'**
  String get exchangeHowTitle;

  /// No description provided for @exchangeRuleFree.
  ///
  /// In ar, this message translates to:
  /// **'التبادل مجاني بالكامل'**
  String get exchangeRuleFree;

  /// No description provided for @exchangeRuleOnline.
  ///
  /// In ar, this message translates to:
  /// **'الجلسات إلكترونية داخل منصة حلقة'**
  String get exchangeRuleOnline;

  /// No description provided for @exchangeRuleDuration.
  ///
  /// In ar, this message translates to:
  /// **'مدة الجلسة 60 دقيقة'**
  String get exchangeRuleDuration;

  /// جنس الطالب الحالي
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{التبادل ثنائي بين طالبتين فقط} other{التبادل ثنائي بين طالبين فقط}}'**
  String exchangeRulePair(String gender);

  /// No description provided for @exchangeRuleSenderFirst.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{الطالبة التي ترسل طلب التبادل تعلّم أولًا ثم تتعلم المهارة المقابلة.} other{الطالب الذي يرسل طلب التبادل يعلّم أولًا ثم يتعلم المهارة المقابلة.}}'**
  String exchangeRuleSenderFirst(String gender);

  /// No description provided for @sendExchangeRequest.
  ///
  /// In ar, this message translates to:
  /// **'إرسال طلب تبادل'**
  String get sendExchangeRequest;

  /// No description provided for @studentProfileCtaCaption.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{ابدئي رحلة تبادل المعرفة وتعلّمي مهارة جديدة مع زميلتك} other{ابدأ رحلة تبادل المعرفة وتعلّم مهارة جديدة مع زميلك}}'**
  String studentProfileCtaCaption(String gender);

  /// جنس الطالب الحالي
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اتفقي مع زميلتك على تبادل المهارات والمعرفة} other{اتفق مع زميلك على تبادل المهارات والمعرفة}}'**
  String exchangeRequestSubtitle(String gender);

  /// No description provided for @exchangeTeachTitle.
  ///
  /// In ar, this message translates to:
  /// **'المهارة التي سأعلّمها'**
  String get exchangeTeachTitle;

  /// No description provided for @exchangeTeachSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اختاري مهارة تستطيعين تعليمها لزميلتك} other{اختر مهارة تستطيع تعليمها لزميلك}}'**
  String exchangeTeachSubtitle(String gender);

  /// No description provided for @exchangeLearnTitle.
  ///
  /// In ar, this message translates to:
  /// **'المهارة التي أريد تعلمها'**
  String get exchangeLearnTitle;

  /// No description provided for @exchangeLearnSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اختاري مهارة ترغبين في تعلمها من زميلتك} other{اختر مهارة ترغب في تعلمها من زميلك}}'**
  String exchangeLearnSubtitle(String gender);

  /// No description provided for @exchangeSummaryTitle.
  ///
  /// In ar, this message translates to:
  /// **'ملخص التبادل المتفق عليه'**
  String get exchangeSummaryTitle;

  /// No description provided for @exchangeSummaryITeach.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{أنا أعلّم زميلتي ({name})} other{أنا أعلّم زميلي ({name})}}'**
  String exchangeSummaryITeach(String gender, String name);

  /// No description provided for @exchangeSummaryPeerTeaches.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{زميلتي ({name}) تعلّمني} other{زميلي ({name}) يعلّمني}}'**
  String exchangeSummaryPeerTeaches(String gender, String name);

  /// No description provided for @exchangeWhoStartsTitle.
  ///
  /// In ar, this message translates to:
  /// **'من يبدأ أولًا؟'**
  String get exchangeWhoStartsTitle;

  /// No description provided for @exchangeWhoStartsBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{أنتِ تبدئين بتعليم زميلتك المهارة المتفق عليها أولًا، وبعد ذلك يأتي دور زميلتك لتعلّمك المهارة الأخرى} other{أنت تبدأ بتعليم زميلك المهارة المتفق عليها أولًا، وبعد ذلك يأتي دور زميلك ليعلّمك المهارة الأخرى}}'**
  String exchangeWhoStartsBody(String gender);

  /// No description provided for @exchangeDetailsTitle.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل التبادل'**
  String get exchangeDetailsTitle;

  /// No description provided for @exchangeAvailabilityTitle.
  ///
  /// In ar, this message translates to:
  /// **'أوقات {name} المتاحة'**
  String exchangeAvailabilityTitle(String name);

  /// No description provided for @exchangeAvailabilitySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اختاري موعدًا ضمن هذه الأوقات ليسهل على زميلتك قبوله} other{اختر موعدًا ضمن هذه الأوقات ليسهل على زميلك قبوله}}'**
  String exchangeAvailabilitySubtitle(String gender);

  /// No description provided for @exchangeAvailabilityEmpty.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{لم تحدد زميلتك أوقاتًا متاحة بعد، اختاري الموعد الذي يناسبكِ} other{لم يحدد زميلك أوقاتًا متاحة بعد، اختر الموعد الذي يناسبك}}'**
  String exchangeAvailabilityEmpty(String gender);

  /// No description provided for @exchangeScheduleTitle.
  ///
  /// In ar, this message translates to:
  /// **'موعد الجلسة الأولى'**
  String get exchangeScheduleTitle;

  /// No description provided for @exchangeDurationChip.
  ///
  /// In ar, this message translates to:
  /// **'{minutes} دقيقة'**
  String exchangeDurationChip(int minutes);

  /// No description provided for @exchangeScheduleSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اختاري موعدًا مناسبًا لكِ ليتم عرضه على زميلتك عند إرسال الطلب} other{اختر موعدًا مناسبًا لك ليتم عرضه على زميلك عند إرسال الطلب}}'**
  String exchangeScheduleSubtitle(String gender);

  /// No description provided for @exchangeDateLabel.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ الجلسة'**
  String get exchangeDateLabel;

  /// No description provided for @exchangeDateHint.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اختاري التاريخ} other{اختر التاريخ}}'**
  String exchangeDateHint(String gender);

  /// No description provided for @exchangeTimeLabel.
  ///
  /// In ar, this message translates to:
  /// **'وقت الجلسة'**
  String get exchangeTimeLabel;

  /// No description provided for @exchangeTimeHint.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اختاري وقت البدء} other{اختر وقت البدء}}'**
  String exchangeTimeHint(String gender);

  /// No description provided for @exchangeTimePastError.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{هذا الوقت مضى، اختاري وقتًا لاحقًا} other{هذا الوقت مضى، اختر وقتًا لاحقًا}}'**
  String exchangeTimePastError(String gender);

  /// No description provided for @exchangeScheduleNote.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{سيتم إرسال الموعد المقترح إلى زميلتك للموافقة عليه مع طلب التبادل} other{سيتم إرسال الموعد المقترح إلى زميلك للموافقة عليه مع طلب التبادل}}'**
  String exchangeScheduleNote(String gender);

  /// No description provided for @exchangeMessageTitle.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{رسالة إلى زميلتك (اختياري)} other{رسالة إلى زميلك (اختياري)}}'**
  String exchangeMessageTitle(String gender);

  /// No description provided for @exchangeMessageHint.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اكتبي رسالة قصيرة تعرّفين فيها زميلتك بسبب رغبتك في التبادل...} other{اكتب رسالة قصيرة تعرّف فيها زميلك بسبب رغبتك في التبادل...}}'**
  String exchangeMessageHint(String gender);

  /// No description provided for @exchangeSubmit.
  ///
  /// In ar, this message translates to:
  /// **'إرسال طلب التبادل'**
  String get exchangeSubmit;

  /// No description provided for @exchangeSubmitCaption.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{سيتم إرسال طلبك مع الموعد المقترح إلى زميلتك لمراجعته والرد عليه} other{سيتم إرسال طلبك مع الموعد المقترح إلى زميلك لمراجعته والرد عليه}}'**
  String exchangeSubmitCaption(String gender);

  /// No description provided for @exchangeRequestSent.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال طلب التبادل'**
  String get exchangeRequestSent;

  /// No description provided for @requestSentBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{سيصل طلبك إلى {username}، وستجدين ردّها في «المرسلة» ضمن طلبات التبادل.} other{سيصل طلبك إلى {username}، وستجد ردّه في «المرسلة» ضمن طلبات التبادل.}}'**
  String requestSentBody(String gender, String username);

  /// No description provided for @requestSentSkills.
  ///
  /// In ar, this message translates to:
  /// **'{teach} ↔ {learn}'**
  String requestSentSkills(String teach, String learn);

  /// No description provided for @requestSentWhen.
  ///
  /// In ar, this message translates to:
  /// **'{day} {date} • {time}'**
  String requestSentWhen(String day, String date, String time);

  /// No description provided for @requestSentViewRequests.
  ///
  /// In ar, this message translates to:
  /// **'عرض طلباتي المرسلة'**
  String get requestSentViewRequests;

  /// No description provided for @requestSentDone.
  ///
  /// In ar, this message translates to:
  /// **'حسنًا'**
  String get requestSentDone;

  /// No description provided for @exchangeRequestFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر إرسال الطلب، حاول مرة أخرى'**
  String get exchangeRequestFailed;

  /// No description provided for @exchangeRequestDuplicate.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{يوجد طلب تبادل منتظر بينكِ وبين زميلتك، راجعيه في طلبات التبادل} other{يوجد طلب تبادل منتظر بينك وبين زميلك، راجعه في طلبات التبادل}}'**
  String exchangeRequestDuplicate(String gender);

  /// No description provided for @exchangeRequestConflict.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{لديكِ جلسة أخرى في هذا الموعد، اختاري وقتًا آخر} other{لديك جلسة أخرى في هذا الموعد، اختر وقتًا آخر}}'**
  String exchangeRequestConflict(String gender);

  /// No description provided for @exchangeRequestTooMany.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{لديكِ {count} طلبات تنتظر الرد، انتظري ردّها أو ألغي أحدها من طلباتك المرسلة قبل طلب جديد} other{لديك {count} طلبات تنتظر الرد، انتظر ردّها أو ألغِ أحدها من طلباتك المرسلة قبل طلب جديد}}'**
  String exchangeRequestTooMany(String gender, int count);

  /// No description provided for @exchangeRequestsTitle.
  ///
  /// In ar, this message translates to:
  /// **'طلبات التبادل'**
  String get exchangeRequestsTitle;

  /// جنس الطالب الحالي
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تابعي طلبات تبادل المهارات الواردة والمرسلة} other{تابع طلبات تبادل المهارات الواردة والمرسلة}}'**
  String exchangeRequestsSubtitle(String gender);

  /// No description provided for @requestsTabIncoming.
  ///
  /// In ar, this message translates to:
  /// **'الواردة'**
  String get requestsTabIncoming;

  /// No description provided for @requestsTabSent.
  ///
  /// In ar, this message translates to:
  /// **'المرسلة'**
  String get requestsTabSent;

  /// No description provided for @requestsFreeNote.
  ///
  /// In ar, this message translates to:
  /// **'التبادل مجاني بالكامل عبر جلسات إلكترونية لمدة {minutes} دقيقة، ويبدأ مرسل الطلب بالتعليم أولًا بعد القبول.'**
  String requestsFreeNote(int minutes);

  /// No description provided for @sentRequestsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الطلبات التي أرسلتها'**
  String get sentRequestsTitle;

  /// No description provided for @sentRequestsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تابعي حالة طلبات تبادل المهارات التي أرسلتِها إلى زميلاتك} other{تابع حالة طلبات تبادل المهارات التي أرسلتها إلى زملائك}}'**
  String sentRequestsSubtitle(String gender);

  /// جنس الطالب الحالي (الزميل من الجنس نفسه)
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{ستعلّمك} other{سيعلّمك}}'**
  String requestPeerTeachesYou(String gender);

  /// No description provided for @requestPeerWantsToLearn.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{ترغب في تعلم} other{يرغب في تعلم}}'**
  String requestPeerWantsToLearn(String gender);

  /// No description provided for @requestITeachPeer.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{سأعلّمها} other{سأعلّمه}}'**
  String requestITeachPeer(String gender);

  /// No description provided for @requestILearnFromPeer.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{سأتعلّم منها} other{سأتعلّم منه}}'**
  String requestILearnFromPeer(String gender);

  /// No description provided for @requestStatusAwaitingYou.
  ///
  /// In ar, this message translates to:
  /// **'بانتظار ردك'**
  String get requestStatusAwaitingYou;

  /// No description provided for @requestStatusAwaitingPeer.
  ///
  /// In ar, this message translates to:
  /// **'بانتظار الرد'**
  String get requestStatusAwaitingPeer;

  /// No description provided for @requestStatusAccepted.
  ///
  /// In ar, this message translates to:
  /// **'تم قبول الطلب والموعد'**
  String get requestStatusAccepted;

  /// No description provided for @requestStatusRejected.
  ///
  /// In ar, this message translates to:
  /// **'تم رفض الطلب'**
  String get requestStatusRejected;

  /// No description provided for @requestStatusCancelled.
  ///
  /// In ar, this message translates to:
  /// **'ملغى'**
  String get requestStatusCancelled;

  /// No description provided for @requestStatusExpired.
  ///
  /// In ar, this message translates to:
  /// **'انتهى موعده'**
  String get requestStatusExpired;

  /// No description provided for @requestCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الطلب'**
  String get requestCancel;

  /// No description provided for @requestCancelConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الطلب؟'**
  String get requestCancelConfirmTitle;

  /// No description provided for @requestCancelConfirmBody.
  ///
  /// In ar, this message translates to:
  /// **'لن يصل الطلب لزميلك بعد الإلغاء، ويمكنك إرسال طلب جديد لاحقًا.'**
  String get requestCancelConfirmBody;

  /// No description provided for @requestCancelKeep.
  ///
  /// In ar, this message translates to:
  /// **'تراجع'**
  String get requestCancelKeep;

  /// No description provided for @requestCancelledMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم إلغاء الطلب'**
  String get requestCancelledMessage;

  /// No description provided for @requestProposedTime.
  ///
  /// In ar, this message translates to:
  /// **'الموعد المقترح'**
  String get requestProposedTime;

  /// No description provided for @requestSessionDuration.
  ///
  /// In ar, this message translates to:
  /// **'مدة الجلسة: {minutes} دقيقة'**
  String requestSessionDuration(int minutes);

  /// No description provided for @requestOnlineSession.
  ///
  /// In ar, this message translates to:
  /// **'جلسة إلكترونية داخل منصة حلقة'**
  String get requestOnlineSession;

  /// No description provided for @requestProposedOn.
  ///
  /// In ar, this message translates to:
  /// **'الموعد المقترح: {date} • {time}'**
  String requestProposedOn(String date, String time);

  /// No description provided for @requestConfirmedOn.
  ///
  /// In ar, this message translates to:
  /// **'الموعد المؤكد: {date} • {time}'**
  String requestConfirmedOn(String date, String time);

  /// No description provided for @requestAccept.
  ///
  /// In ar, this message translates to:
  /// **'قبول التبادل والموعد'**
  String get requestAccept;

  /// No description provided for @requestReject.
  ///
  /// In ar, this message translates to:
  /// **'رفض الطلب'**
  String get requestReject;

  /// No description provided for @requestViewInSessions.
  ///
  /// In ar, this message translates to:
  /// **'عرض في جلساتي'**
  String get requestViewInSessions;

  /// No description provided for @requestRejectionLine.
  ///
  /// In ar, this message translates to:
  /// **'سبب الرفض: {reason}'**
  String requestRejectionLine(String reason);

  /// No description provided for @rejectionReasonSchedule.
  ///
  /// In ar, this message translates to:
  /// **'الموعد المقترح لا يناسبني'**
  String get rejectionReasonSchedule;

  /// No description provided for @rejectionReasonCannotTeach.
  ///
  /// In ar, this message translates to:
  /// **'لا أستطيع تعليم المهارة المطلوبة حالياً'**
  String get rejectionReasonCannotTeach;

  /// No description provided for @rejectionReasonNotNeeded.
  ///
  /// In ar, this message translates to:
  /// **'لا أحتاج تعلّم هذه المهارة الآن'**
  String get rejectionReasonNotNeeded;

  /// No description provided for @rejectionReasonOther.
  ///
  /// In ar, this message translates to:
  /// **'سبب آخر'**
  String get rejectionReasonOther;

  /// No description provided for @rejectSheetTitle.
  ///
  /// In ar, this message translates to:
  /// **'سبب رفض الطلب'**
  String get rejectSheetTitle;

  /// No description provided for @rejectSheetSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اختاري سبب الرفض، وسيظهر لزميلتك مع الطلب.} other{اختر سبب الرفض، وسيظهر لزميلك مع الطلب.}}'**
  String rejectSheetSubtitle(String gender);

  /// No description provided for @rejectSheetNoteHint.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اكتبي سبب الرفض} other{اكتب سبب الرفض}}'**
  String rejectSheetNoteHint(String gender);

  /// No description provided for @rejectSheetConfirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الرفض'**
  String get rejectSheetConfirm;

  /// No description provided for @requestAcceptedMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم قبول التبادل والموعد'**
  String get requestAcceptedMessage;

  /// No description provided for @requestRejectedMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم رفض الطلب وإرسال السبب'**
  String get requestRejectedMessage;

  /// No description provided for @requestReplyFailed.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تعذّر إرسال الرد، حاولي مرة أخرى} other{تعذّر إرسال الرد، حاول مرة أخرى}}'**
  String requestReplyFailed(String gender);

  /// No description provided for @requestAcceptConflict.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تعذّر القبول: الموعد يتعارض مع جلسة قادمة لكِ أو لزميلتك} other{تعذّر القبول: الموعد يتعارض مع جلسة قادمة لك أو لزميلك}}'**
  String requestAcceptConflict(String gender);

  /// No description provided for @requestsEmptyIncoming.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد طلبات واردة الآن'**
  String get requestsEmptyIncoming;

  /// No description provided for @requestsEmptySent.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{لم ترسلي أي طلب بعد} other{لم ترسل أي طلب بعد}}'**
  String requestsEmptySent(String gender);

  /// No description provided for @sessionsTitle.
  ///
  /// In ar, this message translates to:
  /// **'جلساتي'**
  String get sessionsTitle;

  /// No description provided for @sessionsTabUpcoming.
  ///
  /// In ar, this message translates to:
  /// **'القادمة'**
  String get sessionsTabUpcoming;

  /// No description provided for @sessionsTabPast.
  ///
  /// In ar, this message translates to:
  /// **'السابقة'**
  String get sessionsTabPast;

  /// مهارة من يعلّم أولاً ثم المهارة الأخرى
  ///
  /// In ar, this message translates to:
  /// **'{first} ↔ {second}'**
  String sessionSkillsPair(String first, String second);

  /// No description provided for @sessionParticipants.
  ///
  /// In ar, this message translates to:
  /// **'{me} • {peer} (تبادل ثنائي)'**
  String sessionParticipants(String me, String peer);

  /// اسم اليوم ثم الوقت، مثل «الأربعاء 4:00 م»
  ///
  /// In ar, this message translates to:
  /// **'{day} {time}'**
  String sessionDayTime(String day, String time);

  /// No description provided for @sessionOnline.
  ///
  /// In ar, this message translates to:
  /// **'أونلاين داخل حلقة'**
  String get sessionOnline;

  /// No description provided for @sessionDurationLabel.
  ///
  /// In ar, this message translates to:
  /// **'المدة: {minutes} دقيقة'**
  String sessionDurationLabel(int minutes);

  /// No description provided for @sessionSenderTeachesFirst.
  ///
  /// In ar, this message translates to:
  /// **'المُرسل يعلّم أولاً'**
  String get sessionSenderTeachesFirst;

  /// No description provided for @sessionGoalsTitle.
  ///
  /// In ar, this message translates to:
  /// **'أهداف الجلسة'**
  String get sessionGoalsTitle;

  /// No description provided for @sessionGoalLine.
  ///
  /// In ar, this message translates to:
  /// **'• {title}'**
  String sessionGoalLine(String title);

  /// No description provided for @sessionEnterRoom.
  ///
  /// In ar, this message translates to:
  /// **'دخول الغرفة الأونلاين'**
  String get sessionEnterRoom;

  /// No description provided for @sessionFinishAndRate.
  ///
  /// In ar, this message translates to:
  /// **'إنهاء وتقييم الجلسة'**
  String get sessionFinishAndRate;

  /// No description provided for @sessionJoin.
  ///
  /// In ar, this message translates to:
  /// **'دخول الجلسة الأونلاين'**
  String get sessionJoin;

  /// No description provided for @sessionCompleted.
  ///
  /// In ar, this message translates to:
  /// **'مكتملة'**
  String get sessionCompleted;

  /// No description provided for @sessionAwaitingRating.
  ///
  /// In ar, this message translates to:
  /// **'بانتظار تقييمك'**
  String get sessionAwaitingRating;

  /// No description provided for @sessionCancelled.
  ///
  /// In ar, this message translates to:
  /// **'ملغاة'**
  String get sessionCancelled;

  /// No description provided for @sessionCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الجلسة'**
  String get sessionCancel;

  /// No description provided for @sessionCancelSheetTitle.
  ///
  /// In ar, this message translates to:
  /// **'سبب إلغاء الجلسة'**
  String get sessionCancelSheetTitle;

  /// No description provided for @sessionCancelSheetSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اختاري السبب، وسيصل لزميلتك حتى تعرف أن الجلسة أُلغيت.} other{اختر السبب، وسيصل لزميلك حتى يعرف أن الجلسة أُلغيت.}}'**
  String sessionCancelSheetSubtitle(String gender);

  /// No description provided for @sessionCancelReasonScheduleConflict.
  ///
  /// In ar, this message translates to:
  /// **'الموعد لم يعد يناسبني'**
  String get sessionCancelReasonScheduleConflict;

  /// No description provided for @sessionCancelReasonEmergency.
  ///
  /// In ar, this message translates to:
  /// **'ظرف طارئ'**
  String get sessionCancelReasonEmergency;

  /// No description provided for @sessionCancelReasonOther.
  ///
  /// In ar, this message translates to:
  /// **'سبب آخر'**
  String get sessionCancelReasonOther;

  /// No description provided for @sessionCancelNoteHint.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اكتبي سبب الإلغاء} other{اكتب سبب الإلغاء}}'**
  String sessionCancelNoteHint(String gender);

  /// No description provided for @sessionCancelledMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم إلغاء الجلسة'**
  String get sessionCancelledMessage;

  /// No description provided for @sessionCancelFailed.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تعذّر إلغاء الجلسة، حاولي مرة أخرى} other{تعذّر إلغاء الجلسة، حاول مرة أخرى}}'**
  String sessionCancelFailed(String gender);

  /// No description provided for @sessionsEmptyUpcoming.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد جلسات قادمة'**
  String get sessionsEmptyUpcoming;

  /// No description provided for @sessionsEmptyPast.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد جلسات سابقة بعد'**
  String get sessionsEmptyPast;

  /// No description provided for @exchangeGoalsTitle.
  ///
  /// In ar, this message translates to:
  /// **'ماذا ستتناولون في الجلسة؟'**
  String get exchangeGoalsTitle;

  /// No description provided for @exchangeGoalsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اكتبي الدروس أو الأهداف التي ستعلّمينها وتتعلمينها حتى تستعدا للجلسة (هدف واحد على الأقل)} other{اكتب الدروس أو الأهداف التي ستعلّمها وتتعلمها حتى تستعدا للجلسة (هدف واحد على الأقل)}}'**
  String exchangeGoalsSubtitle(String gender);

  /// No description provided for @exchangeGoalHint.
  ///
  /// In ar, this message translates to:
  /// **'الهدف {number}: مثلاً شرح قوانين نيوتن'**
  String exchangeGoalHint(int number);

  /// No description provided for @exchangeGoalAdd.
  ///
  /// In ar, this message translates to:
  /// **'إضافة هدف'**
  String get exchangeGoalAdd;

  /// No description provided for @mySkillsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'مواد المناهج السعودية ومهاراتك.'**
  String get mySkillsSubtitle;

  /// No description provided for @mySkillsAdd.
  ///
  /// In ar, this message translates to:
  /// **'إضافة'**
  String get mySkillsAdd;

  /// No description provided for @mySkillsTabTeach.
  ///
  /// In ar, this message translates to:
  /// **'مهارات أستطيع تعليمها'**
  String get mySkillsTabTeach;

  /// No description provided for @mySkillsTabLearn.
  ///
  /// In ar, this message translates to:
  /// **'مهارات أريد تعلمها'**
  String get mySkillsTabLearn;

  /// No description provided for @mySkillsEmptyTeach.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{أضيفي مهارة تستطيعين تعليمها لتبدئي التبادل.} other{أضف مهارة تستطيع تعليمها لتبدأ التبادل.}}'**
  String mySkillsEmptyTeach(String gender);

  /// No description provided for @mySkillsEmptyLearn.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{أضيفي مهارة تريدين تعلمها لتجدي من يعلّمك.} other{أضف مهارة تريد تعلمها لتجد من يعلّمك.}}'**
  String mySkillsEmptyLearn(String gender);

  /// No description provided for @mySkillsAddSkill.
  ///
  /// In ar, this message translates to:
  /// **'إضافة مهارة'**
  String get mySkillsAddSkill;

  /// No description provided for @mySkillEditTooltip.
  ///
  /// In ar, this message translates to:
  /// **'تعديل {skill}'**
  String mySkillEditTooltip(String skill);

  /// No description provided for @skillCategoryLevel.
  ///
  /// In ar, this message translates to:
  /// **'{category} • {level}'**
  String skillCategoryLevel(String category, String level);

  /// No description provided for @skillLevelBeginner.
  ///
  /// In ar, this message translates to:
  /// **'مبتدئ'**
  String get skillLevelBeginner;

  /// No description provided for @skillLevelIntermediate.
  ///
  /// In ar, this message translates to:
  /// **'متوسط'**
  String get skillLevelIntermediate;

  /// No description provided for @skillLevelAdvanced.
  ///
  /// In ar, this message translates to:
  /// **'متقدم'**
  String get skillLevelAdvanced;

  /// No description provided for @skillFormEditTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل المهارة'**
  String get skillFormEditTitle;

  /// No description provided for @skillFormKindTeach.
  ///
  /// In ar, this message translates to:
  /// **'أستطيع تعليمها'**
  String get skillFormKindTeach;

  /// No description provided for @skillFormKindLearn.
  ///
  /// In ar, this message translates to:
  /// **'أريد تعلمها'**
  String get skillFormKindLearn;

  /// No description provided for @skillFormSubject.
  ///
  /// In ar, this message translates to:
  /// **'المادة'**
  String get skillFormSubject;

  /// No description provided for @skillFormSubjectHint.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اختاري المادة} other{اختر المادة}}'**
  String skillFormSubjectHint(String gender);

  /// No description provided for @skillFormTeachLevel.
  ///
  /// In ar, this message translates to:
  /// **'مستوى إتقانك'**
  String get skillFormTeachLevel;

  /// No description provided for @skillFormLearnLevel.
  ///
  /// In ar, this message translates to:
  /// **'المستوى'**
  String get skillFormLearnLevel;

  /// No description provided for @skillFormLearnLevelNote.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تبدئين كمتعلمة مبتدئة في هذه المهارة.} other{تبدأ كمتعلم مبتدئ في هذه المهارة.}}'**
  String skillFormLearnLevelNote(String gender);

  /// No description provided for @skillFormLessons.
  ///
  /// In ar, this message translates to:
  /// **'الدروس أو الوحدات'**
  String get skillFormLessons;

  /// No description provided for @skillFormOptional.
  ///
  /// In ar, this message translates to:
  /// **'(اختياري)'**
  String get skillFormOptional;

  /// No description provided for @skillFormLessonsCounter.
  ///
  /// In ar, this message translates to:
  /// **'{count}/{max}'**
  String skillFormLessonsCounter(int count, int max);

  /// No description provided for @skillFormLessonsHint.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اكتبي الدروس أو الأجزاء التي تريدين التركيز عليها} other{اكتب الدروس أو الأجزاء التي تريد التركيز عليها}}'**
  String skillFormLessonsHint(String gender);

  /// No description provided for @skillFormPrivacyNote.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{لا تكتبي أرقام تواصل أو روابط أو معلومات شخصية.} other{لا تكتب أرقام تواصل أو روابط أو معلومات شخصية.}}'**
  String skillFormPrivacyNote(String gender);

  /// No description provided for @skillFormSave.
  ///
  /// In ar, this message translates to:
  /// **'حفظ المهارة'**
  String get skillFormSave;

  /// No description provided for @skillFormDelete.
  ///
  /// In ar, this message translates to:
  /// **'حذف المهارة'**
  String get skillFormDelete;

  /// No description provided for @skillDeleteConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف المهارة؟'**
  String get skillDeleteConfirmTitle;

  /// No description provided for @skillDeleteConfirmBody.
  ///
  /// In ar, this message translates to:
  /// **'ستُحذف «{skill}» من مهاراتك، ولن تظهر في طلبات التبادل.'**
  String skillDeleteConfirmBody(String skill);

  /// No description provided for @skillDeleteCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get skillDeleteCancel;

  /// No description provided for @skillAdded.
  ///
  /// In ar, this message translates to:
  /// **'تمت إضافة المهارة'**
  String get skillAdded;

  /// No description provided for @skillUpdated.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ التعديلات'**
  String get skillUpdated;

  /// No description provided for @skillDeleted.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف المهارة'**
  String get skillDeleted;

  /// No description provided for @skillSaveFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر حفظ المهارة، حاول مرة أخرى'**
  String get skillSaveFailed;

  /// No description provided for @skillSubjectGroupCore.
  ///
  /// In ar, this message translates to:
  /// **'مواد أساسية'**
  String get skillSubjectGroupCore;

  /// No description provided for @skillSubjectGroupElective.
  ///
  /// In ar, this message translates to:
  /// **'مواد اختيارية'**
  String get skillSubjectGroupElective;

  /// No description provided for @skillSubjectOther.
  ///
  /// In ar, this message translates to:
  /// **'أخرى'**
  String get skillSubjectOther;

  /// No description provided for @skillSubjectSheetNote.
  ///
  /// In ar, this message translates to:
  /// **'المواد المعروضة تناسب مرحلتك الدراسية.'**
  String get skillSubjectSheetNote;

  /// No description provided for @skillSubjectSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{ابحثي عن مادة...} other{ابحث عن مادة...}}'**
  String skillSubjectSearchHint(String gender);

  /// No description provided for @skillSubjectNoResults.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{لا توجد مادة بهذا الاسم. اختاري «أخرى» واكتبيها.} other{لا توجد مادة بهذا الاسم. اختر «أخرى» واكتبها.}}'**
  String skillSubjectNoResults(String gender);

  /// No description provided for @skillSubjectSheetClose.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get skillSubjectSheetClose;

  /// No description provided for @skillFormCustomTitle.
  ///
  /// In ar, this message translates to:
  /// **'اسم المهارة'**
  String get skillFormCustomTitle;

  /// No description provided for @skillFormCustomTitleHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: برمجة Python أو الروبوتات'**
  String get skillFormCustomTitleHint;

  /// No description provided for @skillFormCustomTitleRequired.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اكتبي اسم المهارة} other{اكتب اسم المهارة}}'**
  String skillFormCustomTitleRequired(String gender);

  /// No description provided for @skillFormCustomTitleTaken.
  ///
  /// In ar, this message translates to:
  /// **'هذه المهارة مضافة في مهاراتك.'**
  String get skillFormCustomTitleTaken;

  /// No description provided for @skillFormCustomReviewNote.
  ///
  /// In ar, this message translates to:
  /// **'قد يراجع فريق حلقة المهارات الجديدة ويحذف ما لا يناسب المنصة.'**
  String get skillFormCustomReviewNote;

  /// No description provided for @matchesHeroTitle.
  ///
  /// In ar, this message translates to:
  /// **'التطابقات الذكية'**
  String get matchesHeroTitle;

  /// No description provided for @matchesHeroSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{نرتب لكِ الطالبات حسب توافق المهارات والتبادل المتبادل.} other{نرتب لك الطلاب حسب توافق المهارات والتبادل المتبادل.}}'**
  String matchesHeroSubtitle(String gender);

  /// No description provided for @matchesHowLink.
  ///
  /// In ar, this message translates to:
  /// **'كيف نحسب نسبة التطابق؟'**
  String get matchesHowLink;

  /// No description provided for @matchesSafetyNote.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{نعرض لكِ طالبات من مرحلتك الدراسية وبفارق عمري مناسب.} other{نعرض لك طلاباً من مرحلتك الدراسية وبفارق عمري مناسب.}}'**
  String matchesSafetyNote(String gender);

  /// No description provided for @matchesTypeAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل ({count})'**
  String matchesTypeAll(int count);

  /// No description provided for @matchesTypeMutual.
  ///
  /// In ar, this message translates to:
  /// **'تبادل متبادل فقط'**
  String get matchesTypeMutual;

  /// No description provided for @matchesTypeOneWay.
  ///
  /// In ar, this message translates to:
  /// **'تبادل أحادي'**
  String get matchesTypeOneWay;

  /// No description provided for @matchesFilter.
  ///
  /// In ar, this message translates to:
  /// **'تصفية'**
  String get matchesFilter;

  /// No description provided for @matchesFilterTooltip.
  ///
  /// In ar, this message translates to:
  /// **'تصفية التطابقات'**
  String get matchesFilterTooltip;

  /// No description provided for @matchMutualChip.
  ///
  /// In ar, this message translates to:
  /// **'تبادل متبادل'**
  String get matchMutualChip;

  /// No description provided for @matchOneWayChip.
  ///
  /// In ar, this message translates to:
  /// **'تبادل أحادي'**
  String get matchOneWayChip;

  /// No description provided for @matchExchangesCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{لا تبادلات مكتملة} =1{تبادل واحد مكتمل} =2{تبادلان مكتملان} few{{count} تبادلات مكتملة} other{{count} تبادل مكتمل}}'**
  String matchExchangesCount(int count);

  /// No description provided for @matchCompatibleChip.
  ///
  /// In ar, this message translates to:
  /// **'متوافق عمريًا ودراسيًا'**
  String get matchCompatibleChip;

  /// No description provided for @matchReasonTitle.
  ///
  /// In ar, this message translates to:
  /// **'لماذا نرشح هذا التطابق؟'**
  String get matchReasonTitle;

  /// No description provided for @matchReasonMutual.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{أنتِ تعلّمين {teach} وتريدين تعلم {learn}، وهي تعلّم {learn} وتريد تعلم {teach}.} other{أنت تعلّم {teach} وتريد تعلم {learn}، وهو يعلّم {learn} ويريد تعلم {teach}.}}'**
  String matchReasonMutual(String gender, String teach, String learn);

  /// No description provided for @matchReasonOneWay.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{يمكنها تعليمك {learn}، بينما لا تطابق مهاراتك التعليمية حالياً.} other{يمكنه تعليمك {learn}، بينما لا يطابق مهاراتك التعليمية حالياً.}}'**
  String matchReasonOneWay(String gender, String learn);

  /// No description provided for @matchScore.
  ///
  /// In ar, this message translates to:
  /// **'{score}%'**
  String matchScore(int score);

  /// No description provided for @matchScoreSemantics.
  ///
  /// In ar, this message translates to:
  /// **'نسبة التطابق {score}%'**
  String matchScoreSemantics(int score);

  /// No description provided for @matchesEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد تطابقات الآن'**
  String get matchesEmptyTitle;

  /// No description provided for @matchesEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{سنُعلمكِ عند ظهور طالبة مناسبة} other{سنُعلمك عند ظهور طالب مناسب}}'**
  String matchesEmptyBody(String gender);

  /// No description provided for @matchesNoSkillsTitle.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{أضيفي مهاراتك لنجد لكِ تطابقات} other{أضف مهاراتك لنجد لك تطابقات}}'**
  String matchesNoSkillsTitle(String gender);

  /// No description provided for @matchesNoSkillsAction.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اذهبي إلى مهاراتي} other{اذهب إلى مهاراتي}}'**
  String matchesNoSkillsAction(String gender);

  /// No description provided for @matchesLoadFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل التطابقات'**
  String get matchesLoadFailed;

  /// No description provided for @matchesFilteredEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد تطابقات بهذه التصفية.'**
  String get matchesFilteredEmpty;

  /// No description provided for @matchesFilterReset.
  ///
  /// In ar, this message translates to:
  /// **'إعادة ضبط'**
  String get matchesFilterReset;

  /// No description provided for @matchHowSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{النسبة تقدير يساعدك على الاختيار، وليست حكماً على الطالبة.} other{النسبة تقدير يساعدك على الاختيار، وليست حكماً على الطالب.}}'**
  String matchHowSubtitle(String gender);

  /// No description provided for @matchFactorSkills.
  ///
  /// In ar, this message translates to:
  /// **'توافق المهارات'**
  String get matchFactorSkills;

  /// No description provided for @matchFactorMutual.
  ///
  /// In ar, this message translates to:
  /// **'التبادل المتبادل'**
  String get matchFactorMutual;

  /// No description provided for @matchFactorLevel.
  ///
  /// In ar, this message translates to:
  /// **'مستوى الإتقان'**
  String get matchFactorLevel;

  /// No description provided for @matchFactorSkillsHint.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{هل تعلّم مادة تريدين تعلمها؟} other{هل يعلّم مادة تريد تعلمها؟}}'**
  String matchFactorSkillsHint(String gender);

  /// No description provided for @matchFactorMutualHint.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{هل تعلّمينها ما تريد تعلمه؟} other{هل تعلّمه ما يريد تعلمه؟}}'**
  String matchFactorMutualHint(String gender);

  /// No description provided for @matchFactorLevelHint.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{هل مستواها مناسب لمستواكِ؟} other{هل مستواه مناسب لمستواك؟}}'**
  String matchFactorLevelHint(String gender);

  /// No description provided for @matchHowNote.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{نعرض لكِ فقط طالبات من مرحلتك الدراسية وبفارق عمري مناسب، ولا نعرض بيانات شخصية.} other{نعرض لك فقط طلاباً من مرحلتك الدراسية وبفارق عمري مناسب، ولا نعرض بيانات شخصية.}}'**
  String matchHowNote(String gender);

  /// No description provided for @matchFilterTitle.
  ///
  /// In ar, this message translates to:
  /// **'تصفية التطابقات'**
  String get matchFilterTitle;

  /// No description provided for @matchFilterAuto.
  ///
  /// In ar, this message translates to:
  /// **'مُطبَّق تلقائياً'**
  String get matchFilterAuto;

  /// No description provided for @matchFilterAutoNote.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{نعرض لكِ طالبات من مرحلتك الدراسية وبفارق عمري مناسب، دون عرض أي بيانات شخصية.} other{نعرض لك طلاباً من مرحلتك الدراسية وبفارق عمري مناسب، دون عرض أي بيانات شخصية.}}'**
  String matchFilterAutoNote(String gender);

  /// No description provided for @matchFilterSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{ابحثي عن مهارة أو اسم مستخدم...} other{ابحث عن مهارة أو اسم مستخدم...}}'**
  String matchFilterSearchHint(String gender);

  /// No description provided for @matchFilterSubject.
  ///
  /// In ar, this message translates to:
  /// **'المادة'**
  String get matchFilterSubject;

  /// No description provided for @matchSubjectMath.
  ///
  /// In ar, this message translates to:
  /// **'الرياضيات'**
  String get matchSubjectMath;

  /// No description provided for @matchSubjectPhysics.
  ///
  /// In ar, this message translates to:
  /// **'الفيزياء'**
  String get matchSubjectPhysics;

  /// No description provided for @matchSubjectComputer.
  ///
  /// In ar, this message translates to:
  /// **'الحاسب'**
  String get matchSubjectComputer;

  /// No description provided for @matchSubjectEnglish.
  ///
  /// In ar, this message translates to:
  /// **'اللغة الإنجليزية'**
  String get matchSubjectEnglish;

  /// No description provided for @matchFilterMinScore.
  ///
  /// In ar, this message translates to:
  /// **'الحد الأدنى للتطابق'**
  String get matchFilterMinScore;

  /// No description provided for @matchFilterShow.
  ///
  /// In ar, this message translates to:
  /// **'عرض النتائج ({count})'**
  String matchFilterShow(int count);

  /// No description provided for @matchDetailsTitle.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل التطابق الذكي'**
  String get matchDetailsTitle;

  /// No description provided for @matchDetailsMoreTooltip.
  ///
  /// In ar, this message translates to:
  /// **'خيارات أخرى'**
  String get matchDetailsMoreTooltip;

  /// No description provided for @matchDetailsYou.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{أنتِ} other{أنت}}'**
  String matchDetailsYou(String gender);

  /// No description provided for @matchDetailsYouTeach.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تعلّمين: {skill}} other{تعلّم: {skill}}}'**
  String matchDetailsYouTeach(String gender, String skill);

  /// No description provided for @matchDetailsYouLearnFrom.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تتعلّمين منها} other{تتعلّم منه}}'**
  String matchDetailsYouLearnFrom(String gender);

  /// No description provided for @matchDetailsPeerTeaches.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تعلّمكِ: {skill}} other{يعلّمك: {skill}}}'**
  String matchDetailsPeerTeaches(String gender, String skill);

  /// No description provided for @matchDetailsCompatibleBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{نعرض لكِ طالبات من مرحلتكِ الدراسية وبفارق عمري مناسب بحسب البيانات المُدخلة، دون عرض أي بيانات شخصية.} other{نعرض لك طلاباً من مرحلتك الدراسية وبفارق عمري مناسب بحسب البيانات المُدخلة، دون عرض أي بيانات شخصية.}}'**
  String matchDetailsCompatibleBody(String gender);

  /// No description provided for @matchDetailsSkillsMutualTitle.
  ///
  /// In ar, this message translates to:
  /// **'ملخص المهارات المتبادلة'**
  String get matchDetailsSkillsMutualTitle;

  /// No description provided for @matchDetailsSkillsOneWayTitle.
  ///
  /// In ar, this message translates to:
  /// **'المهارة المتاحة للتعلم'**
  String get matchDetailsSkillsOneWayTitle;

  /// No description provided for @matchDetailsYouTeachTile.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تعلّمينها أنتِ} other{تعلّمها أنت}}'**
  String matchDetailsYouTeachTile(String gender);

  /// No description provided for @matchDetailsPeerTeachesTile.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تعلّمكِ إياها} other{يعلّمك إياها}}'**
  String matchDetailsPeerTeachesTile(String gender);

  /// No description provided for @matchDetailsYourLevel.
  ///
  /// In ar, this message translates to:
  /// **'مستواك: {level}'**
  String matchDetailsYourLevel(String level);

  /// No description provided for @matchDetailsLevel.
  ///
  /// In ar, this message translates to:
  /// **'المستوى: {level}'**
  String matchDetailsLevel(String level);

  /// No description provided for @matchDetailsBreakdownTitle.
  ///
  /// In ar, this message translates to:
  /// **'تحليل نسبة التوافق ({score}%)'**
  String matchDetailsBreakdownTitle(int score);

  /// No description provided for @matchDetailsFactorLabel.
  ///
  /// In ar, this message translates to:
  /// **'{factor} (الوزن {weight}%)'**
  String matchDetailsFactorLabel(String factor, int weight);

  /// No description provided for @matchDetailsFactorValue.
  ///
  /// In ar, this message translates to:
  /// **'{value} / {max}'**
  String matchDetailsFactorValue(int value, int max);

  /// No description provided for @matchDetailsNoMutualNote.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{لم تطلب هذه الطالبة مهارة تعلّمينها أنتِ بعد.} other{لم يطلب هذا الطالب مهارة تعلّمها أنت بعد.}}'**
  String matchDetailsNoMutualNote(String gender);

  /// No description provided for @matchDetailsHowTitle.
  ///
  /// In ar, this message translates to:
  /// **'كيف سيجري التبادل'**
  String get matchDetailsHowTitle;

  /// No description provided for @matchDetailsHowOnline.
  ///
  /// In ar, this message translates to:
  /// **'جلسة واحدة إلكترونية داخل المنصة، مدتها 60 دقيقة.'**
  String get matchDetailsHowOnline;

  /// No description provided for @matchDetailsHowSenderFirst.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تبدأ مرسلة الطلب بالتعليم أولاً، ثم تعلّمها الطالبة الأخرى.} other{يبدأ مرسل الطلب بالتعليم أولاً، ثم يعلّمه الطالب الآخر.}}'**
  String matchDetailsHowSenderFirst(String gender);

  /// No description provided for @matchDetailsHowSplitTip.
  ///
  /// In ar, this message translates to:
  /// **'اقتراح: 30 دقيقة لكل طرف، ويمكنكما الاتفاق على تقسيم آخر أثناء الجلسة.'**
  String get matchDetailsHowSplitTip;

  /// No description provided for @matchDetailsHowSchedule.
  ///
  /// In ar, this message translates to:
  /// **'الموعد يُحدَّد في طلب التبادل ويوافق عليه الطرفان.'**
  String get matchDetailsHowSchedule;

  /// No description provided for @matchDetailsViewProfile.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{عرض الملف العام للطالبة} other{عرض الملف العام للطالب}}'**
  String matchDetailsViewProfile(String gender);

  /// No description provided for @matchDetailsLoadFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل التفاصيل'**
  String get matchDetailsLoadFailed;

  /// No description provided for @matchDetailsLoadFailedBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تحققي من اتصالكِ بالإنترنت ثم أعيدي المحاولة.} other{تحقق من اتصالك بالإنترنت ثم أعد المحاولة.}}'**
  String matchDetailsLoadFailedBody(String gender);

  /// No description provided for @studentReportAction.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{إبلاغ عن هذه الطالبة} other{إبلاغ عن هذا الطالب}}'**
  String studentReportAction(String gender);

  /// No description provided for @studentBlockAction.
  ///
  /// In ar, this message translates to:
  /// **'حظر'**
  String get studentBlockAction;

  /// No description provided for @reportReasonBehavior.
  ///
  /// In ar, this message translates to:
  /// **'سلوك غير لائق'**
  String get reportReasonBehavior;

  /// No description provided for @reportReasonMisleading.
  ///
  /// In ar, this message translates to:
  /// **'معلومات مضللة'**
  String get reportReasonMisleading;

  /// No description provided for @reportReasonPersonalData.
  ///
  /// In ar, this message translates to:
  /// **'طلب بيانات شخصية'**
  String get reportReasonPersonalData;

  /// No description provided for @reportReasonOther.
  ///
  /// In ar, this message translates to:
  /// **'أخرى'**
  String get reportReasonOther;

  /// No description provided for @reportNoteHint.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اكتبي سبب البلاغ} other{اكتب سبب البلاغ}}'**
  String reportNoteHint(String gender);

  /// No description provided for @reportSubmit.
  ///
  /// In ar, this message translates to:
  /// **'إرسال البلاغ'**
  String get reportSubmit;

  /// No description provided for @reportSent.
  ///
  /// In ar, this message translates to:
  /// **'تم استلام البلاغ'**
  String get reportSent;

  /// No description provided for @reportSheetClose.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get reportSheetClose;

  /// No description provided for @blockSheetTitle.
  ///
  /// In ar, this message translates to:
  /// **'حظر {username}؟'**
  String blockSheetTitle(String username);

  /// No description provided for @blockSheetBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{لن تظهر لكِ بعد الآن في التطابقات ولا في الرئيسية. يمكنكِ إلغاء الحظر في أي وقت من الإعدادات.} other{لن يظهر لك بعد الآن في التطابقات ولا في الرئيسية. يمكنك إلغاء الحظر في أي وقت من الإعدادات.}}'**
  String blockSheetBody(String gender);

  /// No description provided for @blockCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get blockCancel;

  /// No description provided for @blockDone.
  ///
  /// In ar, this message translates to:
  /// **'تم حظر {username}'**
  String blockDone(String username);

  /// No description provided for @moderationFailed.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تعذّر إتمام العملية، حاولي مرة أخرى.} other{تعذّر إتمام العملية، حاول مرة أخرى.}}'**
  String moderationFailed(String gender);

  /// No description provided for @settingsBlocked.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{الطالبات المحظورات} other{الطلاب المحظورون}}'**
  String settingsBlocked(String gender);

  /// No description provided for @settingsBlockedHint.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{من حظرتِهن، وإلغاء الحظر} other{من حظرتهم، وإلغاء الحظر}}'**
  String settingsBlockedHint(String gender);

  /// No description provided for @blockedNote.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{من تحظرينهن لا يظهرن لكِ في التطابقات ولا في الرئيسية. ألغي الحظر ليظهرن من جديد.} other{من تحظرهم لا يظهرون لك في التطابقات ولا في الرئيسية. ألغِ الحظر ليظهروا من جديد.}}'**
  String blockedNote(String gender);

  /// No description provided for @blockedEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{لا توجد طالبات محظورات} other{لا يوجد طلاب محظورون}}'**
  String blockedEmptyTitle(String gender);

  /// No description provided for @blockedEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{عند حظر طالبة من صفحة التطابق تظهر هنا، ويمكنكِ إلغاء حظرها في أي وقت.} other{عند حظر طالب من صفحة التطابق يظهر هنا، ويمكنك إلغاء حظره في أي وقت.}}'**
  String blockedEmptyBody(String gender);

  /// No description provided for @unblockAction.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الحظر'**
  String get unblockAction;

  /// No description provided for @unblockDone.
  ///
  /// In ar, this message translates to:
  /// **'تم إلغاء حظر {username}'**
  String unblockDone(String username);

  /// No description provided for @achievementsTitle.
  ///
  /// In ar, this message translates to:
  /// **'إنجازاتي والتقدم'**
  String get achievementsTitle;

  /// No description provided for @achievementsPoints.
  ///
  /// In ar, this message translates to:
  /// **'{count} نقطة إنجاز'**
  String achievementsPoints(int count);

  /// No description provided for @achievementsRating.
  ///
  /// In ar, this message translates to:
  /// **'تقييمك: {rating}'**
  String achievementsRating(String rating);

  /// No description provided for @achievementsExchangesStat.
  ///
  /// In ar, this message translates to:
  /// **'تبادلات مكتملة'**
  String get achievementsExchangesStat;

  /// No description provided for @achievementsLearnedStat.
  ///
  /// In ar, this message translates to:
  /// **'مهارات تعلّمتها'**
  String get achievementsLearnedStat;

  /// No description provided for @achievementsTaughtStat.
  ///
  /// In ar, this message translates to:
  /// **'مهارات علّمتها'**
  String get achievementsTaughtStat;

  /// No description provided for @achievementsGoalLabel.
  ///
  /// In ar, this message translates to:
  /// **'هدفك الشهري (اختياري)'**
  String get achievementsGoalLabel;

  /// No description provided for @achievementsGoalProgress.
  ///
  /// In ar, this message translates to:
  /// **'{done} من {goal} ({percent}%)'**
  String achievementsGoalProgress(int done, int goal, int percent);

  /// No description provided for @achievementsGoalNone.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{لم تحددي هدفاً} other{لم تحدد هدفاً}}'**
  String achievementsGoalNone(String gender);

  /// No description provided for @achievementsGoalEdit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الهدف الشهري'**
  String get achievementsGoalEdit;

  /// No description provided for @achievementsBadgesTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأوسمة المكتسبة'**
  String get achievementsBadgesTitle;

  /// No description provided for @achievementsBadgesEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأوسمة'**
  String get achievementsBadgesEmptyTitle;

  /// No description provided for @achievementsViewAllBadges.
  ///
  /// In ar, this message translates to:
  /// **'عرض كل الأوسمة'**
  String get achievementsViewAllBadges;

  /// No description provided for @achievementsLogTitle.
  ///
  /// In ar, this message translates to:
  /// **'سجل التبادلات المكتملة'**
  String get achievementsLogTitle;

  /// No description provided for @achievementsExchangeTitle.
  ///
  /// In ar, this message translates to:
  /// **'{taught} ↔ {learned}'**
  String achievementsExchangeTitle(String taught, String learned);

  /// No description provided for @achievementsExchangeMeta.
  ///
  /// In ar, this message translates to:
  /// **'{username} • {date}'**
  String achievementsExchangeMeta(String username, String date);

  /// No description provided for @achievementsCompleted.
  ///
  /// In ar, this message translates to:
  /// **'مكتمل'**
  String get achievementsCompleted;

  /// No description provided for @achievementsEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{لم تكملي أي تبادل بعد} other{لم تكمل أي تبادل بعد}}'**
  String achievementsEmptyTitle(String gender);

  /// No description provided for @achievementsEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{ابدئي أول تبادل لتظهر إنجازاتكِ هنا.} other{ابدأ أول تبادل لتظهر إنجازاتك هنا.}}'**
  String achievementsEmptyBody(String gender);

  /// No description provided for @achievementsEmptyAction.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اذهبي إلى التطابقات} other{اذهب إلى التطابقات}}'**
  String achievementsEmptyAction(String gender);

  /// No description provided for @achievementsLoadFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل الإنجازات'**
  String get achievementsLoadFailed;

  /// No description provided for @badgeFirstExchangeTitle.
  ///
  /// In ar, this message translates to:
  /// **'أول تبادل'**
  String get badgeFirstExchangeTitle;

  /// No description provided for @badgeFirstExchangeBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{أتممتِ أول تبادل لكِ.} other{أتممت أول تبادل لك.}}'**
  String badgeFirstExchangeBody(String gender);

  /// No description provided for @badgeInspiringTeacherTitle.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{معلمة ملهمة} other{معلم ملهم}}'**
  String badgeInspiringTeacherTitle(String gender);

  /// No description provided for @badgeInspiringTeacherBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{أكملتِ 3 جلسات تعليم ناجحة.} other{أكملت 3 جلسات تعليم ناجحة.}}'**
  String badgeInspiringTeacherBody(String gender);

  /// No description provided for @badgeWeeklyStreakTitle.
  ///
  /// In ar, this message translates to:
  /// **'سلسلة 4 أسابيع'**
  String get badgeWeeklyStreakTitle;

  /// No description provided for @badgeWeeklyStreakBody.
  ///
  /// In ar, this message translates to:
  /// **'تبادل واحد على الأقل كل أسبوع لمدة 4 أسابيع.'**
  String get badgeWeeklyStreakBody;

  /// No description provided for @badgeAmbassadorTitle.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{سفيرة المعرفة} other{سفير المعرفة}}'**
  String badgeAmbassadorTitle(String gender);

  /// No description provided for @badgeAmbassadorBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{أكملي {target} تبادلات لفتح هذا الوسام.} other{أكمل {target} تبادلات لفتح هذا الوسام.}}'**
  String badgeAmbassadorBody(String gender, int target);

  /// No description provided for @badgeProgress.
  ///
  /// In ar, this message translates to:
  /// **'{done} من {target}'**
  String badgeProgress(int done, int target);

  /// No description provided for @badgeEarned.
  ///
  /// In ar, this message translates to:
  /// **'مكتسب'**
  String get badgeEarned;

  /// No description provided for @badgeLocked.
  ///
  /// In ar, this message translates to:
  /// **'مقفول'**
  String get badgeLocked;

  /// No description provided for @badgesPageTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأوسمة وسجل النقاط'**
  String get badgesPageTitle;

  /// No description provided for @badgesTab.
  ///
  /// In ar, this message translates to:
  /// **'الأوسمة'**
  String get badgesTab;

  /// No description provided for @pointsTab.
  ///
  /// In ar, this message translates to:
  /// **'سجل النقاط'**
  String get pointsTab;

  /// No description provided for @pointsChip.
  ///
  /// In ar, this message translates to:
  /// **'{count} نقطة'**
  String pointsChip(int count);

  /// No description provided for @pointsEntryTitle.
  ///
  /// In ar, this message translates to:
  /// **'إتمام تبادل {taught} ↔ {learned}'**
  String pointsEntryTitle(String taught, String learned);

  /// No description provided for @pointsAmount.
  ///
  /// In ar, this message translates to:
  /// **'+{points}'**
  String pointsAmount(int points);

  /// No description provided for @pointsNote.
  ///
  /// In ar, this message translates to:
  /// **'تُمنح النقاط بعد إتمام الجلسة وتقييم الطرفين.'**
  String get pointsNote;

  /// No description provided for @pointsEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نقاط بعد'**
  String get pointsEmptyTitle;

  /// No description provided for @monthlyGoalSheetTitle.
  ///
  /// In ar, this message translates to:
  /// **'هدفك الشهري'**
  String get monthlyGoalSheetTitle;

  /// No description provided for @monthlyGoalSheetBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{كم تبادلاً تريدين أن تكملي هذا الشهر؟} other{كم تبادلاً تريد أن تكمل هذا الشهر؟}}'**
  String monthlyGoalSheetBody(String gender);

  /// No description provided for @monthlyGoalCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{تبادل واحد} =2{تبادلان} few{{count} تبادلات} many{{count} تبادلاً} other{{count} تبادل}}'**
  String monthlyGoalCount(int count);

  /// No description provided for @monthlyGoalDecrease.
  ///
  /// In ar, this message translates to:
  /// **'إنقاص الهدف'**
  String get monthlyGoalDecrease;

  /// No description provided for @monthlyGoalIncrease.
  ///
  /// In ar, this message translates to:
  /// **'زيادة الهدف'**
  String get monthlyGoalIncrease;

  /// No description provided for @monthlyGoalSave.
  ///
  /// In ar, this message translates to:
  /// **'حفظ الهدف'**
  String get monthlyGoalSave;

  /// No description provided for @monthlyGoalRemove.
  ///
  /// In ar, this message translates to:
  /// **'إزالة الهدف'**
  String get monthlyGoalRemove;

  /// No description provided for @monthlyGoalSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ هدفك الشهري'**
  String get monthlyGoalSaved;

  /// No description provided for @monthlyGoalRemoved.
  ///
  /// In ar, this message translates to:
  /// **'تمت إزالة الهدف الشهري'**
  String get monthlyGoalRemoved;

  /// No description provided for @monthlyGoalFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر حفظ الهدف، حاول مرة أخرى.'**
  String get monthlyGoalFailed;

  /// عنوان صفحة الإشعارات
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get notificationsTitle;

  /// No description provided for @notificationsMarkAllRead.
  ///
  /// In ar, this message translates to:
  /// **'قراءة الكل'**
  String get notificationsMarkAllRead;

  /// No description provided for @notificationsAllRead.
  ///
  /// In ar, this message translates to:
  /// **'تمت القراءة'**
  String get notificationsAllRead;

  /// No description provided for @notificationsSettingsTooltip.
  ///
  /// In ar, this message translates to:
  /// **'إعدادات الإشعارات'**
  String get notificationsSettingsTooltip;

  /// No description provided for @notificationsToday.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get notificationsToday;

  /// No description provided for @notificationsThisWeek.
  ///
  /// In ar, this message translates to:
  /// **'هذا الأسبوع'**
  String get notificationsThisWeek;

  /// No description provided for @notificationsOlder.
  ///
  /// In ar, this message translates to:
  /// **'أقدم'**
  String get notificationsOlder;

  /// No description provided for @notificationsLoadFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل الإشعارات'**
  String get notificationsLoadFailed;

  /// No description provided for @notificationsEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد إشعارات بعد'**
  String get notificationsEmptyTitle;

  /// No description provided for @notificationsEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'سنُعلمك عند وصول طلبات أو تطابقات جديدة.'**
  String get notificationsEmptyBody;

  /// No description provided for @notificationsUnread.
  ///
  /// In ar, this message translates to:
  /// **'غير مقروء'**
  String get notificationsUnread;

  /// No description provided for @notificationsMarkFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحديث الإشعارات، حاول مرة أخرى.'**
  String get notificationsMarkFailed;

  /// No description provided for @notificationFullMatchTitle.
  ///
  /// In ar, this message translates to:
  /// **'تطابق كامل جديد'**
  String get notificationFullMatchTitle;

  /// No description provided for @notificationFullMatchBody.
  ///
  /// In ar, this message translates to:
  /// **'ظهر تطابق كامل جديد بنسبة {score}% مع {username}.'**
  String notificationFullMatchBody(int score, String username);

  /// No description provided for @notificationNewRequestTitle.
  ///
  /// In ar, this message translates to:
  /// **'طلب تبادل جديد'**
  String get notificationNewRequestTitle;

  /// No description provided for @notificationNewRequestBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{أرسلت لكِ {username} طلب تبادل: {teach} مقابل {learn}.} other{أرسل لك {username} طلب تبادل: {teach} مقابل {learn}.}}'**
  String notificationNewRequestBody(
    String gender,
    String username,
    String teach,
    String learn,
  );

  /// عنوان إشعار إلغاء الزميل للجلسة
  ///
  /// In ar, this message translates to:
  /// **'إلغاء جلسة'**
  String get notificationSessionCancelledTitle;

  /// No description provided for @notificationSessionCancelledBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{ألغت {username} جلستكما المقررة يوم {date} الساعة {time}. يمكنكِ إرسال طلب جديد بموعد آخر.} other{ألغى {username} جلستكما المقررة يوم {date} الساعة {time}. يمكنك إرسال طلب جديد بموعد آخر.}}'**
  String notificationSessionCancelledBody(
    String gender,
    String username,
    String date,
    String time,
  );

  /// عنوان إشعار تسجيل الزميل لعدم حضور الطالب
  ///
  /// In ar, this message translates to:
  /// **'فاتتك جلسة'**
  String get notificationSessionMissedTitle;

  /// No description provided for @notificationSessionMissedBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{سجّلت {username} أنكِ لم تحضري جلستكما يوم {date} الساعة {time}، فأُلغيت بلا نقاط. احرصي على مواعيدك القادمة.} other{سجّل {username} أنك لم تحضر جلستكما يوم {date} الساعة {time}، فأُلغيت بلا نقاط. احرص على مواعيدك القادمة.}}'**
  String notificationSessionMissedBody(
    String gender,
    String username,
    String date,
    String time,
  );

  /// No description provided for @notificationAnnouncementTitle.
  ///
  /// In ar, this message translates to:
  /// **'إعلان'**
  String get notificationAnnouncementTitle;

  /// عنوان إشعار حذف المدير لمهارة مكتوبة لا تليق
  ///
  /// In ar, this message translates to:
  /// **'حذف مهارة'**
  String get notificationSkillRemovedTitle;

  /// No description provided for @notificationSkillRemovedBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{حذف فريق الدعم «{skill}» من مهاراتكِ لأنها لا تناسب المنصة. يمكنكِ إضافة مهارة أخرى من «مهاراتي».} other{حذف فريق الدعم «{skill}» من مهاراتك لأنها لا تناسب المنصة. يمكنك إضافة مهارة أخرى من «مهاراتي».}}'**
  String notificationSkillRemovedBody(String gender, String skill);

  /// No description provided for @notificationSessionReminderTitle.
  ///
  /// In ar, this message translates to:
  /// **'تذكير بالجلسة'**
  String get notificationSessionReminderTitle;

  /// No description provided for @notificationSessionReminderBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{جلستكِ مع {username} اليوم الساعة {time}.} other{جلستك مع {username} اليوم الساعة {time}.}}'**
  String notificationSessionReminderBody(
    String gender,
    String username,
    String time,
  );

  /// No description provided for @notificationRequestAcceptedTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم قبول طلبك'**
  String get notificationRequestAcceptedTitle;

  /// No description provided for @notificationRequestAcceptedBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{قَبِلت {username} طلبكِ. الجلسة يوم {day} {time}.} other{قَبِل {username} طلبك. الجلسة يوم {day} {time}.}}'**
  String notificationRequestAcceptedBody(
    String gender,
    String username,
    String day,
    String time,
  );

  /// No description provided for @notificationRatingTitle.
  ///
  /// In ar, this message translates to:
  /// **'تقييم مطلوب'**
  String get notificationRatingTitle;

  /// No description provided for @notificationRatingBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{قيّمي جلستكِ مع {username} خلال يوم من نهايتها لتحصلي على نقاطكِ.} other{قيّم جلستك مع {username} خلال يوم من نهايتها لتحصل على نقاطك.}}'**
  String notificationRatingBody(String gender, String username);

  /// No description provided for @notificationPointsTitle.
  ///
  /// In ar, this message translates to:
  /// **'نقاط جديدة'**
  String get notificationPointsTitle;

  /// No description provided for @notificationPointsBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{حصلتِ على +{points} نقطة} other{حصلت على +{points} نقطة}}'**
  String notificationPointsBody(String gender, int points);

  /// No description provided for @notificationRequestRejectedTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم رفض طلبك'**
  String get notificationRequestRejectedTitle;

  /// No description provided for @notificationRequestRejectedBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{رفضت {username} طلبكِ. اضغطي لمعرفة السبب.} other{رفض {username} طلبك. اضغط لمعرفة السبب.}}'**
  String notificationRequestRejectedBody(String gender, String username);

  /// No description provided for @notificationSkillApprovedTitle.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة مهارة'**
  String get notificationSkillApprovedTitle;

  /// No description provided for @notificationSkillApprovedBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تمت الموافقة على مهارتكِ الجديدة} other{تمت الموافقة على مهارتك الجديدة}}'**
  String notificationSkillApprovedBody(String gender);

  /// No description provided for @notificationReportTitle.
  ///
  /// In ar, this message translates to:
  /// **'تحديث على بلاغ'**
  String get notificationReportTitle;

  /// No description provided for @notificationReportBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تم حل بلاغكِ. افتحي «بلاغاتي» لمعرفة التفاصيل.} other{تم حل بلاغك. افتح «بلاغاتي» لمعرفة التفاصيل.}}'**
  String notificationReportBody(String gender);

  /// No description provided for @notificationReportRepliedBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تم حل بلاغكِ، ومعه رد من فريق الدعم في «بلاغاتي».} other{تم حل بلاغك، ومعه رد من فريق الدعم في «بلاغاتي».}}'**
  String notificationReportRepliedBody(String gender);

  /// No description provided for @notificationJustNow.
  ///
  /// In ar, this message translates to:
  /// **'الآن'**
  String get notificationJustNow;

  /// No description provided for @notificationMinutesAgo.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{منذ دقيقة} =2{منذ دقيقتين} few{منذ {count} دقائق} many{منذ {count} دقيقة} other{منذ {count} دقيقة}}'**
  String notificationMinutesAgo(int count);

  /// No description provided for @notificationHoursAgo.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{منذ ساعة} =2{منذ ساعتين} few{منذ {count} ساعات} many{منذ {count} ساعة} other{منذ {count} ساعة}}'**
  String notificationHoursAgo(int count);

  /// No description provided for @notificationYesterdayAt.
  ///
  /// In ar, this message translates to:
  /// **'أمس • {time}'**
  String notificationYesterdayAt(String time);

  /// No description provided for @notificationDaysAgo.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{قبل يوم} =2{قبل يومين} few{قبل {count} أيام} many{قبل {count} يوماً} other{قبل {count} يوم}}'**
  String notificationDaysAgo(int count);

  /// No description provided for @notificationWeeksAgo.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{قبل أسبوع} =2{قبل أسبوعين} few{قبل {count} أسابيع} many{قبل {count} أسبوعاً} other{قبل {count} أسبوع}}'**
  String notificationWeeksAgo(int count);

  /// عنوان صفحة المساعدة والأمان
  ///
  /// In ar, this message translates to:
  /// **'المساعدة والأمان'**
  String get helpTitle;

  /// وسم أخضر في رأس المساعدة
  ///
  /// In ar, this message translates to:
  /// **'أمانك أولاً'**
  String get helpSafetyBadge;

  /// تبويب الأسئلة الشائعة
  ///
  /// In ar, this message translates to:
  /// **'مركز المساعدة'**
  String get helpTabCenter;

  /// تبويب الإبلاغ والدعم
  ///
  /// In ar, this message translates to:
  /// **'الإبلاغ والدعم'**
  String get helpTabSupport;

  /// تبويب الوثائق
  ///
  /// In ar, this message translates to:
  /// **'الميثاق والسياسة'**
  String get helpTabCharter;

  /// حقل البحث في الأسئلة الشائعة
  ///
  /// In ar, this message translates to:
  /// **'ابحث في الأسئلة...'**
  String get helpSearchHint;

  /// عنوان بطاقة الأسئلة
  ///
  /// In ar, this message translates to:
  /// **'الأسئلة الشائعة في حلقة'**
  String get helpFaqTitle;

  /// البحث بلا نتائج
  ///
  /// In ar, this message translates to:
  /// **'لا توجد أسئلة مطابقة لبحثك'**
  String get helpFaqNoResults;

  /// خطأ تحميل مركز المساعدة
  ///
  /// In ar, this message translates to:
  /// **'تعذّر التحميل'**
  String get helpLoadFailed;

  /// سؤال شائع
  ///
  /// In ar, this message translates to:
  /// **'كم مدة جلسة التبادل وما عدد المشاركين؟'**
  String get helpFaqSessionLengthQ;

  /// إجابة (مسودة)
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{مدة كل جلسة 60 دقيقة بالضبط، ويكون التبادل ثنائيًا بين طالبتين فقط عبر الإنترنت داخل منصة حلقة.} other{مدة كل جلسة 60 دقيقة بالضبط، ويكون التبادل ثنائيًا بين طالبين فقط عبر الإنترنت داخل منصة حلقة.}}'**
  String helpFaqSessionLengthA(String gender);

  /// سؤال شائع
  ///
  /// In ar, this message translates to:
  /// **'من يبدأ الشرح في الجلسة؟'**
  String get helpFaqWhoStartsQ;

  /// إجابة (مسودة)
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تبدأ مرسلة طلب التبادل بتعليم المهارة التي عرضتها، ثم تعلّمها زميلتها المهارة التي طلبت تعلّمها.} other{يبدأ مرسل طلب التبادل بتعليم المهارة التي عرضها، ثم يعلّمه زميله المهارة التي طلب تعلّمها.}}'**
  String helpFaqWhoStartsA(String gender);

  /// سؤال شائع
  ///
  /// In ar, this message translates to:
  /// **'متى تحتسب الجلسة مكتملة وتظهر التقييمات؟'**
  String get helpFaqCompletionQ;

  /// إجابة (مسودة)
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{بعد انتهاء الجلسة تقيّم كل طالبة زميلتها، والتقييم إلزامي للطرفين. ولا تظهر التقييمات إلا بعد أن ترسلها الطالبتان معًا.} other{بعد انتهاء الجلسة يقيّم كل طالب زميله، والتقييم إلزامي للطرفين. ولا تظهر التقييمات إلا بعد أن يرسلها الطالبان معًا.}}'**
  String helpFaqCompletionA(String gender);

  /// سؤال شائع
  ///
  /// In ar, this message translates to:
  /// **'ما الذي يراه الآخرون عني؟'**
  String get helpFaqPublicProfileQ;

  /// إجابة (مسودة)
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{ترى زميلاتكِ اسم المستخدم والنبذة ومهاراتكِ وتقييمكِ ونشاطكِ في المنصة. ولا يظهر أبدًا تاريخ ميلادكِ أو عمركِ أو جنسكِ أو رقم جوالكِ أو بريدكِ.} other{يرى زملاؤك اسم المستخدم والنبذة ومهاراتك وتقييمك ونشاطك في المنصة. ولا يظهر أبدًا تاريخ ميلادك أو عمرك أو جنسك أو رقم جوالك أو بريدك.}}'**
  String helpFaqPublicProfileA(String gender);

  /// سؤال شائع
  ///
  /// In ar, this message translates to:
  /// **'ماذا أفعل إذا طلب مني أحد معلوماتي الشخصية؟'**
  String get helpFaqPersonalInfoQ;

  /// إجابة (مسودة)
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{لا تشاركي رقمكِ أو بريدكِ أو حساباتكِ أو عنوانكِ مع أي أحد. أبلغي عن الطالبة من قائمة ⋮ في ملفها أو من تبويب «الإبلاغ والدعم»، ويمكنكِ حظرها، وأخبري وليّ أمركِ.} other{لا تشارك رقمك أو بريدك أو حساباتك أو عنوانك مع أي أحد. أبلغ عن الطالب من قائمة ⋮ في ملفه أو من تبويب «الإبلاغ والدعم»، ويمكنك حظره، وأخبر وليّ أمرك.}}'**
  String helpFaqPersonalInfoA(String gender);

  /// سؤال شائع
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{كيف أبلغ عن طالبة أو محتوى؟} other{كيف أبلغ عن طالب أو محتوى؟}}'**
  String helpFaqHowToReportQ(String gender);

  /// إجابة (مسودة)
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{من قائمة ⋮ في ملف الطالبة أو في تفاصيل التطابق، أو بإرسال طلب من تبويب «الإبلاغ والدعم». يراجع فريق حلقة البلاغ بسرية ويصلكِ إشعار بعد مراجعته، ورد طلبات الدعم يظهر في «بلاغاتي».} other{من قائمة ⋮ في ملف الطالب أو في تفاصيل التطابق، أو بإرسال طلب من تبويب «الإبلاغ والدعم». يراجع فريق حلقة البلاغ بسرية ويصلك إشعار بعد مراجعته، ورد طلبات الدعم يظهر في «بلاغاتي».}}'**
  String helpFaqHowToReportA(String gender);

  /// بطاقة المساعدة العاجلة
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تحتاجين مساعدة عاجلة؟} other{تحتاج مساعدة عاجلة؟}}'**
  String helpUrgentTitle(String gender);

  /// بطاقة المساعدة العاجلة
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{إذا شعرتِ بخطر أو بإيذاء، أخبري وليّ أمركِ أو شخصاً بالغاً تثقين به فوراً. «حلقة» ليست خدمة طوارئ.} other{إذا شعرت بخطر أو بإيذاء، أخبر وليّ أمرك أو شخصاً بالغاً تثق به فوراً. «حلقة» ليست خدمة طوارئ.}}'**
  String helpUrgentBody(String gender);

  /// زر الاتصال
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اتصلي بخط مساندة الطفل {number}} other{اتصل بخط مساندة الطفل {number}}}'**
  String helpCallHelpline(String gender, String number);

  /// تحت زر الاتصال
  ///
  /// In ar, this message translates to:
  /// **'مجاني وسري'**
  String get helpHelplineNote;

  /// فشل فتح تطبيق الاتصال
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تعذّر فتح الاتصال، اتصلي بالرقم {number} من هاتفكِ.} other{تعذّر فتح الاتصال، اتصل بالرقم {number} من هاتفك.}}'**
  String helpCallFailed(String gender, String number);

  /// عنوان نموذج الدعم
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تواصلي مع فريق الدعم} other{تواصل مع فريق الدعم}}'**
  String helpSupportTitle(String gender);

  /// وصف نموذج الدعم
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تصل رسالتكِ مباشرة إلى فريق الدعم والإشراف في حلقة للمراجعة.} other{تصل رسالتك مباشرة إلى فريق الدعم والإشراف في حلقة للمراجعة.}}'**
  String helpSupportBody(String gender);

  /// عنوان قائمة نوع الطلب
  ///
  /// In ar, this message translates to:
  /// **'نوع الطلب'**
  String get helpRequestType;

  /// نوع طلب
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{إبلاغ عن طالبة} other{إبلاغ عن طالب}}'**
  String helpTypeReportStudent(String gender);

  /// نوع طلب
  ///
  /// In ar, this message translates to:
  /// **'إبلاغ عن محتوى'**
  String get helpTypeReportContent;

  /// نوع طلب
  ///
  /// In ar, this message translates to:
  /// **'مشكلة تقنية'**
  String get helpTypeTechnical;

  /// نوع طلب
  ///
  /// In ar, this message translates to:
  /// **'استفسار'**
  String get helpTypeInquiry;

  /// حقل الموضوع
  ///
  /// In ar, this message translates to:
  /// **'موضوع الاستفسار'**
  String get helpSubjectLabel;

  /// تلميح الموضوع
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اكتبي عنواناً مختصراً...} other{اكتب عنواناً مختصراً...}}'**
  String helpSubjectHint(String gender);

  /// حقل التفاصيل
  ///
  /// In ar, this message translates to:
  /// **'التفاصيل'**
  String get helpDetailsLabel;

  /// تلميح التفاصيل
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اشرحي التفاصيل باختصار...} other{اشرح التفاصيل باختصار...}}'**
  String helpDetailsHint(String gender);

  /// No description provided for @helpDetailsCounter.
  ///
  /// In ar, this message translates to:
  /// **'{count} / {max}'**
  String helpDetailsCounter(int count, int max);

  /// تنبيه الخصوصية في النموذج
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{لا تكتبي أرقام تواصل أو معلومات شخصية} other{لا تكتب أرقام تواصل أو معلومات شخصية}}'**
  String helpPrivacyNote(String gender);

  /// زر إرسال الطلب
  ///
  /// In ar, this message translates to:
  /// **'إرسال'**
  String get helpSend;

  /// تحت زر الإرسال
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{سنراجع طلبكِ ونُعلمكِ بالنتيجة في الإشعارات.} other{سنراجع طلبك ونُعلمك بالنتيجة في الإشعارات.}}'**
  String helpSendNote(String gender);

  /// فشل الإرسال
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تعذّر إرسال الطلب، حاولي مرة أخرى.} other{تعذّر إرسال الطلب، حاول مرة أخرى.}}'**
  String helpSendFailed(String gender);

  /// بطاقة النجاح
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تم إرسال طلبكِ، وسنُعلمكِ بالنتيجة.} other{تم إرسال طلبك، وسنُعلمك بالنتيجة.}}'**
  String helpSentTitle(String gender);

  /// بطاقة النجاح
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{وصل طلبكِ إلى فريق الدعم والإشراف في حلقة، ويمكنكِ متابعة حالته من قائمة بلاغاتكِ أدناه.} other{وصل طلبك إلى فريق الدعم والإشراف في حلقة، ويمكنك متابعة حالته من قائمة بلاغاتك أدناه.}}'**
  String helpSentBody(String gender);

  /// زر بطاقة النجاح
  ///
  /// In ar, this message translates to:
  /// **'إرسال طلب آخر'**
  String get helpSendAnother;

  /// عنوان قائمة البلاغات
  ///
  /// In ar, this message translates to:
  /// **'بلاغاتي'**
  String get helpMyReports;

  /// قائمة البلاغات فارغة
  ///
  /// In ar, this message translates to:
  /// **'لا توجد بلاغات بعد'**
  String get helpReportsEmpty;

  /// خطأ تحميل البلاغات
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل البلاغات'**
  String get helpReportsLoadFailed;

  /// No description provided for @helpReportTitle.
  ///
  /// In ar, this message translates to:
  /// **'{type} — {subject}'**
  String helpReportTitle(String type, String subject);

  /// حالة بلاغ
  ///
  /// In ar, this message translates to:
  /// **'قيد المراجعة'**
  String get helpStatusInReview;

  /// حالة بلاغ
  ///
  /// In ar, this message translates to:
  /// **'تم الحل'**
  String get helpStatusResolved;

  /// عنوان صفحة تعديل الملف
  ///
  /// In ar, this message translates to:
  /// **'تعديل الملف الشخصي'**
  String get profileEditTitle;

  /// شرح تحت الصورة الشخصية
  ///
  /// In ar, this message translates to:
  /// **'تظهر الأحرف الأولى من اسمك بدل الصورة حفاظًا على خصوصيتك'**
  String get profileEditAvatarNote;

  /// عنوان بطاقة البيانات العامة
  ///
  /// In ar, this message translates to:
  /// **'البيانات العامة'**
  String get profileEditPublicTitle;

  /// شرح بطاقة البيانات العامة
  ///
  /// In ar, this message translates to:
  /// **'تظهر لزملائك في ملفك العام'**
  String get profileEditPublicSubtitle;

  /// حقل الاسم الأول
  ///
  /// In ar, this message translates to:
  /// **'الاسم الأول'**
  String get profileEditFirstName;

  /// حقل اسم العائلة
  ///
  /// In ar, this message translates to:
  /// **'اسم العائلة'**
  String get profileEditLastName;

  /// خطأ حقل فارغ
  ///
  /// In ar, this message translates to:
  /// **'هذا الحقل مطلوب'**
  String get profileEditFieldRequired;

  /// خطأ اسم مستخدم لطالب آخر
  ///
  /// In ar, this message translates to:
  /// **'اسم المستخدم مستخدم مسبقًا'**
  String get profileEditUsernameTaken;

  /// حقل النبذة
  ///
  /// In ar, this message translates to:
  /// **'نبذة عني'**
  String get profileEditBio;

  /// No description provided for @profileEditBioHint.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اكتبي نبذة قصيرة عن اهتماماتكِ} other{اكتب نبذة قصيرة عن اهتماماتك}}'**
  String profileEditBioHint(String gender);

  /// No description provided for @profileEditCounter.
  ///
  /// In ar, this message translates to:
  /// **'{count} / {max}'**
  String profileEditCounter(int count, int max);

  /// حقل المدرسة
  ///
  /// In ar, this message translates to:
  /// **'اسم المدرسة (اختياري)'**
  String get profileEditSchool;

  /// تلميح حقل المدرسة
  ///
  /// In ar, this message translates to:
  /// **'مثال: ثانوية النخبة'**
  String get profileEditSchoolHint;

  /// عنوان بطاقة البيانات الدراسية
  ///
  /// In ar, this message translates to:
  /// **'البيانات الدراسية'**
  String get profileEditStudyTitle;

  /// شرح بطاقة البيانات الدراسية
  ///
  /// In ar, this message translates to:
  /// **'تُستخدم لمطابقتك مع زملاء مناسبين ولا تظهر للآخرين'**
  String get profileEditStudySubtitle;

  /// بداية سطر التواصل مع الدعم
  ///
  /// In ar, this message translates to:
  /// **'لتغيير المرحلة أو الصف'**
  String get profileEditStudyNote;

  /// No description provided for @profileEditContactSupport.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تواصلي مع فريق الدعم} other{تواصل مع فريق الدعم}}'**
  String profileEditContactSupport(String gender);

  /// عنوان بطاقة بيانات الحساب
  ///
  /// In ar, this message translates to:
  /// **'بيانات الحساب'**
  String get profileEditAccountTitle;

  /// وسيلة التحقق الموثقة
  ///
  /// In ar, this message translates to:
  /// **'وسيلة التحقق'**
  String get profileEditContactLabel;

  /// رابط تغيير كلمة المرور
  ///
  /// In ar, this message translates to:
  /// **'تغيير كلمة المرور'**
  String get profileEditChangePassword;

  /// زر الحفظ
  ///
  /// In ar, this message translates to:
  /// **'حفظ التغييرات'**
  String get profileEditSave;

  /// زر الإلغاء
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get profileEditCancel;

  /// رسالة نجاح الحفظ
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ التغييرات'**
  String get profileEditSaved;

  /// رسالة فشل الحفظ
  ///
  /// In ar, this message translates to:
  /// **'تعذّر حفظ التغييرات، حاول مرة أخرى'**
  String get profileEditSaveFailed;

  /// عنوان نافذة تجاهل التغييرات
  ///
  /// In ar, this message translates to:
  /// **'تجاهل التغييرات؟'**
  String get profileDiscardTitle;

  /// No description provided for @profileDiscardBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{لديكِ تعديلات غير محفوظة على ملفكِ الشخصي. هل تريدين تجاهلها والعودة؟} other{لديك تعديلات غير محفوظة على ملفك الشخصي. هل تريد تجاهلها والعودة؟}}'**
  String profileDiscardBody(String gender);

  /// زر تجاهل التغييرات
  ///
  /// In ar, this message translates to:
  /// **'تجاهل'**
  String get profileDiscardConfirm;

  /// زر البقاء في التعديل
  ///
  /// In ar, this message translates to:
  /// **'متابعة التعديل'**
  String get profileDiscardKeepEditing;

  /// عنوان صفحة إكمال الملف
  ///
  /// In ar, this message translates to:
  /// **'إكمال الملف'**
  String get profileCompletionTitle;

  /// No description provided for @profileCompletionPercent.
  ///
  /// In ar, this message translates to:
  /// **'{percent}%'**
  String profileCompletionPercent(int percent);

  /// No description provided for @profileCompletionPercentTitle.
  ///
  /// In ar, this message translates to:
  /// **'ملفك مكتمل بنسبة {percent}%'**
  String profileCompletionPercentTitle(int percent);

  /// شرح البطاقة قبل الاكتمال
  ///
  /// In ar, this message translates to:
  /// **'الملف المكتمل يساعدنا على اقتراح تطابقات أدق لك'**
  String get profileCompletionPercentBody;

  /// عنوان البطاقة عند الاكتمال
  ///
  /// In ar, this message translates to:
  /// **'ملفك مكتمل 100%'**
  String get profileCompletionDoneTitle;

  /// No description provided for @profileCompletionDoneBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{أنتِ جاهزة الآن للحصول على أدق التطابقات في حلقة} other{أنت جاهز الآن للحصول على أدق التطابقات في حلقة}}'**
  String profileCompletionDoneBody(String gender);

  /// عنوان بطاقة الخطوات
  ///
  /// In ar, this message translates to:
  /// **'خطوات إكمال الملف'**
  String get profileCompletionStepsTitle;

  /// خطوة
  ///
  /// In ar, this message translates to:
  /// **'البيانات الأساسية'**
  String get profileCompletionStepBasic;

  /// شرح خطوة البيانات الأساسية
  ///
  /// In ar, this message translates to:
  /// **'الاسم واسم المستخدم'**
  String get profileCompletionStepBasicHint;

  /// خطوة
  ///
  /// In ar, this message translates to:
  /// **'نبذة عني'**
  String get profileCompletionStepBio;

  /// No description provided for @profileCompletionStepBioHint.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{أضيفي نبذة قصيرة عنكِ} other{أضف نبذة قصيرة عنك}}'**
  String profileCompletionStepBioHint(String gender);

  /// خطوة
  ///
  /// In ar, this message translates to:
  /// **'مهارات أستطيع تعليمها'**
  String get profileCompletionStepTeach;

  /// خطوة
  ///
  /// In ar, this message translates to:
  /// **'مهارات أريد تعلمها'**
  String get profileCompletionStepLearn;

  /// No description provided for @profileCompletionSkillsHint.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{أضيفي مهارة واحدة على الأقل} other{أضف مهارة واحدة على الأقل}}'**
  String profileCompletionSkillsHint(String gender);

  /// No description provided for @profileCompletionSkillsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{مهارة واحدة} =2{مهارتان} few{{count} مهارات} other{{count} مهارة}}'**
  String profileCompletionSkillsCount(int count);

  /// خطوة وعنوان بطاقة الجدول
  ///
  /// In ar, this message translates to:
  /// **'الأوقات المتاحة'**
  String get profileCompletionStepTimes;

  /// No description provided for @profileCompletionTimesHint.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{حددي متى يناسبكِ التبادل} other{حدد متى يناسبك التبادل}}'**
  String profileCompletionTimesHint(String gender);

  /// No description provided for @profileCompletionWeeklyPeriods.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{فترة واحدة أسبوعيًا} =2{فترتان أسبوعيًا} few{{count} فترات أسبوعيًا} other{{count} فترة أسبوعيًا}}'**
  String profileCompletionWeeklyPeriods(int count);

  /// No description provided for @availabilityBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اختاري الأيام والفترات التي تناسبكِ للجلسات. مدة الجلسة 60 دقيقة دائمًا.} other{اختر الأيام والفترات التي تناسبك للجلسات. مدة الجلسة 60 دقيقة دائمًا.}}'**
  String availabilityBody(String gender);

  /// رأس عمود الأيام
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get availabilityDayHeader;

  /// فترة 2–4
  ///
  /// In ar, this message translates to:
  /// **'بعد الظهر'**
  String get availabilityAfternoon;

  /// فترة 4–6
  ///
  /// In ar, this message translates to:
  /// **'العصر'**
  String get availabilityLateAfternoon;

  /// فترة 6–8
  ///
  /// In ar, this message translates to:
  /// **'المساء'**
  String get availabilityEvening;

  /// No description provided for @availabilityHours.
  ///
  /// In ar, this message translates to:
  /// **'{start}–{end} م'**
  String availabilityHours(int start, int end);

  /// No description provided for @availabilitySelected.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اخترتِ {periods}} other{اخترت {periods}}}'**
  String availabilitySelected(String gender, String periods);

  /// No description provided for @availabilityNone.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{لم تحددي أي وقت بعد} other{لم تحدد أي وقت بعد}}'**
  String availabilityNone(String gender);

  /// زر مسح الأوقات
  ///
  /// In ar, this message translates to:
  /// **'مسح الكل'**
  String get availabilityClearAll;

  /// تنبيه الخصوصية أسفل الجدول
  ///
  /// In ar, this message translates to:
  /// **'أوقاتك تظهر لزملائك عند إرسال طلب تبادل لتسهيل اختيار الموعد، ولا تظهر في ملفك العام.'**
  String get availabilityPrivacyNote;

  /// No description provided for @availabilitySlotSemantics.
  ///
  /// In ar, this message translates to:
  /// **'{day}، {period} {hours}'**
  String availabilitySlotSemantics(String day, String period, String hours);

  /// رسالة فشل حفظ الأوقات
  ///
  /// In ar, this message translates to:
  /// **'تعذّر حفظ الأوقات، حاول مرة أخرى'**
  String get availabilitySaveFailed;

  /// No description provided for @sessionChatLive.
  ///
  /// In ar, this message translates to:
  /// **'الجلسة جارية • متبقٍ {time}'**
  String sessionChatLive(String time);

  /// حالة الشات بعد نهاية الوقت قبل التقييم
  ///
  /// In ar, this message translates to:
  /// **'انتهى وقت الجلسة'**
  String get sessionChatTimeUp;

  /// حالة الشات بعد التقييم
  ///
  /// In ar, this message translates to:
  /// **'جلسة مكتملة'**
  String get sessionChatCompleted;

  /// No description provided for @sessionChatCancelled.
  ///
  /// In ar, this message translates to:
  /// **'جلسة ملغاة'**
  String get sessionChatCancelled;

  /// No description provided for @sessionChatCancelledNote.
  ///
  /// In ar, this message translates to:
  /// **'أُلغيت هذه الجلسة، والمحادثة متاحة للقراءة فقط.'**
  String get sessionChatCancelledNote;

  /// No description provided for @sessionChatNoShow.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{زميلتي لم تحضر} other{زميلي لم يحضر}}'**
  String sessionChatNoShow(String gender);

  /// No description provided for @sessionChatNoShowNotYet.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{متاح بعد 15 دقيقة من بداية الجلسة إذا لم تكتب زميلتك أي رسالة.} other{متاح بعد 15 دقيقة من بداية الجلسة إذا لم يكتب زميلك أي رسالة.}}'**
  String sessionChatNoShowNotYet(String gender);

  /// No description provided for @sessionChatNoShowConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الجلسة لعدم الحضور؟'**
  String get sessionChatNoShowConfirmTitle;

  /// No description provided for @sessionChatNoShowConfirmBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{ستُلغى الجلسة بلا نقاط لأي طرف، وسيصل لزميلتك إشعار بأنها لم تحضر. يمكنكِ إرسال طلب جديد بموعد آخر.} other{ستُلغى الجلسة بلا نقاط لأي طرف، وسيصل لزميلك إشعار بأنه لم يحضر. يمكنك إرسال طلب جديد بموعد آخر.}}'**
  String sessionChatNoShowConfirmBody(String gender);

  /// No description provided for @sessionChatNoShowConfirm.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الجلسة'**
  String get sessionChatNoShowConfirm;

  /// No description provided for @sessionChatNoShowWait.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{سأنتظرها} other{سأنتظره}}'**
  String sessionChatNoShowWait(String gender);

  /// No description provided for @sessionChatNoShowDone.
  ///
  /// In ar, this message translates to:
  /// **'أُلغيت الجلسة لعدم الحضور'**
  String get sessionChatNoShowDone;

  /// No description provided for @sessionChatNoShowFailed.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تعذّر إلغاء الجلسة، حاولي مرة أخرى} other{تعذّر إلغاء الجلسة، حاول مرة أخرى}}'**
  String sessionChatNoShowFailed(String gender);

  /// No description provided for @sessionChatNoShowCancelled.
  ///
  /// In ar, this message translates to:
  /// **'أُلغيت لعدم الحضور'**
  String get sessionChatNoShowCancelled;

  /// No description provided for @sessionChatContactBlocked.
  ///
  /// In ar, this message translates to:
  /// **'لا يُسمح بمشاركة أرقام الجوال أو الروابط أو البريد في الشات، حفاظًا على أمانك. الجلسات داخل حلقة فقط.'**
  String get sessionChatContactBlocked;

  /// زر في رأس الشات
  ///
  /// In ar, this message translates to:
  /// **'إنهاء الجلسة'**
  String get sessionChatEnd;

  /// في قائمة الشات
  ///
  /// In ar, this message translates to:
  /// **'عرض الملف العام'**
  String get sessionChatViewProfile;

  /// في قائمة الشات
  ///
  /// In ar, this message translates to:
  /// **'إبلاغ'**
  String get sessionChatReport;

  /// No description provided for @sessionChatEarlyLimit.
  ///
  /// In ar, this message translates to:
  /// **'انتهت رسائل ما قبل الموعد، وتُفتح الكتابة قبله بـ {minutes} دقيقة.'**
  String sessionChatEarlyLimit(int minutes);

  /// No description provided for @sessionChatEarlyTextOnly.
  ///
  /// In ar, this message translates to:
  /// **'قبل الموعد تُرسل الرسائل النصية فقط، والمرفقات والصوت تُفتح قبله بـ {minutes} دقيقة.'**
  String sessionChatEarlyTextOnly(int minutes);

  /// No description provided for @sessionChatEarlyLeft.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{بقيت لك رسالة واحدة قبل الموعد} other{بقيت لك رسالتان قبل الموعد}}'**
  String sessionChatEarlyLeft(int count);

  /// No description provided for @sessionChatEarlyLocked.
  ///
  /// In ar, this message translates to:
  /// **'تُفتح الكتابة قبل الموعد بـ {minutes} دقيقة.'**
  String sessionChatEarlyLocked(int minutes);

  /// No description provided for @sessionChatUpcomingBanner.
  ///
  /// In ar, this message translates to:
  /// **'الجلسة يوم {day} {time}. قبلها رسالتان نصيتان لكل منكما للتنسيق، وتُفتح الكتابة كاملة قبل الموعد بـ {minutes} دقيقة.'**
  String sessionChatUpcomingBanner(String day, String time, int minutes);

  /// بطاقة الأهداف المثبتة
  ///
  /// In ar, this message translates to:
  /// **'أهداف الجلسة'**
  String get sessionChatGoals;

  /// No description provided for @sessionChatYouTeachFirst.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{أنتِ تعلّمين أولًا: {skill}} other{أنت تعلّم أولًا: {skill}}}'**
  String sessionChatYouTeachFirst(String gender, String skill);

  /// No description provided for @sessionChatThenYouLearn.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{ثم تتعلّمين: {skill}} other{ثم تتعلّم: {skill}}}'**
  String sessionChatThenYouLearn(String gender, String skill);

  /// No description provided for @sessionChatPeerTeachesFirst.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{زميلتكِ تعلّم أولًا: {skill}} other{زميلك يعلّم أولًا: {skill}}}'**
  String sessionChatPeerTeachesFirst(String gender, String skill);

  /// No description provided for @sessionChatThenYouTeach.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{ثم تعلّمين: {skill}} other{ثم تعلّم: {skill}}}'**
  String sessionChatThenYouTeach(String gender, String skill);

  /// فاصل التاريخ
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get sessionChatToday;

  /// فاصل التاريخ
  ///
  /// In ar, this message translates to:
  /// **'أمس'**
  String get sessionChatYesterday;

  /// سطر نظام في الشات بعد لقطة الطالب للشاشة
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{أخذتِ لقطة شاشة} other{أخذتَ لقطة شاشة}}'**
  String sessionChatScreenshotMine(String gender);

  /// سطر نظام في الشات بعد لقطة الزميل للشاشة
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{أخذت {name} لقطة شاشة} other{أخذ {name} لقطة شاشة}}'**
  String sessionChatScreenshotPeer(String gender, String name);

  /// No description provided for @sessionChatAccepted.
  ///
  /// In ar, this message translates to:
  /// **'تم قبول التبادل • الجلسة {day} {time} لمدة {minutes} دقيقة'**
  String sessionChatAccepted(String day, String time, int minutes);

  /// حقل الرسالة
  ///
  /// In ar, this message translates to:
  /// **'اكتب رسالة…'**
  String get sessionChatInputHint;

  /// زر المرفق وعنوان لوحته
  ///
  /// In ar, this message translates to:
  /// **'إرسال مرفق'**
  String get sessionChatAttach;

  /// زر الميكروفون
  ///
  /// In ar, this message translates to:
  /// **'تسجيل رسالة صوتية'**
  String get sessionChatRecord;

  /// زر الإرسال
  ///
  /// In ar, this message translates to:
  /// **'إرسال'**
  String get sessionChatSend;

  /// زر الحذف أثناء التسجيل
  ///
  /// In ar, this message translates to:
  /// **'إلغاء التسجيل'**
  String get sessionChatCancelRecording;

  /// شريط التسجيل
  ///
  /// In ar, this message translates to:
  /// **'جارٍ التسجيل…'**
  String get sessionChatRecording;

  /// No description provided for @sessionChatRecordingTime.
  ///
  /// In ar, this message translates to:
  /// **'{elapsed} / {max}'**
  String sessionChatRecordingTime(String elapsed, String max);

  /// شريط الشات المغلق
  ///
  /// In ar, this message translates to:
  /// **'انتهت المحادثة بعد 24 ساعة من الجلسة، وهي متاحة للقراءة فقط.'**
  String get sessionChatClosed;

  /// خيار مرفق
  ///
  /// In ar, this message translates to:
  /// **'صورة من المعرض'**
  String get sessionChatAttachGallery;

  /// خيار مرفق
  ///
  /// In ar, this message translates to:
  /// **'التقاط صورة'**
  String get sessionChatAttachCamera;

  /// خيار مرفق
  ///
  /// In ar, this message translates to:
  /// **'ملف (PDF أو Office)'**
  String get sessionChatAttachDocument;

  /// No description provided for @sessionChatAttachNote.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{الحد الأقصى 10 ميجابايت للملف. لا تشاركي معلومات شخصية مثل رقم الجوال أو العنوان.} other{الحد الأقصى 10 ميجابايت للملف. لا تشارك معلومات شخصية مثل رقم الجوال أو العنوان.}}'**
  String sessionChatAttachNote(String gender);

  /// إجراء على رسالة
  ///
  /// In ar, this message translates to:
  /// **'نسخ'**
  String get sessionChatCopy;

  /// بعد النسخ
  ///
  /// In ar, this message translates to:
  /// **'تم نسخ الرسالة'**
  String get sessionChatCopied;

  /// إجراء على رسالة
  ///
  /// In ar, this message translates to:
  /// **'إبلاغ عن الرسالة'**
  String get sessionChatReportMessage;

  /// نافذة تأكيد الإنهاء
  ///
  /// In ar, this message translates to:
  /// **'إنهاء الجلسة؟'**
  String get sessionEndTitle;

  /// No description provided for @sessionEndBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{بعد الإنهاء سيُطلب منكِ تقييم الجلسة، ويبقى بإمكانكِ قراءة المحادثة.} other{بعد الإنهاء سيُطلب منك تقييم الجلسة، ويبقى بإمكانك قراءة المحادثة.}}'**
  String sessionEndBody(String gender);

  /// زر تأكيد الإنهاء
  ///
  /// In ar, this message translates to:
  /// **'إنهاء وتقييم'**
  String get sessionEndConfirm;

  /// زر البقاء
  ///
  /// In ar, this message translates to:
  /// **'متابعة الجلسة'**
  String get sessionEndContinue;

  /// عند محاولة الإنهاء قبل الموعد
  ///
  /// In ar, this message translates to:
  /// **'يمكن إنهاء الجلسة بعد بدء موعدها'**
  String get sessionNotStarted;

  /// رفض مرفق كبير
  ///
  /// In ar, this message translates to:
  /// **'الملف أكبر من 10 ميجابايت'**
  String get sessionChatFileTooLarge;

  /// ملف تجريبي بلا نسخة على الجهاز أو فشل الفتح
  ///
  /// In ar, this message translates to:
  /// **'تعذّر فتح الملف'**
  String get sessionChatFileUnavailable;

  /// لا تطبيق قارئ لنوع الملف
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد تطبيق على جهازك يفتح هذا الملف'**
  String get sessionChatNoAppToOpen;

  /// No description provided for @sessionChatMicDenied.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اسمحي للتطبيق باستخدام الميكروفون لتسجيل رسالة صوتية} other{اسمح للتطبيق باستخدام الميكروفون لتسجيل رسالة صوتية}}'**
  String sessionChatMicDenied(String gender);

  /// فشل إرسال رسالة
  ///
  /// In ar, this message translates to:
  /// **'تعذّر الإرسال، حاول مرة أخرى'**
  String get sessionChatSendFailed;

  /// No description provided for @sessionChatSizeMb.
  ///
  /// In ar, this message translates to:
  /// **'{size} ميجابايت'**
  String sessionChatSizeMb(String size);

  /// No description provided for @sessionChatSizeKb.
  ///
  /// In ar, this message translates to:
  /// **'{size} كيلوبايت'**
  String sessionChatSizeKb(int size);

  /// No description provided for @sessionChatVoice.
  ///
  /// In ar, this message translates to:
  /// **'رسالة صوتية {duration}'**
  String sessionChatVoice(String duration);

  /// وصف صورة لقارئ الشاشة
  ///
  /// In ar, this message translates to:
  /// **'صورة'**
  String get sessionChatImage;

  /// زر الرسالة الصوتية
  ///
  /// In ar, this message translates to:
  /// **'تشغيل'**
  String get sessionChatPlay;

  /// زر الرسالة الصوتية
  ///
  /// In ar, this message translates to:
  /// **'إيقاف مؤقت'**
  String get sessionChatPause;

  /// إغلاق اللوحة أو الصورة
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get sessionChatClose;

  /// عنوان صفحة التقييم
  ///
  /// In ar, this message translates to:
  /// **'تقييم الجلسة'**
  String get ratingTitle;

  /// No description provided for @ratingQuestion.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{كيف كانت جلستكِ مع {peer}؟} other{كيف كانت جلستك مع {peer}؟}}'**
  String ratingQuestion(String gender, String peer);

  /// No description provided for @ratingStars1.
  ///
  /// In ar, this message translates to:
  /// **'ضعيفة'**
  String get ratingStars1;

  /// No description provided for @ratingStars2.
  ///
  /// In ar, this message translates to:
  /// **'مقبولة'**
  String get ratingStars2;

  /// No description provided for @ratingStars3.
  ///
  /// In ar, this message translates to:
  /// **'جيدة'**
  String get ratingStars3;

  /// No description provided for @ratingStars4.
  ///
  /// In ar, this message translates to:
  /// **'جيدة جدًا'**
  String get ratingStars4;

  /// وصف النجوم من 1 إلى 5
  ///
  /// In ar, this message translates to:
  /// **'ممتازة'**
  String get ratingStars5;

  /// No description provided for @ratingStarSemantics.
  ///
  /// In ar, this message translates to:
  /// **'{stars} من 5'**
  String ratingStarSemantics(int stars);

  /// No description provided for @ratingLikedTitle.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{ما الذي أعجبكِ؟} other{ما الذي أعجبك؟}}'**
  String ratingLikedTitle(String gender);

  /// عنوان الملاحظات لأقل من 4 نجوم
  ///
  /// In ar, this message translates to:
  /// **'ما الذي يمكن تحسينه؟'**
  String get ratingImproveTitle;

  /// ملاحظة جاهزة
  ///
  /// In ar, this message translates to:
  /// **'شرح واضح'**
  String get ratingTagClear;

  /// No description provided for @ratingTagPunctual.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{ملتزمة بالوقت} other{ملتزم بالوقت}}'**
  String ratingTagPunctual(String gender);

  /// No description provided for @ratingTagPatient.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{صبورة ومتعاونة} other{صبور ومتعاون}}'**
  String ratingTagPatient(String gender);

  /// ملاحظة جاهزة
  ///
  /// In ar, this message translates to:
  /// **'حققنا الأهداف'**
  String get ratingTagGoalsMet;

  /// ملاحظة جاهزة
  ///
  /// In ar, this message translates to:
  /// **'مواد مفيدة'**
  String get ratingTagUseful;

  /// No description provided for @ratingTagLate.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تأخرت عن الموعد} other{تأخر عن الموعد}}'**
  String ratingTagLate(String gender);

  /// ملاحظة جاهزة
  ///
  /// In ar, this message translates to:
  /// **'الشرح غير واضح'**
  String get ratingTagUnclear;

  /// ملاحظة جاهزة
  ///
  /// In ar, this message translates to:
  /// **'لم نحقق الأهداف'**
  String get ratingTagGoalsMissed;

  /// ملاحظة جاهزة
  ///
  /// In ar, this message translates to:
  /// **'مشكلة في الاتصال'**
  String get ratingTagConnection;

  /// ملاحظة بنص حر
  ///
  /// In ar, this message translates to:
  /// **'أخرى'**
  String get ratingTagOther;

  /// No description provided for @ratingNoteHint.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اكتبي ملاحظتكِ…} other{اكتب ملاحظتك…}}'**
  String ratingNoteHint(String gender);

  /// No description provided for @ratingPrivacyNote.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{لن يظهر تقييمكِ لزميلتكِ إلا بعد أن ترسل تقييمها أيضًا.} other{لن يظهر تقييمك لزميلك إلا بعد أن يرسل تقييمه أيضًا.}}'**
  String ratingPrivacyNote(String gender);

  /// زر الإرسال
  ///
  /// In ar, this message translates to:
  /// **'إرسال التقييم'**
  String get ratingSubmit;

  /// فشل الإرسال
  ///
  /// In ar, this message translates to:
  /// **'تعذّر إرسال التقييم، حاول مرة أخرى'**
  String get ratingFailed;

  /// No description provided for @ratingSentTitle.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تم إرسال تقييمكِ} other{تم إرسال تقييمك}}'**
  String ratingSentTitle(String gender);

  /// No description provided for @ratingSentPoints.
  ///
  /// In ar, this message translates to:
  /// **'+{points} نقطة'**
  String ratingSentPoints(int points);

  /// No description provided for @ratingSentBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{ستظهر نتيجة التقييم عندما ترسل زميلتكِ تقييمها.} other{ستظهر نتيجة التقييم عندما يرسل زميلك تقييمه.}}'**
  String ratingSentBody(String gender);

  /// زر بعد الإرسال
  ///
  /// In ar, this message translates to:
  /// **'العودة إلى جلساتي'**
  String get ratingBackToSessions;

  /// فشل السحب للتحديث، والبيانات السابقة باقية
  ///
  /// In ar, this message translates to:
  /// **'تعذّر التحديث، حاول مرة أخرى.'**
  String get refreshFailed;

  /// No description provided for @adminHomeGreeting.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً بك، مدير حلقة'**
  String get adminHomeGreeting;

  /// No description provided for @adminHomeWaitingTitle.
  ///
  /// In ar, this message translates to:
  /// **'بانتظار مراجعتك'**
  String get adminHomeWaitingTitle;

  /// No description provided for @adminHomeReviewNow.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة الآن'**
  String get adminHomeReviewNow;

  /// No description provided for @adminWaitingSupport.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{لا طلبات دعم} =1{طلب دعم واحد} =2{طلبا دعم} few{{count} طلبات دعم} other{{count} طلب دعم}}'**
  String adminWaitingSupport(int count);

  /// No description provided for @adminSectionReports.
  ///
  /// In ar, this message translates to:
  /// **'بلاغات الطلاب'**
  String get adminSectionReports;

  /// No description provided for @adminSectionSupport.
  ///
  /// In ar, this message translates to:
  /// **'طلبات الدعم'**
  String get adminSectionSupport;

  /// No description provided for @adminSectionSkills.
  ///
  /// In ar, this message translates to:
  /// **'المهارات'**
  String get adminSectionSkills;

  /// No description provided for @adminAnnouncementTitle.
  ///
  /// In ar, this message translates to:
  /// **'إرسال إعلان'**
  String get adminAnnouncementTitle;

  /// No description provided for @adminAnnouncementEntry.
  ///
  /// In ar, this message translates to:
  /// **'إشعار لكل الطلاب أو لفئة منهم'**
  String get adminAnnouncementEntry;

  /// No description provided for @adminAudienceTitle.
  ///
  /// In ar, this message translates to:
  /// **'الفئة المستهدفة'**
  String get adminAudienceTitle;

  /// No description provided for @adminAudienceGender.
  ///
  /// In ar, this message translates to:
  /// **'الطلاب'**
  String get adminAudienceGender;

  /// No description provided for @adminAudienceAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get adminAudienceAll;

  /// No description provided for @adminAudienceMale.
  ///
  /// In ar, this message translates to:
  /// **'طلاب'**
  String get adminAudienceMale;

  /// No description provided for @adminAudienceFemale.
  ///
  /// In ar, this message translates to:
  /// **'طالبات'**
  String get adminAudienceFemale;

  /// No description provided for @adminAudienceAllStages.
  ///
  /// In ar, this message translates to:
  /// **'كل المراحل'**
  String get adminAudienceAllStages;

  /// No description provided for @adminAudienceCounting.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ حساب العدد…'**
  String get adminAudienceCounting;

  /// No description provided for @adminAudienceCountFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر حساب العدد'**
  String get adminAudienceCountFailed;

  /// No description provided for @adminAudienceCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{سيصل إلى طالب واحد} =2{سيصل إلى طالبَين} few{سيصل إلى {count} طلاب} other{سيصل إلى {count} طالبًا}}'**
  String adminAudienceCount(int count);

  /// No description provided for @adminAudienceNone.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد طلاب في هذه الفئة'**
  String get adminAudienceNone;

  /// No description provided for @adminAnnouncementTitleLabel.
  ///
  /// In ar, this message translates to:
  /// **'عنوان الإعلان'**
  String get adminAnnouncementTitleLabel;

  /// No description provided for @adminAnnouncementTitleHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: جديد في حلقة'**
  String get adminAnnouncementTitleHint;

  /// No description provided for @adminAnnouncementBodyLabel.
  ///
  /// In ar, this message translates to:
  /// **'نص الإعلان'**
  String get adminAnnouncementBodyLabel;

  /// No description provided for @adminAnnouncementBodyHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب ما تريد أن يعرفه الطلاب'**
  String get adminAnnouncementBodyHint;

  /// No description provided for @adminAnnouncementNote.
  ///
  /// In ar, this message translates to:
  /// **'يصل إشعارًا داخل التطبيق لكل طالب في الفئة حتى لو أغلق الإشعارات، ولا يصل للحسابات الموقوفة. لا يمكن سحبه بعد الإرسال.'**
  String get adminAnnouncementNote;

  /// No description provided for @adminAnnouncementSend.
  ///
  /// In ar, this message translates to:
  /// **'إرسال'**
  String get adminAnnouncementSend;

  /// No description provided for @adminAnnouncementConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الإعلان؟'**
  String get adminAnnouncementConfirmTitle;

  /// No description provided for @adminAnnouncementConfirmBody.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{سيصل الإعلان إلى طالب واحد، ولا يمكن سحبه بعد الإرسال.} =2{سيصل الإعلان إلى طالبَين، ولا يمكن سحبه بعد الإرسال.} few{سيصل الإعلان إلى {count} طلاب، ولا يمكن سحبه بعد الإرسال.} other{سيصل الإعلان إلى {count} طالبًا، ولا يمكن سحبه بعد الإرسال.}}'**
  String adminAnnouncementConfirmBody(int count);

  /// No description provided for @adminAnnouncementSent.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{تم الإرسال، ولم يكن في الفئة أحد} =1{تم إرسال الإعلان إلى طالب واحد} =2{تم إرسال الإعلان إلى طالبَين} few{تم إرسال الإعلان إلى {count} طلاب} other{تم إرسال الإعلان إلى {count} طالبًا}}'**
  String adminAnnouncementSent(int count);

  /// No description provided for @adminAnnouncementLogTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإعلانات السابقة'**
  String get adminAnnouncementLogTitle;

  /// No description provided for @adminAnnouncementLogEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لم تُرسل أي إعلانات بعد'**
  String get adminAnnouncementLogEmpty;

  /// No description provided for @adminAnnouncementLogFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل الإعلانات السابقة'**
  String get adminAnnouncementLogFailed;

  /// No description provided for @adminAnnouncementLogReached.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{لم يصل لأحد} =1{وصل إلى طالب واحد} =2{وصل إلى طالبَين} few{وصل إلى {count} طلاب} other{وصل إلى {count} طالبًا}} • {time}'**
  String adminAnnouncementLogReached(int count, String time);

  /// No description provided for @adminStudentBio.
  ///
  /// In ar, this message translates to:
  /// **'النبذة'**
  String get adminStudentBio;

  /// No description provided for @adminStudentNoBio.
  ///
  /// In ar, this message translates to:
  /// **'لم يكتب الطالب نبذة'**
  String get adminStudentNoBio;

  /// No description provided for @adminBioClear.
  ///
  /// In ar, this message translates to:
  /// **'مسح النبذة'**
  String get adminBioClear;

  /// No description provided for @adminBioClearTitle.
  ///
  /// In ar, this message translates to:
  /// **'مسح النبذة؟'**
  String get adminBioClearTitle;

  /// No description provided for @adminBioClearBody.
  ///
  /// In ar, this message translates to:
  /// **'ستُمسح نبذة الطالب من ملفه العام ويصله إشعار بذلك، ولا يمكن التراجع.'**
  String get adminBioClearBody;

  /// No description provided for @adminBioClearConfirm.
  ///
  /// In ar, this message translates to:
  /// **'مسح'**
  String get adminBioClearConfirm;

  /// No description provided for @adminBioClearDone.
  ///
  /// In ar, this message translates to:
  /// **'تم مسح النبذة'**
  String get adminBioClearDone;

  /// No description provided for @notificationBioRemovedTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف النبذة'**
  String get notificationBioRemovedTitle;

  /// No description provided for @notificationBioRemovedBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{حذف فريق الدعم نبذتكِ لأنها لا تناسب المنصة. يمكنكِ كتابة نبذة جديدة من تعديل الملف الشخصي.} other{حذف فريق الدعم نبذتك لأنها لا تناسب المنصة. يمكنك كتابة نبذة جديدة من تعديل الملف الشخصي.}}'**
  String notificationBioRemovedBody(String gender);

  /// No description provided for @notificationReportReviewedTitle.
  ///
  /// In ar, this message translates to:
  /// **'تمت مراجعة بلاغك'**
  String get notificationReportReviewedTitle;

  /// No description provided for @notificationReportReviewedBody.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{راجع فريق حلقة بلاغكِ. شكرًا لمساعدتكِ في إبقاء حلقة آمنة.} other{راجع فريق حلقة بلاغك. شكرًا لمساعدتك في إبقاء حلقة آمنة.}}'**
  String notificationReportReviewedBody(String gender);

  /// No description provided for @adminWaitingSkills.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{لا مهارات} =1{مهارة واحدة} =2{مهارتان} few{{count} مهارات} other{{count} مهارة}}'**
  String adminWaitingSkills(int count);

  /// No description provided for @adminSkillReviewTeach.
  ///
  /// In ar, this message translates to:
  /// **'مهارة تعليم'**
  String get adminSkillReviewTeach;

  /// No description provided for @adminSkillReviewLearn.
  ///
  /// In ar, this message translates to:
  /// **'مهارة تعلّم'**
  String get adminSkillReviewLearn;

  /// No description provided for @adminSkillReviewApprove.
  ///
  /// In ar, this message translates to:
  /// **'مقبولة'**
  String get adminSkillReviewApprove;

  /// No description provided for @adminSkillReviewApproved.
  ///
  /// In ar, this message translates to:
  /// **'تم قبول المهارة'**
  String get adminSkillReviewApproved;

  /// No description provided for @adminSkillReviewsEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مهارات للمراجعة'**
  String get adminSkillReviewsEmptyTitle;

  /// No description provided for @adminSkillReviewsEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'كل المهارات المكتوبة يدويًا تمت مراجعتها.'**
  String get adminSkillReviewsEmptyBody;

  /// No description provided for @adminSkillReviewsHint.
  ///
  /// In ar, this message translates to:
  /// **'مهارات كتبها الطلاب بـ«أخرى» وتظهر لزملائهم من الآن. اقبل المناسب واحذف ما لا يليق، ويصل للطالب إشعار بالحذف.'**
  String get adminSkillReviewsHint;

  /// No description provided for @adminReportReportedName.
  ///
  /// In ar, this message translates to:
  /// **'المُبلَّغ عنه: {name}'**
  String adminReportReportedName(String name);

  /// No description provided for @adminReportOpenOnStudent.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{بلاغ مفتوح على هذا الطالب} =2{بلاغان مفتوحان على هذا الطالب} few{{count} بلاغات مفتوحة على هذا الطالب} other{{count} بلاغًا مفتوحًا على هذا الطالب}}'**
  String adminReportOpenOnStudent(int count);

  /// No description provided for @adminSupportResolve.
  ///
  /// In ar, this message translates to:
  /// **'تم الحل'**
  String get adminSupportResolve;

  /// No description provided for @adminResolveTitle.
  ///
  /// In ar, this message translates to:
  /// **'حل الطلب'**
  String get adminResolveTitle;

  /// No description provided for @adminResolveReplyLabel.
  ///
  /// In ar, this message translates to:
  /// **'رد على صاحب الطلب (اختياري)'**
  String get adminResolveReplyLabel;

  /// No description provided for @adminResolveReplyHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب ما تم بخصوص الطلب، ويظهر له في «بلاغاتي»'**
  String get adminResolveReplyHint;

  /// No description provided for @supportReplyText.
  ///
  /// In ar, this message translates to:
  /// **'رد فريق الدعم: {reply}'**
  String supportReplyText(String reply);

  /// No description provided for @adminSkillDelete.
  ///
  /// In ar, this message translates to:
  /// **'حذف المهارة'**
  String get adminSkillDelete;

  /// No description provided for @adminSkillDeleteTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف المهارة؟'**
  String get adminSkillDeleteTitle;

  /// No description provided for @adminSkillDeleteBody.
  ///
  /// In ar, this message translates to:
  /// **'ستُحذف «{skill}» من مهارات الطالب ويصله إشعار بذلك، ولا يمكن التراجع.'**
  String adminSkillDeleteBody(String skill);

  /// No description provided for @adminSkillDeleteConfirm.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get adminSkillDeleteConfirm;

  /// No description provided for @adminSkillDeleteDone.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف المهارة'**
  String get adminSkillDeleteDone;

  /// No description provided for @adminSkillCustomHint.
  ///
  /// In ar, this message translates to:
  /// **'المهارات المكتوبة يدويًا عليها × لحذف ما لا يليق.'**
  String get adminSkillCustomHint;

  /// No description provided for @adminSupportViewStudent.
  ///
  /// In ar, this message translates to:
  /// **'عرض الطالب'**
  String get adminSupportViewStudent;

  /// No description provided for @adminSupportShowMore.
  ///
  /// In ar, this message translates to:
  /// **'عرض المزيد'**
  String get adminSupportShowMore;

  /// No description provided for @adminSupportShowLess.
  ///
  /// In ar, this message translates to:
  /// **'عرض أقل'**
  String get adminSupportShowLess;

  /// No description provided for @adminSupportResolvedAt.
  ///
  /// In ar, this message translates to:
  /// **'حُلّ {time}'**
  String adminSupportResolvedAt(String time);

  /// No description provided for @adminSupportResolvedDone.
  ///
  /// In ar, this message translates to:
  /// **'تم الحل وأُبلغ صاحب الطلب'**
  String get adminSupportResolvedDone;

  /// No description provided for @adminSupportEmptyOpenTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد طلبات قيد المراجعة'**
  String get adminSupportEmptyOpenTitle;

  /// No description provided for @adminSupportEmptyOpenBody.
  ///
  /// In ar, this message translates to:
  /// **'كل طلبات الدعم تمت معالجتها.'**
  String get adminSupportEmptyOpenBody;

  /// No description provided for @adminSupportEmptyResolvedTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد طلبات محلولة'**
  String get adminSupportEmptyResolvedTitle;

  /// No description provided for @adminSupportEmptyResolvedBody.
  ///
  /// In ar, this message translates to:
  /// **'الطلبات التي تحلها تظهر هنا.'**
  String get adminSupportEmptyResolvedBody;

  /// No description provided for @adminStudentsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{لا طلاب} =1{طالب واحد} =2{طالبان} few{{count} طلاب} other{{count} طالبًا}}'**
  String adminStudentsCount(int count);

  /// No description provided for @adminStudentsSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث باسم المستخدم أو الاسم'**
  String get adminStudentsSearchHint;

  /// No description provided for @adminFilterAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get adminFilterAll;

  /// No description provided for @adminFilterMale.
  ///
  /// In ar, this message translates to:
  /// **'طلاب'**
  String get adminFilterMale;

  /// No description provided for @adminFilterFemale.
  ///
  /// In ar, this message translates to:
  /// **'طالبات'**
  String get adminFilterFemale;

  /// No description provided for @adminFilterSuspended.
  ///
  /// In ar, this message translates to:
  /// **'موقوفون'**
  String get adminFilterSuspended;

  /// No description provided for @adminStudentExchanges.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{لا تبادلات} =1{تبادل واحد} =2{تبادلان} few{{count} تبادلات} other{{count} تبادل}}'**
  String adminStudentExchanges(int count);

  /// No description provided for @adminStudentReportsBadge.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{بلاغ} =2{بلاغان} few{{count} بلاغات} other{{count} بلاغ}}'**
  String adminStudentReportsBadge(int count);

  /// No description provided for @adminStudentsNoResults.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد طالب بهذا الاسم'**
  String get adminStudentsNoResults;

  /// No description provided for @adminStudentsEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد طلاب في هذه القائمة'**
  String get adminStudentsEmpty;

  /// No description provided for @adminStudentTitle.
  ///
  /// In ar, this message translates to:
  /// **'بيانات الطالب'**
  String get adminStudentTitle;

  /// No description provided for @adminStudentJoined.
  ///
  /// In ar, this message translates to:
  /// **'انضم في {date}'**
  String adminStudentJoined(String date);

  /// No description provided for @adminStudentActive.
  ///
  /// In ar, this message translates to:
  /// **'نشط'**
  String get adminStudentActive;

  /// No description provided for @adminStudentSessions.
  ///
  /// In ar, this message translates to:
  /// **'جلسات'**
  String get adminStudentSessions;

  /// No description provided for @adminStudentCompleted.
  ///
  /// In ar, this message translates to:
  /// **'تبادلات مكتملة'**
  String get adminStudentCompleted;

  /// No description provided for @adminStudentRating.
  ///
  /// In ar, this message translates to:
  /// **'التقييم'**
  String get adminStudentRating;

  /// No description provided for @adminStudentOpenReports.
  ///
  /// In ar, this message translates to:
  /// **'بلاغات مفتوحة'**
  String get adminStudentOpenReports;

  /// No description provided for @adminStudentNoShows.
  ///
  /// In ar, this message translates to:
  /// **'مرات الغياب'**
  String get adminStudentNoShows;

  /// No description provided for @adminStudentSkills.
  ///
  /// In ar, this message translates to:
  /// **'المهارات'**
  String get adminStudentSkills;

  /// No description provided for @adminStudentTeaches.
  ///
  /// In ar, this message translates to:
  /// **'يعلّم'**
  String get adminStudentTeaches;

  /// No description provided for @adminStudentLearns.
  ///
  /// In ar, this message translates to:
  /// **'يتعلم'**
  String get adminStudentLearns;

  /// No description provided for @adminStudentNoSkills.
  ///
  /// In ar, this message translates to:
  /// **'لم يضف مهارات بعد'**
  String get adminStudentNoSkills;

  /// No description provided for @adminStudentReports.
  ///
  /// In ar, this message translates to:
  /// **'البلاغات على هذا الطالب'**
  String get adminStudentReports;

  /// No description provided for @adminStudentNoReports.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد بلاغات على هذا الطالب'**
  String get adminStudentNoReports;

  /// No description provided for @adminReportStatusOpen.
  ///
  /// In ar, this message translates to:
  /// **'مفتوح'**
  String get adminReportStatusOpen;

  /// No description provided for @adminReportStatusClosed.
  ///
  /// In ar, this message translates to:
  /// **'مغلق'**
  String get adminReportStatusClosed;

  /// No description provided for @adminStudentActions.
  ///
  /// In ar, this message translates to:
  /// **'إجراءات المدير'**
  String get adminStudentActions;

  /// No description provided for @adminEditGrade.
  ///
  /// In ar, this message translates to:
  /// **'تعديل المرحلة والصف'**
  String get adminEditGrade;

  /// No description provided for @adminSuspendHint.
  ///
  /// In ar, this message translates to:
  /// **'سيُلغى كل طلب منتظر وكل جلسة قادمة لهذا الطالب'**
  String get adminSuspendHint;

  /// No description provided for @adminSave.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get adminSave;

  /// No description provided for @adminGradeDone.
  ///
  /// In ar, this message translates to:
  /// **'تم تعديل المرحلة والصف'**
  String get adminGradeDone;

  /// No description provided for @adminSubjectsTitle.
  ///
  /// In ar, this message translates to:
  /// **'المواد الدراسية'**
  String get adminSubjectsTitle;

  /// No description provided for @adminSubjectAdd.
  ///
  /// In ar, this message translates to:
  /// **'إضافة مادة'**
  String get adminSubjectAdd;

  /// No description provided for @adminSubjectEdit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل المادة'**
  String get adminSubjectEdit;

  /// No description provided for @adminSubjectTitleAr.
  ///
  /// In ar, this message translates to:
  /// **'اسم المادة بالعربي'**
  String get adminSubjectTitleAr;

  /// No description provided for @adminSubjectTitleArHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: الفيزياء'**
  String get adminSubjectTitleArHint;

  /// No description provided for @adminSubjectTitleEn.
  ///
  /// In ar, this message translates to:
  /// **'اسم المادة بالإنجليزي (اختياري)'**
  String get adminSubjectTitleEn;

  /// No description provided for @adminSubjectTitleEnHint.
  ///
  /// In ar, this message translates to:
  /// **'e.g. Physics'**
  String get adminSubjectTitleEnHint;

  /// No description provided for @adminSubjectGroup.
  ///
  /// In ar, this message translates to:
  /// **'التصنيف'**
  String get adminSubjectGroup;

  /// No description provided for @adminSubjectSubmitAdd.
  ///
  /// In ar, this message translates to:
  /// **'إضافة'**
  String get adminSubjectSubmitAdd;

  /// No description provided for @adminSubjectSubmitSave.
  ///
  /// In ar, this message translates to:
  /// **'حفظ التغييرات'**
  String get adminSubjectSubmitSave;

  /// No description provided for @adminSubjectSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ المادة'**
  String get adminSubjectSaved;

  /// No description provided for @adminSubjectsEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مواد بعد'**
  String get adminSubjectsEmpty;

  /// No description provided for @adminSubjectDelete.
  ///
  /// In ar, this message translates to:
  /// **'حذف المادة'**
  String get adminSubjectDelete;

  /// No description provided for @adminSubjectDeleteTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف المادة نهائيًا؟'**
  String get adminSubjectDeleteTitle;

  /// No description provided for @adminSubjectDeleteBody.
  ///
  /// In ar, this message translates to:
  /// **'ستختفي «{subject}» من قائمة المواد. المادة التي أضافها طلاب في مهاراتهم لا تُحذف، ويمكنك إيقافها بدلًا من ذلك.'**
  String adminSubjectDeleteBody(String subject);

  /// No description provided for @adminSubjectDeleteConfirm.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get adminSubjectDeleteConfirm;

  /// No description provided for @adminSubjectDeleteDone.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف المادة'**
  String get adminSubjectDeleteDone;

  /// No description provided for @adminSubjectInUse.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن حذف المادة لأن طلابًا أضافوها في مهاراتهم. أوقفها بدلًا من ذلك'**
  String get adminSubjectInUse;

  /// No description provided for @adminSubjectsNoResults.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مادة بهذا الاسم'**
  String get adminSubjectsNoResults;

  /// No description provided for @adminSubjectsSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث باسم المادة بالعربي أو الإنجليزي'**
  String get adminSubjectsSearchHint;

  /// No description provided for @adminSubjectsSummary.
  ///
  /// In ar, this message translates to:
  /// **'مفعّلة: {active} • موقوفة: {inactive}'**
  String adminSubjectsSummary(int active, int inactive);

  /// No description provided for @adminSubjectFilterAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل ({count})'**
  String adminSubjectFilterAll(int count);

  /// No description provided for @adminSubjectFilterActive.
  ///
  /// In ar, this message translates to:
  /// **'مفعّلة ({count})'**
  String adminSubjectFilterActive(int count);

  /// No description provided for @adminSubjectFilterInactive.
  ///
  /// In ar, this message translates to:
  /// **'موقوفة ({count})'**
  String adminSubjectFilterInactive(int count);

  /// No description provided for @adminRetentionTitle.
  ///
  /// In ar, this message translates to:
  /// **'مدد الاحتفاظ بالبيانات'**
  String get adminRetentionTitle;

  /// No description provided for @adminRetentionChat.
  ///
  /// In ar, this message translates to:
  /// **'رسائل الشات'**
  String get adminRetentionChat;

  /// No description provided for @adminRetentionAttachments.
  ///
  /// In ar, this message translates to:
  /// **'المرفقات'**
  String get adminRetentionAttachments;

  /// No description provided for @adminRetentionReports.
  ///
  /// In ar, this message translates to:
  /// **'البلاغات المغلقة'**
  String get adminRetentionReports;

  /// No description provided for @adminRetentionDays.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{يوم واحد} =2{يومان} few{{count} أيام} other{{count} يومًا}}'**
  String adminRetentionDays(int count);

  /// No description provided for @adminRetentionField.
  ///
  /// In ar, this message translates to:
  /// **'المدة بالأيام'**
  String get adminRetentionField;

  /// No description provided for @adminRetentionSuffix.
  ///
  /// In ar, this message translates to:
  /// **'يومًا'**
  String get adminRetentionSuffix;

  /// No description provided for @adminRetentionHint.
  ///
  /// In ar, this message translates to:
  /// **'تُحذف البيانات الأقدم من هذه المدة تلقائيًا كل يوم.'**
  String get adminRetentionHint;

  /// No description provided for @adminRetentionInvalid.
  ///
  /// In ar, this message translates to:
  /// **'أدخل عددًا من {min} إلى {max}'**
  String adminRetentionInvalid(int min, int max);

  /// No description provided for @adminRetentionSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ المدة'**
  String get adminRetentionSaved;

  /// No description provided for @adminAccountTitle.
  ///
  /// In ar, this message translates to:
  /// **'الحساب'**
  String get adminAccountTitle;

  /// خطأ حقل فيه وسيلة تواصل (النبذة، الاسم، المهارة، الطلب)
  ///
  /// In ar, this message translates to:
  /// **'لا يُسمح بكتابة أرقام الجوال أو الروابط أو البريد هنا، حفاظًا على أمانك.'**
  String get contactInfoFieldError;

  /// No description provided for @skillFormSubjectExists.
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{«{title}» موجودة في قائمة المواد، اختاريها منها حتى تظهري لمن يبحث عنها.} other{«{title}» موجودة في قائمة المواد، اخترها منها حتى تظهر لمن يبحث عنها.}}'**
  String skillFormSubjectExists(String gender, String title);

  /// زر يختار المادة الموجودة بدل كتابتها بـ«أخرى»
  ///
  /// In ar, this message translates to:
  /// **'اختيارها من القائمة'**
  String get skillFormUseSubject;

  /// No description provided for @adminAlertsTitle.
  ///
  /// In ar, this message translates to:
  /// **'التنبيهات'**
  String get adminAlertsTitle;

  /// No description provided for @adminAlertsNote.
  ///
  /// In ar, this message translates to:
  /// **'حالات تحتاج نظرك ولا تظهر في قوائم المراجعة. لا عقوبة تلقائية: افتح بيانات الطالب وقرر.'**
  String get adminAlertsNote;

  /// No description provided for @adminAlertsEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد تنبيهات'**
  String get adminAlertsEmptyTitle;

  /// No description provided for @adminAlertsEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'يصلك هنا ما يتكرر من طالب، مثل كثرة البلاغات عليه أو غيابه عن الجلسات.'**
  String get adminAlertsEmptyBody;

  /// No description provided for @adminAlertManyReportsTitle.
  ///
  /// In ar, this message translates to:
  /// **'بلاغات متعددة على طالب'**
  String get adminAlertManyReportsTitle;

  /// No description provided for @adminAlertManyReportsBody.
  ///
  /// In ar, this message translates to:
  /// **'بلاغات مفتوحة على {student} من طلاب مختلفين: {count}.'**
  String adminAlertManyReportsBody(String student, int count);

  /// No description provided for @adminAlertSoonSessionTitle.
  ///
  /// In ar, this message translates to:
  /// **'بلاغ قبل جلسة قريبة'**
  String get adminAlertSoonSessionTitle;

  /// No description provided for @adminAlertSoonSessionBody.
  ///
  /// In ar, this message translates to:
  /// **'بلاغ جديد على {student}، وبين الطرفين جلسة خلال {hours} ساعة تقريبًا.'**
  String adminAlertSoonSessionBody(String student, int hours);

  /// No description provided for @adminAlertRepeatOffenderTitle.
  ///
  /// In ar, this message translates to:
  /// **'بلاغ على حساب أُوقف سابقًا'**
  String get adminAlertRepeatOffenderTitle;

  /// No description provided for @adminAlertRepeatOffenderBody.
  ///
  /// In ar, this message translates to:
  /// **'بلاغ جديد على {student} بعد إعادة الحساب. مرات الإيقاف السابقة: {count}.'**
  String adminAlertRepeatOffenderBody(String student, int count);

  /// No description provided for @adminAlertNoShowsTitle.
  ///
  /// In ar, this message translates to:
  /// **'غياب متكرر'**
  String get adminAlertNoShowsTitle;

  /// No description provided for @adminAlertNoShowsBody.
  ///
  /// In ar, this message translates to:
  /// **'مرات «زميلي لم يحضر» على {student}: {count}.'**
  String adminAlertNoShowsBody(String student, int count);

  /// No description provided for @adminAlertBlocksTitle.
  ///
  /// In ar, this message translates to:
  /// **'حظر من عدة طلاب'**
  String get adminAlertBlocksTitle;

  /// No description provided for @adminAlertBlocksBody.
  ///
  /// In ar, this message translates to:
  /// **'عدد من حظروا {student}: {count}.'**
  String adminAlertBlocksBody(String student, int count);

  /// No description provided for @adminAlertRejectionsTitle.
  ///
  /// In ar, this message translates to:
  /// **'طلبات مرفوضة متكررة'**
  String get adminAlertRejectionsTitle;

  /// No description provided for @adminAlertRejectionsBody.
  ///
  /// In ar, this message translates to:
  /// **'طلبات {student} المرفوضة خلال أسبوع: {count}. قد يكون إزعاجًا بالطلبات.'**
  String adminAlertRejectionsBody(String student, int count);

  /// No description provided for @adminAlertContactTitle.
  ///
  /// In ar, this message translates to:
  /// **'محاولات مشاركة وسيلة تواصل'**
  String get adminAlertContactTitle;

  /// No description provided for @adminAlertContactBody.
  ///
  /// In ar, this message translates to:
  /// **'محاولات {student} لإرسال رقم أو رابط أو بريد في الشات خلال يوم: {count}. منعها الفلتر.'**
  String adminAlertContactBody(String student, int count);

  /// No description provided for @adminAlertLowRatingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'تقييمات منخفضة متكررة'**
  String get adminAlertLowRatingsTitle;

  /// No description provided for @adminAlertLowRatingsBody.
  ///
  /// In ar, this message translates to:
  /// **'تقييمات {student} بنجمة أو نجمتين: {count}.'**
  String adminAlertLowRatingsBody(String student, int count);

  /// No description provided for @adminAlertScreenshotsTitle.
  ///
  /// In ar, this message translates to:
  /// **'لقطات شاشة متكررة'**
  String get adminAlertScreenshotsTitle;

  /// No description provided for @adminAlertScreenshotsBody.
  ///
  /// In ar, this message translates to:
  /// **'جلسات أخذ فيها {student} لقطات شاشة: {count}.'**
  String adminAlertScreenshotsBody(String student, int count);

  /// No description provided for @adminAlertLateCancelsTitle.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء متأخر متكرر'**
  String get adminAlertLateCancelsTitle;

  /// No description provided for @adminAlertLateCancelsBody.
  ///
  /// In ar, this message translates to:
  /// **'إلغاءات {student} قبل الموعد بوقت قصير خلال 30 يومًا: {count}.'**
  String adminAlertLateCancelsBody(String student, int count);

  /// No description provided for @adminAlertStaleReportTitle.
  ///
  /// In ar, this message translates to:
  /// **'بلاغ بلا مراجعة'**
  String get adminAlertStaleReportTitle;

  /// No description provided for @adminAlertStaleReportBody.
  ///
  /// In ar, this message translates to:
  /// **'بلاغ مفتوح منذ {hours} ساعة ولم يُغلق بعد.'**
  String adminAlertStaleReportBody(int hours);

  /// No description provided for @adminAlertStaleSupportTitle.
  ///
  /// In ar, this message translates to:
  /// **'طلب دعم بلا رد'**
  String get adminAlertStaleSupportTitle;

  /// No description provided for @adminAlertStaleSupportBody.
  ///
  /// In ar, this message translates to:
  /// **'طلب دعم قيد المراجعة منذ {hours} ساعة.'**
  String adminAlertStaleSupportBody(int hours);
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

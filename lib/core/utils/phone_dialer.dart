import 'package:url_launcher/url_launcher.dart';

/// يفتح تطبيق الاتصال بالرقم. يرجع false إن تعذّر فتحه (جهاز بلا اتصال،
/// أو في الاختبارات)، فتعرض الواجهة الرقم ليتصل به الطالب بنفسه.
Future<bool> dialPhoneNumber(String number) async {
  try {
    return await launchUrl(Uri(scheme: 'tel', path: number));
  } catch (_) {
    return false;
  }
}

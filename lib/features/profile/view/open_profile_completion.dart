import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';

/// فتح إكمال الملف والأوقات المتاحة من حسابي. الصفحة تحمّل الحساب بنفسها
/// (للخطوات والجنس) فلا يُمرَّر معها شيء.
extension OpenProfileCompletion on BuildContext {
  void openProfileCompletion() => push(AppRoutes.profileCompletion);
}

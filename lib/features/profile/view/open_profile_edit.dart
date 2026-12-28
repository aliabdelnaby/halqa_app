import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../auth/model/registration_model.dart';
import '../viewmodel/account_cubit.dart';

/// فتح تعديل الملف من حسابي أو الإعدادات، مع جنس الطالب لصياغة النصوص لأن
/// الصفحة فوق التبويبات فلا ترى حسابها.
extension OpenProfileEdit on BuildContext {
  void openProfileEdit() => push(
    AppRoutes.profileEdit,
    extra: read<AccountCubit>().state.account?.gender ?? StudentGender.male,
  );
}

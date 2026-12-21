import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../auth/model/registration_model.dart';
import '../../profile/viewmodel/account_cubit.dart';

/// فتح المساعدة والأمان من حسابي أو الإعدادات، مع جنس الطالب لصياغة النصوص.
extension OpenHelp on BuildContext {
  void openHelp() => push(
    AppRoutes.help,
    extra: read<AccountCubit>().state.account?.gender ?? StudentGender.male,
  );
}

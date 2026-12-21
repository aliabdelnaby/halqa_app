import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../auth/model/registration_model.dart';
import '../../profile/viewmodel/account_cubit.dart';

/// فتح الإشعارات من جرس أي تبويب، مع جنس الطالب لصياغة النصوص.
extension OpenNotifications on BuildContext {
  void openNotifications() => push(
    AppRoutes.notifications,
    extra: read<AccountCubit>().state.account?.gender ?? StudentGender.male,
  );
}

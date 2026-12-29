import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_flow_scaffold.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../data/auth_repository.dart';
import '../viewmodel/auth_request_status.dart';
import '../viewmodel/change_password_cubit.dart';
import '../viewmodel/change_password_state.dart';
import '../widgets/change_password_form.dart';

/// تغيير كلمة المرور من تعديل الملف الشخصي، بشكل صفحة الاستعادة نفسه
/// (لا تصميم مستقل لها). بعد النجاح رسالة خضراء ورجوع لتعديل الملف.
class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  void _onStatus(BuildContext context, ChangePasswordState state) {
    final l10n = context.l10n;
    switch (state.status) {
      case AuthRequestStatus.success:
        showAppSnackBar(context, l10n.changePasswordSuccess, success: true);
        context.pop();
      case AuthRequestStatus.invalid:
        showAppSnackBar(context, l10n.changePasswordWrongCurrent);
      case AuthRequestStatus.failure:
        showAppSnackBar(context, l10n.genericError);
      case AuthRequestStatus.idle || AuthRequestStatus.submitting:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChangePasswordCubit(context.read<AuthRepository>()),
      child: BlocListener<ChangePasswordCubit, ChangePasswordState>(
        listenWhen: (a, b) => a.status != b.status,
        listener: _onStatus,
        child: AppFlowScaffold(
          title: context.l10n.profileEditChangePassword,
          onBack: context.pop,
          child: const ChangePasswordForm(),
        ),
      ),
    );
  }
}

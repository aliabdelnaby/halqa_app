import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_flow_scaffold.dart';
import '../../../shared/widgets/app_gradient_info_card.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../data/auth_repository.dart';
import '../viewmodel/auth_request_status.dart';
import '../viewmodel/recover_account_cubit.dart';
import '../viewmodel/recover_account_state.dart';
import '../widgets/recover_account_form.dart';

/// استعادة الحساب: اختيار الوسيلة الموثقة (جوال أو بريد) وإرسال رمز التحقق.
class RecoverAccountScreen extends StatelessWidget {
  const RecoverAccountScreen({super.key});

  void _onStatus(BuildContext context, RecoverAccountState state) {
    switch (state.status) {
      case AuthRequestStatus.success:
        context.push(AppRoutes.recoveryCode, extra: state.target);
      case AuthRequestStatus.failure || AuthRequestStatus.invalid:
        showAppSnackBar(context, context.l10n.genericError);
      case AuthRequestStatus.idle || AuthRequestStatus.submitting:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocProvider(
      create: (context) => RecoverAccountCubit(context.read<AuthRepository>()),
      child: BlocListener<RecoverAccountCubit, RecoverAccountState>(
        listenWhen: (a, b) => a.status != b.status,
        listener: _onStatus,
        child: AppFlowScaffold(
          title: l10n.recoverAccountTitle,
          footerNote: l10n.recoverAccountFooter,
          onBack: () =>
              context.canPop() ? context.pop() : context.go(AppRoutes.login),
          child: Column(
            spacing: AppSpacing.lg,
            children: [
              AppGradientInfoCard(
                icon: Icons.lock_reset,
                title: l10n.recoverAccountCardTitle,
                body: l10n.recoverAccountCardBody,
              ),
              const RecoverAccountForm(),
            ],
          ),
        ),
      ),
    );
  }
}

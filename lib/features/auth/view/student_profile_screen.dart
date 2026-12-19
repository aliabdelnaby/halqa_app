import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_flow_scaffold.dart';
import '../../../shared/widgets/app_note_card.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../data/auth_repository.dart';
import '../viewmodel/auth_request_status.dart';
import '../viewmodel/student_profile_cubit.dart';
import '../viewmodel/student_profile_state.dart';
import '../widgets/student_profile_form.dart';

/// إكمال الملف التعليمي: الاسم وتاريخ الميلاد والمرحلة والصف والمدرسة.
class StudentProfileScreen extends StatelessWidget {
  const StudentProfileScreen({super.key});

  void _onStatus(BuildContext context, StudentProfileState state) {
    switch (state.status) {
      case AuthRequestStatus.success:
        context.push(AppRoutes.registerConsents);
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
      create: (context) => StudentProfileCubit(context.read<AuthRepository>()),
      child: BlocListener<StudentProfileCubit, StudentProfileState>(
        listenWhen: (a, b) => a.status != b.status,
        listener: _onStatus,
        child: AppFlowScaffold(
          title: l10n.profileScreenTitle,
          onBack: () => context.canPop()
              ? context.pop()
              : context.go(AppRoutes.registerVerified),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.lg,
            children: [
              AppNoteCard(
                icon: Icons.shield,
                text: l10n.profileNoteBody,
                emphasis: l10n.profileNoteEmphasis,
              ),
              const StudentProfileForm(),
            ],
          ),
        ),
      ),
    );
  }
}

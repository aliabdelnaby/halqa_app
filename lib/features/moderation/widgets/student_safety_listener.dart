import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../auth/model/registration_model.dart';
import '../viewmodel/student_safety_cubit.dart';
import '../viewmodel/student_safety_state.dart';

/// يعرض رسالة البلاغ أو الحظر أو الفشل، ويستدعي [onBlocked] بعد الحظر
/// (لتخرج الصفحة لأن الطالب لم يعد متاحاً).
class StudentSafetyListener extends StatelessWidget {
  const StudentSafetyListener({
    super.key,
    required this.gender,
    required this.username,
    required this.onBlocked,
    required this.child,
  });

  final StudentGender gender;
  final String? username;
  final VoidCallback onBlocked;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<StudentSafetyCubit, StudentSafetyState>(
      listenWhen: (a, b) => b.outcome != null && a.outcome != b.outcome,
      listener: (context, state) {
        final l10n = context.l10n;
        switch (state.outcome) {
          case SafetyOutcome.reported:
            showAppSnackBar(context, l10n.reportSent);
          case SafetyOutcome.blocked:
            showAppSnackBar(context, l10n.blockDone(username ?? ''));
            onBlocked();
          case SafetyOutcome.failed:
            showAppSnackBar(context, l10n.moderationFailed(gender.name));
          case null:
        }
      },
      child: child,
    );
  }
}

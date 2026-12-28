import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/app_refresh_view.dart';
import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_gradient_logo_mark.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../../moderation/data/moderation_repository.dart';
import '../../moderation/model/blocked_student_model.dart';
import '../../moderation/viewmodel/student_safety_cubit.dart';
import '../../moderation/widgets/student_actions_menu.dart';
import '../../moderation/widgets/student_safety_listener.dart';
import '../../auth/model/registration_model.dart';
import '../../profile/viewmodel/account_cubit.dart';
import '../data/matching_repository.dart';
import '../viewmodel/public_profile_cubit.dart';
import '../viewmodel/public_profile_state.dart';
import '../../../core/theme/app_spacing.dart';
import '../widgets/public_profile_content.dart';

/// الملف الشخصي العام لطالب، يُفتح من تفاصيل التطابق. فيه أيضاً البلاغ والحظر.
class StudentPublicProfileScreen extends StatelessWidget {
  const StudentPublicProfileScreen({super.key, required this.studentId});

  final String studentId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              PublicProfileCubit(context.read<MatchingRepository>(), studentId)
                ..load(),
        ),
        BlocProvider(
          create: (context) =>
              StudentSafetyCubit(context.read<ModerationRepository>()),
        ),
      ],
      child: const _StudentProfileView(),
    );
  }
}

class _StudentProfileView extends StatelessWidget {
  const _StudentProfileView();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<PublicProfileCubit>().state;
    // الحساب محمّل فوق التبويبات؛ قبل وصوله نصوغ بالمذكر.
    final gender =
        context.select((AccountCubit c) => c.state.account?.gender) ??
        StudentGender.male;
    final profile = state.profile;
    return StudentSafetyListener(
      gender: gender,
      username: profile?.username,
      // المحظور لم يعد متاحاً، فنعود لقائمة التطابقات.
      onBlocked: () => context.go(AppRoutes.matches),
      child: _scaffold(context, state, gender),
    );
  }

  Widget _scaffold(
    BuildContext context,
    PublicProfileState state,
    StudentGender gender,
  ) {
    final l10n = context.l10n;
    final profile = state.profile;
    return Scaffold(
      body: Column(
        children: [
          AppTopBar(
            title: l10n.studentProfileTitle,
            centerTitle: false,
            onBack: () => context.canPop()
                ? context.pop()
                : context.go(AppRoutes.matches),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.sm,
              children: [
                if (profile != null)
                  StudentActionsMenu(
                    gender: gender,
                    student: BlockedStudentModel(
                      id: profile.id,
                      username: profile.username,
                      displayName: profile.displayName,
                    ),
                  ),
                const AppGradientLogoMark(),
              ],
            ),
          ),

          Expanded(
            child: AppRefreshView(
              onRefresh: () =>
                  context.read<PublicProfileCubit>().load(quiet: true),
              child: switch (state.profile) {
                _ when state.status == LoadStatus.failure => AppErrorView(
                  onRetry: context.read<PublicProfileCubit>().load,
                ),
                final profile? when state.status == LoadStatus.success =>
                  PublicProfileContent(
                    profile: profile,
                    viewerGender: gender,
                    onRequestExchange: () =>
                        context.push(AppRoutes.exchangeRequest(profile.id)),
                  ),
                _ => const AppLoadingView(),
              },
            ),
          ),
        ],
      ),
    );
  }
}

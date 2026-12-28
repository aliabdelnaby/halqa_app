import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/app_refresh_view.dart';
import '../../../app/app_routes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../../auth/model/registration_model.dart';
import '../../moderation/data/moderation_repository.dart';
import '../../moderation/model/blocked_student_model.dart';
import '../../moderation/viewmodel/student_safety_cubit.dart';
import '../../moderation/widgets/student_actions_menu.dart';
import '../../moderation/widgets/student_safety_listener.dart';
import '../../profile/viewmodel/account_cubit.dart';
import '../data/matching_repository.dart';
import '../viewmodel/match_details_cubit.dart';
import '../widgets/match_details_content.dart';

/// «تفاصيل التطابق الذكي»: لماذا يناسبك هذا الزميل، ومنها الطلب والملف العام،
/// والبلاغ والحظر من قائمة ⋮.
class MatchDetailsScreen extends StatelessWidget {
  const MatchDetailsScreen({super.key, required this.studentId});

  final String studentId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              MatchDetailsCubit(context.read<MatchingRepository>(), studentId)
                ..load(),
        ),
        BlocProvider(
          create: (context) =>
              StudentSafetyCubit(context.read<ModerationRepository>()),
        ),
      ],
      child: const _MatchDetailsView(),
    );
  }
}

class _MatchDetailsView extends StatelessWidget {
  const _MatchDetailsView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<MatchDetailsCubit>();
    final state = context.watch<MatchDetailsCubit>().state;
    final account = context.select((AccountCubit c) => c.state.account);
    final gender = account?.gender ?? StudentGender.male;
    final match = state.details?.match;
    final id = cubit.studentId;
    return StudentSafetyListener(
      gender: gender,
      username: match?.username,
      // المحظور لم يعد متاحاً، فنعود لقائمة التطابقات.
      onBlocked: () => context.go(AppRoutes.matches),
      child: Scaffold(
        body: Column(
          children: [
            AppTopBar(
              title: l10n.matchDetailsTitle,
              centerTitle: false,
              onBack: () => context.canPop()
                  ? context.pop()
                  : context.go(AppRoutes.matches),
              trailing: match == null
                  ? null
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: AppSpacing.sm,
                      children: [
                        AppStatusChip(
                          label: l10n.matchScore(match.score),
                          tone: AppChipTone.teal,
                        ),
                        StudentActionsMenu(
                          gender: gender,
                          student: BlockedStudentModel(
                            id: match.id,
                            username: match.username,
                            displayName: match.displayName,
                          ),
                        ),
                      ],
                    ),
            ),

            Expanded(
              child: AppRefreshView(
                onRefresh: () =>
                    context.read<MatchDetailsCubit>().load(quiet: true),
                child: MatchDetailsContent(
                  state: state,
                  gender: gender,
                  youName: account?.displayName ?? '',
                  onRetry: cubit.load,
                  onRequest: () => context.push(AppRoutes.exchangeRequest(id)),
                  onViewProfile: () =>
                      context.push(AppRoutes.studentProfile(id)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

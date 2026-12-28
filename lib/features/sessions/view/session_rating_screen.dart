import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../../auth/model/registration_model.dart';
import '../data/session_room_repository.dart';
import '../viewmodel/session_rating_cubit.dart';
import '../viewmodel/session_rating_state.dart';
import '../widgets/rating_sent_card.dart';
import '../widgets/session_rating_content.dart';

/// تقييم الجلسة فوق شريط التنقل: إلزامي بلا «تخطي»، وبعد الإرسال بطاقة
/// النقاط والعودة إلى جلساتي.
class SessionRatingScreen extends StatelessWidget {
  const SessionRatingScreen({
    super.key,
    required this.sessionId,
    required this.gender,
  });

  final String sessionId;
  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          SessionRatingCubit(sessionId, context.read<SessionRoomRepository>())
            ..load(),
      child: _SessionRatingView(gender: gender),
    );
  }
}

class _SessionRatingView extends StatelessWidget {
  const _SessionRatingView({required this.gender});

  final StudentGender gender;

  /// go لا pop: الشات تحت الصفحة، والعودة إلى جلساتي مباشرة.
  void _toSessions(BuildContext context) =>
      context.go(AppRoutes.accountSessions);

  void _back(BuildContext context) =>
      context.canPop() ? context.pop() : _toSessions(context);

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SessionRatingCubit>();
    final state = context.watch<SessionRatingCubit>().state;
    return BlocListener<SessionRatingCubit, SessionRatingState>(
      listenWhen: (a, b) =>
          a.submit != b.submit && b.submit == RatingSubmit.failure,
      listener: (context, _) =>
          showAppSnackBar(context, context.l10n.ratingFailed),
      child: Scaffold(
        body: Column(
          children: [
            AppTopBar(
              title: context.l10n.ratingTitle,
              onBack: () => _back(context),
            ),
            Expanded(
              child: switch ((state.status, state.session)) {
                (LoadStatus.failure, _) => AppErrorView(onRetry: cubit.load),
                _ when state.submit == RatingSubmit.sent => AppScrollPage(
                  children: [
                    RatingSentCard(
                      gender: gender,
                      onBack: () => _toSessions(context),
                    ),
                  ],
                ),
                (LoadStatus.success, final session?) => SessionRatingContent(
                  state: state,
                  session: session,
                  gender: gender,
                ),
                _ => const AppLoadingView(),
              },
            ),
          ],
        ),
      ),
    );
  }
}

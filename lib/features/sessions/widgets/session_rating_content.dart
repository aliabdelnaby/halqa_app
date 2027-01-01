import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_constrained_content.dart';
import '../../../shared/widgets/app_note_card.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../auth/model/registration_model.dart';
import '../model/session_model.dart';
import '../viewmodel/session_rating_cubit.dart';
import '../viewmodel/session_rating_state.dart';
import 'rating_peer_card.dart';
import 'rating_tags_card.dart';

/// التقييم قبل الإرسال: بطاقة النجوم، والملاحظات بعد اختيار نجمة، وتنبيه
/// الخصوصية، وزر ثابت في الأسفل معطّل حتى تُختار نجمة.
class SessionRatingContent extends StatelessWidget {
  const SessionRatingContent({
    super.key,
    required this.state,
    required this.session,
    required this.gender,
  });

  final SessionRatingState state;
  final SessionModel session;
  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SessionRatingCubit>();
    final colors = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    return Column(
      children: [
        Expanded(
          child: AppScrollPage(
            children: [
              RatingPeerCard(
                session: session,
                gender: gender,
                stars: state.stars,
                onStars: cubit.setStars,
              ),
              if (state.stars > 0)
                RatingTagsCard(
                  stars: state.stars,
                  selected: state.tags,
                  gender: gender,
                  onToggle: cubit.toggleTag,
                  onNote: cubit.updateNote,
                  noteHasContact: state.noteHasContact,
                ),
              AppNoteCard(
                icon: Icons.lock_outline,
                text: l10n.ratingPrivacyNote(gender.name),
              ),
            ],
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surfaceContainerLowest,
            border: Border(top: BorderSide(color: colors.surfaceContainerHigh)),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.pageMargin,
                vertical: AppSpacing.md,
              ),
              child: AppConstrainedContent(
                child: AppPrimaryButton(
                  label: l10n.ratingSubmit,
                  isLoading: state.submit == RatingSubmit.sending,
                  onPressed: state.canSubmit ? cubit.submit : null,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

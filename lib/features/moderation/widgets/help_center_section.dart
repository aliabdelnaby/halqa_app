import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../auth/model/registration_model.dart';
import '../../matching/widgets/matches_message_card.dart';
import '../viewmodel/help_cubit.dart';
import '../viewmodel/help_state.dart';
import 'help_center_skeleton.dart';
import 'help_faq_card.dart';
import 'help_search_field.dart';

/// تبويب «مركز المساعدة»: البحث وبطاقة الأسئلة، أو هياكل أثناء التحميل،
/// أو «تعذّر التحميل» فوق الهياكل.
class HelpCenterSection extends StatelessWidget {
  const HelpCenterSection({
    super.key,
    required this.state,
    required this.gender,
  });

  final HelpState state;
  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<HelpCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: switch (state.status) {
        LoadStatus.success => [
          HelpSearchField(initialQuery: state.query, onChanged: cubit.search),
          HelpFaqCard(faqs: state.faqs, query: state.query, gender: gender),
        ],
        LoadStatus.failure => [
          MatchesMessageCard(
            icon: Icons.cloud_off,
            tone: MatchesMessageTone.error,
            title: l10n.helpLoadFailed,
            body: l10n.matchDetailsLoadFailedBody(gender.name),
            actionLabel: l10n.retry,
            actionIcon: Icons.refresh,
            onAction: cubit.load,
          ),
          const HelpCenterSkeleton(),
        ],
        LoadStatus.loading => const [HelpCenterSkeleton()],
      },
    );
  }
}

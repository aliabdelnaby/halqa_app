import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_no_results.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../auth/model/registration_model.dart';
import '../viewmodel/matches_state.dart';
import 'match_card.dart';
import 'match_skeleton_card.dart';
import 'match_type_chips.dart';
import 'matches_hero_card.dart';
import 'matches_message_card.dart';

/// جسم التطابقات حسب الحالة: هياكل أثناء التحميل، ورسالة خطأ فوق هياكل،
/// ودعوة لإضافة المهارات، و«لا توجد تطابقات»، أو الشرائح والبطاقات.
class MatchesContent extends StatelessWidget {
  const MatchesContent({
    super.key,
    required this.state,
    required this.gender,
    required this.onRetry,
    required this.onHowItWorks,
    required this.onGoToSkills,
    required this.onSelectType,
    required this.onFilter,
    required this.onResetFilter,
    required this.onSelect,
    required this.onViewDetails,
  });

  final MatchesState state;
  final StudentGender gender;
  final VoidCallback onRetry;
  final VoidCallback onHowItWorks;
  final VoidCallback onGoToSkills;
  final ValueChanged<MatchTypeFilter> onSelectType;
  final VoidCallback onFilter;
  final VoidCallback onResetFilter;
  final ValueChanged<String> onSelect;
  final ValueChanged<String> onViewDetails;

  static const _skeletons = 2;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final g = gender.name;
    final hero = MatchesHeroCard(gender: gender);
    final skeletons = [
      for (var i = 0; i < _skeletons; i++) const MatchSkeletonCard(),
    ];
    final children = switch (state) {
      MatchesState(status: LoadStatus.loading) => [hero, ...skeletons],
      MatchesState(status: LoadStatus.failure) => [
        MatchesMessageCard(
          icon: Icons.cloud_off,
          tone: MatchesMessageTone.error,
          title: l10n.matchesLoadFailed,
          actionLabel: l10n.retry,
          actionIcon: Icons.refresh,
          onAction: onRetry,
        ),
        ...skeletons,
      ],
      MatchesState(hasSkills: false) => [
        hero,
        _spaced(
          MatchesMessageCard(
            icon: Icons.psychology,
            tone: MatchesMessageTone.teal,
            title: l10n.matchesNoSkillsTitle(g),
            actionLabel: l10n.matchesNoSkillsAction(g),
            onAction: onGoToSkills,
          ),
        ),
      ],
      MatchesState(matches: []) => [
        hero,
        _spaced(
          MatchesMessageCard(
            icon: Icons.person_search,
            title: l10n.matchesEmptyTitle,
            body: l10n.matchesEmptyBody(g),
          ),
        ),
      ],
      _ => _list(context),
    };
    return AppScrollPage(children: children);
  }

  // رسائل الفراغ أبعد عن البطاقة كما في التصميم.
  Widget _spaced(Widget child) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.xxl * 2),
    child: child,
  );

  List<Widget> _list(BuildContext context) {
    final visible = state.visible;
    return [
      MatchesHeroCard(gender: gender, onHowItWorks: onHowItWorks),
      MatchTypeChips(
        selected: state.type,
        allCount: state.filtered.length,
        filterActive: state.filter.isActive,
        onSelect: onSelectType,
        onFilter: onFilter,
      ),
      if (visible.isEmpty) ...[
        AppNoResults(message: context.l10n.matchesFilteredEmpty),
        if (state.filter.isActive)
          Center(
            child: TextButton(
              onPressed: onResetFilter,
              child: Text(context.l10n.matchesFilterReset),
            ),
          ),
      ],
      for (final m in visible)
        MatchCard(
          key: ValueKey(m.id),
          match: m,
          gender: gender,
          isSelected: m.id == state.selectedId,
          onSelect: () => onSelect(m.id),
          onViewDetails: () => onViewDetails(m.id),
        ),
    ];
  }
}

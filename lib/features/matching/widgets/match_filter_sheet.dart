import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../auth/model/registration_model.dart';
import '../../skills/widgets/skill_level_selector.dart';
import '../model/match_filter_model.dart';
import 'match_filter_auto_note.dart';
import 'match_min_score_slider.dart';
import 'match_sheet_header.dart';
import 'match_subject_chips.dart';

/// لوحة «تصفية التطابقات». التعديل مسودة داخل اللوحة، وزر «عرض النتائج»
/// يرجعها مع عددها الحي؛ والإغلاق دون الزر لا يغيّر شيئاً.
Future<MatchFilterModel?> showMatchFilterSheet(
  BuildContext context, {
  required MatchFilterModel initial,
  required int Function(MatchFilterModel) countOf,
  required StudentGender gender,
}) => showModalBottomSheet<MatchFilterModel>(
  context: context,
  useRootNavigator: true,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (_) =>
      MatchFilterSheet(initial: initial, countOf: countOf, gender: gender),
);

class MatchFilterSheet extends StatefulWidget {
  const MatchFilterSheet({
    super.key,
    required this.initial,
    required this.countOf,
    required this.gender,
  });

  final MatchFilterModel initial;
  final int Function(MatchFilterModel) countOf;
  final StudentGender gender;

  @override
  State<MatchFilterSheet> createState() => _MatchFilterSheetState();
}

class _MatchFilterSheetState extends State<MatchFilterSheet> {
  late MatchFilterModel _draft = widget.initial;
  late final _search = TextEditingController(text: widget.initial.query);

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _update(MatchFilterModel draft) => setState(() => _draft = draft);

  void _reset() {
    _search.clear();
    _update(const MatchFilterModel());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final g = widget.gender.name;
    final margin = context.pageMargin;
    final horizontal = EdgeInsets.symmetric(horizontal: margin);
    return Padding(
      // يرتفع الزر فوق لوحة المفاتيح عند البحث.
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: horizontal,
            child: MatchSheetHeader(
              title: l10n.matchFilterTitle,
              trailing: TextButton(
                onPressed: _draft.isActive ? _reset : null,
                style: TextButton.styleFrom(foregroundColor: colors.secondary),
                child: Text(l10n.matchesFilterReset),
              ),
            ),
          ),
          Flexible(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                margin,
                AppSpacing.md,
                margin,
                AppSpacing.lg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.lg,
                children: [
                  MatchFilterAutoNote(gender: widget.gender),
                  TextField(
                    controller: _search,
                    textInputAction: TextInputAction.search,
                    onChanged: (q) => _update(_draft.copyWith(query: q)),
                    decoration: InputDecoration(
                      hintText: l10n.matchFilterSearchHint(g),
                      prefixIcon: const Icon(
                        Icons.search,
                        size: AppSizes.iconMd,
                      ),
                      constraints: const BoxConstraints(
                        minHeight: AppSizes.inputHeight,
                      ),
                    ),
                  ),
                  MatchSubjectChips(
                    selected: _draft.subjects,
                    onToggle: (s) {
                      final subjects = {..._draft.subjects};
                      if (!subjects.remove(s)) subjects.add(s);
                      _update(_draft.copyWith(subjects: subjects));
                    },
                  ),
                  // الضغط على المستوى المختار يلغيه.
                  SkillLevelSelector(
                    title: l10n.matchFactorLevel,
                    selected: _draft.level,
                    onSelect: (level) => _update(
                      _draft.copyWith(
                        level: () => level == _draft.level ? null : level,
                      ),
                    ),
                  ),
                  MatchMinScoreSlider(
                    value: _draft.minScore,
                    onChanged: (v) => _update(_draft.copyWith(minScore: v)),
                  ),
                ],
              ),
            ),
          ),
          const Divider(height: 1),
          SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                margin,
                AppSpacing.md,
                margin,
                AppSpacing.md,
              ),
              child: AppPrimaryButton(
                label: l10n.matchFilterShow(widget.countOf(_draft)),
                onPressed: () => Navigator.of(context).pop(_draft),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

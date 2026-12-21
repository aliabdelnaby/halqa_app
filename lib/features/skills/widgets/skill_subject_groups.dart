import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/skill_subject_model.dart';
import 'skill_subject_tile.dart';

/// قيمة «أخرى» التي ترجعها لوحة الاختيار بدل معرّف مادة.
const skillSubjectOtherValue = 'other';

/// المواد مجمّعة كما في التصميم: أساسية، ثم اختيارية، ثم «أخرى» دائماً.
class SkillSubjectGroups extends StatelessWidget {
  const SkillSubjectGroups({
    super.key,
    required this.subjects,
    required this.selected,
    required this.onSelect,
  });

  /// المواد بعد تصفية البحث.
  final List<SkillSubjectModel> subjects;

  /// معرّف المختارة، أو [skillSubjectOtherValue].
  final String? selected;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final groups = {
      l10n.skillSubjectGroupCore: SkillSubjectGroup.core,
      l10n.skillSubjectGroupElective: SkillSubjectGroup.elective,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        for (final MapEntry(key: title, value: group) in groups.entries)
          if (subjects.where((s) => s.group == group).toList() case final items
              when items.isNotEmpty) ...[
            _GroupTitle(title),
            for (final s in items)
              SkillSubjectTile(
                title: s.title,
                selected: s.id == selected,
                onTap: () => onSelect(s.id),
              ),
          ],
        _GroupTitle(l10n.skillSubjectOther),
        SkillSubjectTile(
          title: l10n.skillSubjectOther,
          selected: selected == skillSubjectOtherValue,
          onTap: () => onSelect(skillSubjectOtherValue),
        ),
      ],
    );
  }
}

class _GroupTitle extends StatelessWidget {
  const _GroupTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: AppSpacing.sm),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelLarge
            ?.copyWith(color: colors.onSurfaceVariant),
      ),
    );
  }
}

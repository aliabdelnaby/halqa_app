import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_icon_circle_button.dart';
import '../../../shared/widgets/app_no_results.dart';
import '../../auth/model/registration_model.dart';
import '../model/skill_subject_model.dart';
import '../model/skill_title.dart';
import 'skill_subject_groups.dart';

/// لوحة «اختر المادة». ترجع معرّف المادة أو [skillSubjectOtherValue]، أو null
/// إن أُغلقت دون اختيار.
Future<String?> showSkillSubjectSheet(
  BuildContext context, {
  required List<SkillSubjectModel> subjects,
  required String? selected,
  required StudentGender gender,
}) => showModalBottomSheet<String>(
  context: context,
  useRootNavigator: true,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (_) =>
      SkillSubjectSheet(subjects: subjects, selected: selected, gender: gender),
);

/// محتوى اللوحة: العنوان وزر الإغلاق، والتنبيه، والبحث، والمواد المجمّعة.
class SkillSubjectSheet extends StatefulWidget {
  const SkillSubjectSheet({
    super.key,
    required this.subjects,
    required this.selected,
    required this.gender,
  });

  final List<SkillSubjectModel> subjects;
  final String? selected;
  final StudentGender gender;

  @override
  State<SkillSubjectSheet> createState() => _SkillSubjectSheetState();
}

class _SkillSubjectSheetState extends State<SkillSubjectSheet> {
  // البحث محلي داخل اللوحة فقط.
  String _query = '';

  List<SkillSubjectModel> get _filtered {
    final query = normalizeSkillTitle(_query);
    return [
      for (final s in widget.subjects)
        if (normalizeSkillTitle(s.title).contains(query)) s,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final g = widget.gender.name;
    final margin = context.pageMargin;
    final filtered = _filtered;
    // كل المحتوى يمرّر معاً حتى لا يضيق في الشاشات القصيرة ومع لوحة المفاتيح.
    return ListView(
      shrinkWrap: true,
      padding: EdgeInsetsDirectional.fromSTEB(
        margin,
        0,
        margin,
        AppSpacing.xl + MediaQuery.viewInsetsOf(context).bottom,
      ),
      children: [
        Row(
          spacing: AppSpacing.md,
          children: [
            Expanded(
              child: Text(
                l10n.skillFormSubjectHint(g),
                style: text.titleLarge?.copyWith(color: colors.onSurface),
              ),
            ),
            AppIconCircleButton(
              icon: Icons.close,
              tooltip: l10n.skillSubjectSheetClose,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        DecoratedBox(
          decoration: BoxDecoration(
            color: context.extraColors.turquoiseSoft,
            borderRadius: AppRadius.buttonAll,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.sm,
            ),
            child: Text(
              l10n.skillSubjectSheetNote,
              style: text.bodySmall?.copyWith(color: colors.onSurface),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        TextField(
          onChanged: (value) => setState(() => _query = value),
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: l10n.skillSubjectSearchHint(g),
            prefixIcon: const Icon(Icons.search, size: AppSizes.iconMd),
            constraints: const BoxConstraints(minHeight: AppSizes.inputHeight),
          ),
        ),
        if (filtered.isEmpty && _query.trim().isNotEmpty)
          AppNoResults(message: l10n.skillSubjectNoResults(g)),
        SkillSubjectGroups(
          subjects: filtered,
          selected: widget.selected,
          onSelect: (value) => Navigator.of(context).pop(value),
        ),
      ],
    );
  }
}

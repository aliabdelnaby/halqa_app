import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_labeled_dropdown.dart';
import '../model/student_profile_model.dart';

/// اختيار المرحلة والصف متجاورين. قائمة الصفوف تتبع المرحلة المختارة.
class StageGradeFields extends StatelessWidget {
  const StageGradeFields({
    super.key,
    required this.stage,
    required this.grade,
    required this.onStageChanged,
    required this.onGradeChanged,
    this.enabled = true,
  });

  final EducationStage? stage;
  final int? grade;
  final ValueChanged<EducationStage> onStageChanged;
  final ValueChanged<int> onGradeChanged;
  final bool enabled;

  static String stageName(AppLocalizations l10n, EducationStage stage) =>
      switch (stage) {
        EducationStage.primary => l10n.stagePrimary,
        EducationStage.intermediate => l10n.stageIntermediate,
        EducationStage.secondary => l10n.stageSecondary,
      };

  static String _stageShort(AppLocalizations l10n, EducationStage stage) =>
      switch (stage) {
        EducationStage.primary => l10n.stageShortPrimary,
        EducationStage.intermediate => l10n.stageShortIntermediate,
        EducationStage.secondary => l10n.stageShortSecondary,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final selectedStage = stage;
    String? required(Object? v) => v == null ? l10n.fieldRequired : null;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.md,
      children: [
        Expanded(
          child: AppLabeledDropdown<EducationStage>(
            label: l10n.stageLabel,
            hint: l10n.stageHint,
            value: stage,
            enabled: enabled,
            onChanged: onStageChanged,
            validator: required,
            items: {
              for (final s in EducationStage.values) s: stageName(l10n, s),
            },
          ),
        ),
        Expanded(
          child: AppLabeledDropdown<int>(
            label: l10n.gradeLabel,
            hint: l10n.gradeHint,
            value: grade,
            // بلا مرحلة لا توجد صفوف، فالقائمة معطّلة.
            enabled: enabled && selectedStage != null,
            onChanged: onGradeChanged,
            validator: required,
            items: {
              if (selectedStage != null)
                for (var n = 1; n <= selectedStage.gradeCount; n++)
                  n: l10n.gradeName('$n', _stageShort(l10n, selectedStage)),
            },
          ),
        ),
      ],
    );
  }
}

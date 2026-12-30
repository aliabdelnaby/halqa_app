import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../auth/model/registration_model.dart';
import '../../auth/model/student_profile_model.dart';
import '../../auth/widgets/education_stage_text.dart';
import '../../matching/widgets/match_choice_pill.dart';
import '../viewmodel/admin_announcement_state.dart';
import 'admin_audience_count.dart';

/// «الفئة المستهدفة» في إرسال الإعلان: الطلاب أو الطالبات أو الكل، والمرحلة
/// أو كل المراحل، ثم عدد من سيصلهم.
class AdminAudienceCard extends StatelessWidget {
  const AdminAudienceCard({
    super.key,
    required this.state,
    required this.enabled,
    required this.onGender,
    required this.onStage,
    required this.onRetry,
  });

  final AdminAnnouncementState state;
  final bool enabled;
  final ValueChanged<StudentGender?> onGender;
  final ValueChanged<EducationStage?> onStage;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Text(
            l10n.adminAudienceTitle,
            style: text.titleMedium?.copyWith(color: colors.onSurface),
          ),
          _PillGroup<StudentGender>(
            label: l10n.adminAudienceGender,
            allLabel: l10n.adminAudienceAll,
            options: {
              StudentGender.male: l10n.adminAudienceMale,
              StudentGender.female: l10n.adminAudienceFemale,
            },
            selected: state.audience.gender,
            onSelect: enabled ? onGender : null,
          ),
          _PillGroup<EducationStage>(
            label: l10n.stageLabel,
            allLabel: l10n.adminAudienceAllStages,
            options: {for (final s in EducationStage.values) s: s.short(l10n)},
            selected: state.audience.stage,
            onSelect: enabled ? onStage : null,
          ),
          Divider(height: 1, color: colors.surfaceContainerHigh),
          AdminAudienceCount(state: state, onRetry: onRetry),
        ],
      ),
    );
  }
}

/// عنوان صغير وكبسولات «الكل» ثم الخيارات، تلتف في الشاشة الضيقة.
class _PillGroup<T> extends StatelessWidget {
  const _PillGroup({
    required this.label,
    required this.allLabel,
    required this.options,
    required this.selected,
    required this.onSelect,
  });

  final String label;
  final String allLabel;
  final Map<T, String> options;
  final T? selected;

  /// null يعطّل الاختيار أثناء الإرسال.
  final ValueChanged<T?>? onSelect;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    Widget pill(T? value, String text) {
      final isSelected = value == selected;
      return MatchChoicePill(
        label: text,
        selected: isSelected,
        background: isSelected ? colors.primary : colors.surfaceContainerLowest,
        foreground: isSelected ? colors.onPrimary : colors.onSurface,
        onTap: () => onSelect?.call(value),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelLarge
              ?.copyWith(color: colors.onSurfaceVariant),
        ),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            pill(null, allLabel),
            for (final entry in options.entries) pill(entry.key, entry.value),
          ],
        ),
      ],
    );
  }
}

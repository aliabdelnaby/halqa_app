import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_icon_circle_button.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../auth/model/registration_model.dart';
import '../model/achievements_model.dart';

/// نتيجة لوحة الهدف: الهدف الجديد، أو null للإزالة.
typedef MonthlyGoalChoice = ({int? goal});

/// لوحة تعديل الهدف الشهري. ترجع null إن أُغلقت دون اختيار.
Future<MonthlyGoalChoice?> showMonthlyGoalSheet(
  BuildContext context, {
  required int? current,
  required StudentGender gender,
}) => showModalBottomSheet<MonthlyGoalChoice>(
  context: context,
  useRootNavigator: true,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (_) => MonthlyGoalSheet(current: current, gender: gender),
);

class MonthlyGoalSheet extends StatefulWidget {
  const MonthlyGoalSheet({
    super.key,
    required this.current,
    required this.gender,
  });

  final int? current;
  final StudentGender gender;

  @override
  State<MonthlyGoalSheet> createState() => _MonthlyGoalSheetState();
}

class _MonthlyGoalSheetState extends State<MonthlyGoalSheet> {
  // بلا هدف سابق نبدأ بالهدف المقترح في التصميم.
  static const _suggested = 5;

  late int _goal = widget.current ?? _suggested;

  void _change(int delta) => setState(
    () => _goal = (_goal + delta).clamp(
      AchievementsModel.minMonthlyGoal,
      AchievementsModel.maxMonthlyGoal,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final margin = context.pageMargin;
    final canDecrease = _goal > AchievementsModel.minMonthlyGoal;
    final canIncrease = _goal < AchievementsModel.maxMonthlyGoal;
    return SingleChildScrollView(
      padding: EdgeInsetsDirectional.fromSTEB(margin, 0, margin, AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Text(
            l10n.monthlyGoalSheetTitle,
            textAlign: TextAlign.center,
            style: text.titleLarge?.copyWith(color: colors.onSurface),
          ),
          Text(
            l10n.monthlyGoalSheetBody(widget.gender.name),
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: AppSpacing.lg,
            children: [
              Opacity(
                opacity: canIncrease ? 1 : 0.4,
                child: AppIconCircleButton(
                  icon: Icons.add,
                  tooltip: l10n.monthlyGoalIncrease,
                  onPressed: () => _change(1),
                ),
              ),
              Flexible(
                child: Text(
                  l10n.monthlyGoalCount(_goal),
                  textAlign: TextAlign.center,
                  style: text.headlineSmall?.copyWith(color: colors.primary),
                ),
              ),
              Opacity(
                opacity: canDecrease ? 1 : 0.4,
                child: AppIconCircleButton(
                  icon: Icons.remove,
                  tooltip: l10n.monthlyGoalDecrease,
                  onPressed: () => _change(-1),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          AppPrimaryButton(
            label: l10n.monthlyGoalSave,
            onPressed: () => Navigator.of(context).pop((goal: _goal)),
          ),
          if (widget.current != null)
            TextButton(
              onPressed: () => Navigator.of(context).pop((goal: null)),
              style: TextButton.styleFrom(foregroundColor: colors.error),
              child: Text(l10n.monthlyGoalRemove, textAlign: TextAlign.center),
            ),
        ],
      ),
    );
  }
}

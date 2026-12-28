import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/weekly_availability_model.dart';
import 'availability_slot_cell.dart';
import 'availability_text.dart';

/// الجدول الأسبوعي: صف رأس بالفترات وساعاتها، ثم صف لكل يوم من الأحد إلى
/// السبت بخانة لكل فترة.
class AvailabilityGrid extends StatelessWidget {
  const AvailabilityGrid({
    super.key,
    required this.availability,
    required this.onToggle,
  });

  // عمود الأيام أعرض قليلاً من عمود الخانة كما في التصميم.
  static const int _dayFlex = 6;
  static const int _cellFlex = 5;

  final WeeklyAvailabilityModel availability;
  final ValueChanged<AvailabilitySlot> onToggle;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final dayStyle = text.titleSmall?.copyWith(color: colors.onSurface);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        _row(
          day: Text(
            context.l10n.availabilityDayHeader,
            style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          cells: [
            for (final period in AvailabilityPeriod.values)
              Column(
                children: [
                  Text(
                    context.periodName(period),
                    textAlign: TextAlign.center,
                    style: text.labelLarge?.copyWith(color: colors.onSurface),
                  ),
                  Text(
                    context.periodHours(period),
                    textAlign: TextAlign.center,
                    style: text.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
          ],
        ),
        for (final weekday in WeeklyAvailabilityModel.weekdays)
          _row(
            day: Text(context.weekdayName(weekday), style: dayStyle),
            cells: [
              for (final period in AvailabilityPeriod.values)
                _cell(context, AvailabilitySlot(weekday, period)),
            ],
          ),
      ],
    );
  }

  Widget _cell(BuildContext context, AvailabilitySlot slot) =>
      AvailabilitySlotCell(
        selected: availability.contains(slot),
        semanticsLabel: context.l10n.availabilitySlotSemantics(
          context.weekdayName(slot.weekday),
          context.periodName(slot.period),
          context.periodHours(slot.period),
        ),
        onTap: () => onToggle(slot),
      );

  Widget _row({required Widget day, required List<Widget> cells}) => Row(
    spacing: AppSpacing.sm,
    children: [
      Expanded(flex: _dayFlex, child: day),
      for (final cell in cells) Expanded(flex: _cellFlex, child: cell),
    ],
  );
}

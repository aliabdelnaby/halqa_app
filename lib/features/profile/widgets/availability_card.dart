import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../auth/model/registration_model.dart';
import '../model/weekly_availability_model.dart';
import 'availability_grid.dart';

/// بطاقة «الأوقات المتاحة»: الشرح، والجدول، وعدد الفترات المختارة مع «مسح
/// الكل» (باهت حين لا اختيار).
class AvailabilityCard extends StatelessWidget {
  const AvailabilityCard({
    super.key,
    required this.availability,
    required this.gender,
    required this.onToggle,
    required this.onClearAll,
  });

  final WeeklyAvailabilityModel availability;
  final StudentGender gender;
  final ValueChanged<AvailabilitySlot> onToggle;
  final VoidCallback onClearAll;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final g = gender.name;
    final empty = availability.isEmpty;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.xs,
            children: [
              Text(
                l10n.profileCompletionStepTimes,
                style: text.titleLarge?.copyWith(color: colors.onSurface),
              ),
              Text(
                l10n.availabilityBody(g),
                style: text.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          AvailabilityGrid(availability: availability, onToggle: onToggle),
          Divider(height: 1, color: colors.surfaceContainerHigh),
          Row(
            spacing: AppSpacing.sm,
            children: [
              Expanded(
                child: Text(
                  empty
                      ? l10n.availabilityNone(g)
                      : l10n.availabilitySelected(
                          g,
                          l10n.profileCompletionWeeklyPeriods(
                            availability.count,
                          ),
                        ),
                  style: text.labelLarge?.copyWith(
                    color: empty ? colors.onSurface : colors.secondary,
                  ),
                ),
              ),
              TextButton(
                onPressed: empty ? null : onClearAll,
                style: TextButton.styleFrom(foregroundColor: colors.onSurface),
                child: Text(l10n.availabilityClearAll),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

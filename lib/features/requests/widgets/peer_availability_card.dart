import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';
import '../../profile/model/weekly_availability_model.dart';
import '../../profile/widgets/availability_text.dart';
import 'request_section_card.dart';

/// أوقات الزميل المتاحة أسبوعياً فوق اختيار الموعد، للعرض فقط: سطر لكل يوم
/// فيه وقت، وتحته فتراته. لا تظهر هذه الأوقات إلا هنا.
class PeerAvailabilityCard extends StatelessWidget {
  const PeerAvailabilityCard({
    super.key,
    required this.availability,
    required this.peerName,
    required this.gender,
  });

  // عمود اليوم أضيق من عمود الفترات.
  static const int _dayFlex = 2;
  static const int _periodsFlex = 5;

  final WeeklyAvailabilityModel availability;
  final String peerName;
  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final g = gender.name;
    final muted = text.bodyMedium?.copyWith(color: colors.onSurfaceVariant);
    return RequestSectionCard(
      title: l10n.exchangeAvailabilityTitle(peerName),
      subtitle: availability.isEmpty
          ? null
          : l10n.exchangeAvailabilitySubtitle(g),
      child: availability.isEmpty
          ? Text(l10n.exchangeAvailabilityEmpty(g), style: muted)
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.md,
              children: [
                for (final weekday in WeeklyAvailabilityModel.weekdays)
                  if (_periodsOf(weekday) case final periods
                      when periods.isNotEmpty)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: AppSpacing.sm,
                      children: [
                        Expanded(
                          flex: _dayFlex,
                          child: Text(
                            context.weekdayName(weekday),
                            style: text.titleSmall?.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: _periodsFlex,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: AppSpacing.xs,
                            children: [
                              for (final period in periods)
                                Text(
                                  '${context.periodName(period)} '
                                  '${context.periodHours(period)}',
                                  style: muted,
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
              ],
            ),
    );
  }

  List<AvailabilityPeriod> _periodsOf(int weekday) => [
    for (final period in AvailabilityPeriod.values)
      if (availability.contains(AvailabilitySlot(weekday, period))) period,
  ];
}

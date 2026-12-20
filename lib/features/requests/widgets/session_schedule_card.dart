import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_note_card.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../auth/model/registration_model.dart';
import '../model/exchange_request_model.dart';
import 'request_section_card.dart';
import 'schedule_picker_field.dart';

/// «موعد الجلسة الأولى»: يوم من التقويم ووقت بداية، والمدة ثابتة.
class SessionScheduleCard extends StatelessWidget {
  const SessionScheduleCard({
    super.key,
    required this.gender,
    required this.date,
    required this.startMinutes,
    required this.firstDate,
    required this.lastDate,
    required this.isTimeInPast,
    required this.onDate,
    required this.onStartMinutes,
  });

  final StudentGender gender;
  final DateTime? date;
  final int? startMinutes;

  /// مدى التقويم: من اليوم حتى أبعد يوم مسموح.
  final DateTime firstDate;
  final DateTime lastDate;
  final bool isTimeInPast;
  final ValueChanged<DateTime> onDate;
  final ValueChanged<int> onStartMinutes;

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: date ?? firstDate,
      firstDate: firstDate,
      lastDate: lastDate,
      initialEntryMode: DatePickerEntryMode.calendarOnly,
    );
    if (picked != null) onDate(picked);
  }

  Future<void> _pickTime(BuildContext context) async {
    final minutes = startMinutes;
    final picked = await showTimePicker(
      context: context,
      initialTime: minutes == null
          ? TimeOfDay.now()
          : TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60),
    );
    if (picked != null) onStartMinutes(picked.hour * 60 + picked.minute);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final g = gender.name;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final minutes = startMinutes;
    return RequestSectionCard(
      title: l10n.exchangeScheduleTitle,
      subtitle: l10n.exchangeScheduleSubtitle(g),
      highlighted: true,
      trailing: Flexible(
        child: AppStatusChip(
          label: l10n.exchangeDurationChip(ExchangeRequestModel.sessionMinutes),
          tone: AppChipTone.purple,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          SchedulePickerField(
            label: l10n.exchangeDateLabel,
            hint: l10n.exchangeDateHint(g),
            value: date == null
                ? null
                : DateFormat.yMMMMEEEEd(locale).format(date!),
            onTap: () => _pickDate(context),
          ),
          SchedulePickerField(
            label: l10n.exchangeTimeLabel,
            hint: l10n.exchangeTimeHint(g),
            value: minutes == null
                ? null
                : TimeOfDay(
                    hour: minutes ~/ 60,
                    minute: minutes % 60,
                  ).format(context),
            errorText: isTimeInPast ? l10n.exchangeTimePastError(g) : null,
            onTap: () => _pickTime(context),
          ),
          AppNoteCard(
            icon: Icons.info_outline,
            text: l10n.exchangeScheduleNote(g),
            tone: AppNoteTone.teal,
          ),
        ],
      ),
    );
  }
}

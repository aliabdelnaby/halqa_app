import 'package:material_ui/material_ui.dart';

import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/weekly_availability_model.dart';

/// نصوص الجدول الأسبوعي: اسم اليوم واسم الفترة وساعاتها بلغة التطبيق.
extension AvailabilityTextX on BuildContext {
  /// اسم اليوم من ترقيم DateTime، عبر أسبوع مرجعي يبدأ بالأحد 7 يناير 2024.
  String weekdayName(int weekday) =>
      this.weekday(DateTime(2024, 1, 7 + weekday % DateTime.daysPerWeek));

  String periodName(AvailabilityPeriod period) => switch (period) {
    AvailabilityPeriod.afternoon => l10n.availabilityAfternoon,
    AvailabilityPeriod.lateAfternoon => l10n.availabilityLateAfternoon,
    AvailabilityPeriod.evening => l10n.availabilityEvening,
  };

  /// «2–4 م»: الفترات كلها بعد الظهر فتُكتب بنظام 12 ساعة.
  String periodHours(AvailabilityPeriod period) =>
      l10n.availabilityHours(period.startHour - 12, period.endHour - 12);
}

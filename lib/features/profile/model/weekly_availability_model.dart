import 'package:equatable/equatable.dart';

/// فترات الجلسات في اليوم. لا جلسات متأخرة لطلاب المدارس، وكل فترة تتسع
/// لجلسة ثابتة مدتها 60 دقيقة.
enum AvailabilityPeriod {
  afternoon(startHour: 14),
  lateAfternoon(startHour: 16),
  evening(startHour: 18);

  const AvailabilityPeriod({required this.startHour});

  final int startHour;
  int get endHour => startHour + 2;
}

/// خانة واحدة في الجدول الأسبوعي: يوم ([weekday] بترقيم DateTime) وفترة.
class AvailabilitySlot extends Equatable {
  const AvailabilitySlot(this.weekday, this.period);

  final int weekday;
  final AvailabilityPeriod period;

  @override
  List<Object?> get props => [weekday, period];
}

/// الأوقات المتاحة أسبوعياً. تظهر للزميل عند إرسال طلب تبادل فقط، ولا تظهر
/// في الملف العام ولا تدخل في نسبة التطابق.
class WeeklyAvailabilityModel extends Equatable {
  const WeeklyAvailabilityModel([this.slots = const {}]);

  factory WeeklyAvailabilityModel.fromMap(Map<String, dynamic> map) =>
      WeeklyAvailabilityModel({
        for (final slot in map['slots'] as List? ?? [])
          AvailabilitySlot(
            (slot as Map<String, dynamic>)['weekday'] as int,
            AvailabilityPeriod.values.byName(slot['period'] as String),
          ),
      });

  /// أيام الأسبوع بترتيب الجدول: من الأحد إلى السبت.
  static const weekdays = [
    DateTime.sunday,
    DateTime.monday,
    DateTime.tuesday,
    DateTime.wednesday,
    DateTime.thursday,
    DateTime.friday,
    DateTime.saturday,
  ];

  final Set<AvailabilitySlot> slots;

  int get count => slots.length;
  bool get isEmpty => slots.isEmpty;
  bool contains(AvailabilitySlot slot) => slots.contains(slot);

  /// يضيف الخانة إن لم تكن مختارة، ويزيلها إن كانت.
  WeeklyAvailabilityModel toggle(AvailabilitySlot slot) =>
      WeeklyAvailabilityModel(
        contains(slot)
            ? (Set.of(slots)..remove(slot))
            : (Set.of(slots)..add(slot)),
      );

  Map<String, dynamic> toMap() => {
    'slots': [
      for (final slot in slots)
        {'weekday': slot.weekday, 'period': slot.period.name},
    ],
  };

  @override
  List<Object?> get props => [slots];
}

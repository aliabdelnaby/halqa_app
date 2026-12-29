import 'package:equatable/equatable.dart';

import '../../matching/model/student_public_profile_model.dart';
import '../../profile/model/weekly_availability_model.dart';
import '../../skills/model/profile_skill_model.dart';

/// ما يلزم لنموذج الطلب: الزميل، ومهاراتي التي أستطيع تعليمها،
/// ومهارات الزميل التي يمكنني تعلمها منه، وأوقاته المتاحة لتسهيل اختيار الموعد.
class ExchangeRequestOptionsModel extends Equatable {
  const ExchangeRequestOptionsModel({
    required this.peer,
    required this.teachOptions,
    required this.learnOptions,
    this.peerAvailability = const WeeklyAvailabilityModel(),
  });

  final StudentPublicProfileModel peer;
  final List<ProfileSkillModel> teachOptions;
  final List<ProfileSkillModel> learnOptions;
  final WeeklyAvailabilityModel peerAvailability;

  @override
  List<Object> get props => [
    peer,
    teachOptions,
    learnOptions,
    peerAvailability,
  ];
}

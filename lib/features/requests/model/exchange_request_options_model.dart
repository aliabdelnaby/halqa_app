import 'package:equatable/equatable.dart';

import '../../matching/model/student_public_profile_model.dart';
import '../../skills/model/profile_skill_model.dart';

/// ما يلزم لنموذج الطلب: الزميل، ومهاراتي التي أستطيع تعليمها،
/// ومهارات الزميل التي يمكنني تعلمها منه.
class ExchangeRequestOptionsModel extends Equatable {
  const ExchangeRequestOptionsModel({
    required this.peer,
    required this.teachOptions,
    required this.learnOptions,
  });

  final StudentPublicProfileModel peer;
  final List<ProfileSkillModel> teachOptions;
  final List<ProfileSkillModel> learnOptions;

  @override
  List<Object> get props => [peer, teachOptions, learnOptions];
}

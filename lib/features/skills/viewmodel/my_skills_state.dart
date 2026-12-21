import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/my_skill_model.dart';

/// حالة «مهاراتي»: المهارات كلها والتبويب المختار.
class MySkillsState extends Equatable {
  const MySkillsState({
    this.status = LoadStatus.loading,
    this.skills = const [],
    this.tab = SkillKind.teach,
  });

  final LoadStatus status;
  final List<MySkillModel> skills;
  final SkillKind tab;

  List<MySkillModel> ofKind(SkillKind kind) => [
    for (final s in skills)
      if (s.kind == kind) s,
  ];

  List<MySkillModel> get visible => ofKind(tab);

  MySkillsState copyWith({
    LoadStatus? status,
    List<MySkillModel>? skills,
    SkillKind? tab,
  }) => MySkillsState(
    status: status ?? this.status,
    skills: skills ?? this.skills,
    tab: tab ?? this.tab,
  );

  @override
  List<Object> get props => [status, skills, tab];
}

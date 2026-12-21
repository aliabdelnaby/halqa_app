import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/achievements_model.dart';

/// حالة صفحة الإنجازات، ومؤشر حفظ الهدف الشهري.
class AchievementsState extends Equatable {
  const AchievementsState({
    this.status = LoadStatus.loading,
    this.achievements,
    this.isSavingGoal = false,
  });

  final LoadStatus status;
  final AchievementsModel? achievements;
  final bool isSavingGoal;

  AchievementsState copyWith({
    LoadStatus? status,
    AchievementsModel? achievements,
    bool? isSavingGoal,
  }) => AchievementsState(
    status: status ?? this.status,
    achievements: achievements ?? this.achievements,
    isSavingGoal: isSavingGoal ?? this.isSavingGoal,
  );

  @override
  List<Object?> get props => [status, achievements, isSavingGoal];
}

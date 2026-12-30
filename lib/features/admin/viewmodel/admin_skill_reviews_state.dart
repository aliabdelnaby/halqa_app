import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/admin_skill_review_model.dart';

/// حالة «مهارات للمراجعة»: القائمة، والمهارة التي يُنفَّذ عليها إجراء الآن.
class AdminSkillReviewsState extends Equatable {
  const AdminSkillReviewsState({
    this.status = LoadStatus.loading,
    this.skills = const [],
    this.busyId,
  });

  final LoadStatus status;
  final List<AdminSkillReviewModel> skills;
  final String? busyId;

  AdminSkillReviewsState copyWith({
    LoadStatus? status,
    List<AdminSkillReviewModel>? skills,
    String? Function()? busyId,
  }) => AdminSkillReviewsState(
    status: status ?? this.status,
    skills: skills ?? this.skills,
    busyId: busyId != null ? busyId() : this.busyId,
  );

  @override
  List<Object?> get props => [status, skills, busyId];
}

import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../../../core/utils/paged_items.dart';
import '../model/admin_skill_review_model.dart';

/// حالة «مهارات للمراجعة»: الصفحات المحمّلة، والمهارة التي يُنفَّذ عليها
/// إجراء الآن.
class AdminSkillReviewsState extends Equatable {
  const AdminSkillReviewsState({
    this.status = LoadStatus.loading,
    this.page = const PagedItems(),
    this.busyId,
  });

  final LoadStatus status;
  final PagedItems<AdminSkillReviewModel> page;
  final String? busyId;

  List<AdminSkillReviewModel> get skills => page.items;

  AdminSkillReviewsState copyWith({
    LoadStatus? status,
    PagedItems<AdminSkillReviewModel>? page,
    String? Function()? busyId,
  }) => AdminSkillReviewsState(
    status: status ?? this.status,
    page: page ?? this.page,
    busyId: busyId != null ? busyId() : this.busyId,
  );

  @override
  List<Object?> get props => [status, page, busyId];
}

import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/admin_overview_model.dart';

/// حالة رئيسية المدير: الأرقام.
class AdminHomeState extends Equatable {
  const AdminHomeState({
    this.status = LoadStatus.loading,
    this.overview = const AdminOverviewModel(),
  });

  final LoadStatus status;
  final AdminOverviewModel overview;

  AdminHomeState copyWith({LoadStatus? status, AdminOverviewModel? overview}) =>
      AdminHomeState(
        status: status ?? this.status,
        overview: overview ?? this.overview,
      );

  @override
  List<Object?> get props => [status, overview];
}

import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/admin_overview_model.dart';

/// حالة رئيسية المدير: الأرقام، وتسجيل الخروج الجاري.
class AdminHomeState extends Equatable {
  const AdminHomeState({
    this.status = LoadStatus.loading,
    this.overview = const AdminOverviewModel(),
    this.isSigningOut = false,
    this.signedOut = false,
  });

  final LoadStatus status;
  final AdminOverviewModel overview;
  final bool isSigningOut;

  /// خرج فعلاً، فتنتقل الشاشة للبوابة.
  final bool signedOut;

  AdminHomeState copyWith({
    LoadStatus? status,
    AdminOverviewModel? overview,
    bool? isSigningOut,
    bool? signedOut,
  }) => AdminHomeState(
    status: status ?? this.status,
    overview: overview ?? this.overview,
    isSigningOut: isSigningOut ?? this.isSigningOut,
    signedOut: signedOut ?? this.signedOut,
  );

  @override
  List<Object?> get props => [status, overview, isSigningOut, signedOut];
}

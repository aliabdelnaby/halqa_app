import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/student_public_profile_model.dart';

/// حالة صفحة الملف الشخصي لطالب.
class PublicProfileState extends Equatable {
  const PublicProfileState({this.status = LoadStatus.loading, this.profile});

  final LoadStatus status;
  final StudentPublicProfileModel? profile;

  PublicProfileState copyWith({
    LoadStatus? status,
    StudentPublicProfileModel? profile,
  }) => PublicProfileState(
    status: status ?? this.status,
    profile: profile ?? this.profile,
  );

  @override
  List<Object?> get props => [status, profile];
}

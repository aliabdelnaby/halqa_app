import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/match_details_model.dart';

/// حالة صفحة تفاصيل التطابق.
class MatchDetailsState extends Equatable {
  const MatchDetailsState({this.status = LoadStatus.loading, this.details});

  final LoadStatus status;
  final MatchDetailsModel? details;

  @override
  List<Object?> get props => [status, details];
}

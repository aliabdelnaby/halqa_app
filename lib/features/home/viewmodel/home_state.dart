import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../../matching/model/match_overview_model.dart';

/// حالة ملخص التطابق في الرئيسية، والزميل المحدد من المقترحين.
class HomeState extends Equatable {
  const HomeState({
    this.status = LoadStatus.loading,
    this.overview,
    this.selectedSuggestionId,
  });

  final LoadStatus status;
  final MatchOverviewModel? overview;

  /// بطاقة الزميل المحددة تظهر بحدود مميزة وزر ممتلئ.
  final String? selectedSuggestionId;

  @override
  List<Object?> get props => [status, overview, selectedSuggestionId];
}

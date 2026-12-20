import '../model/match_overview_model.dart';

/// اقتراحات التبادل للطالب الحالي.
abstract interface class MatchingRepository {
  Future<MatchOverviewModel> fetchOverview();
}

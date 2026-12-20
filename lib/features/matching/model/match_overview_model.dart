import 'package:equatable/equatable.dart';

import 'match_suggestion_model.dart';

/// ملخص التطابق في الرئيسية: عدد الفرص المتاحة، وأبرز المقترحين.
class MatchOverviewModel extends Equatable {
  const MatchOverviewModel({
    required this.opportunitiesCount,
    required this.suggestions,
  });

  final int opportunitiesCount;
  final List<MatchSuggestionModel> suggestions;

  @override
  List<Object> get props => [opportunitiesCount, suggestions];
}

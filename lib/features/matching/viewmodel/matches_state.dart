import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/match_filter_model.dart';
import '../model/match_suggestion_model.dart';

/// نوع التبادل في شرائح الصفحة بترتيب ظهورها.
enum MatchTypeFilter { all, mutual, oneWay }

/// حالة «التطابقات الذكية»: القائمة مرتبة بالنسبة، والتصفية، والمحدد.
class MatchesState extends Equatable {
  const MatchesState({
    this.status = LoadStatus.loading,
    this.hasSkills = true,
    this.matches = const [],
    this.type = MatchTypeFilter.all,
    this.filter = const MatchFilterModel(),
    this.selectedId,
  });

  final LoadStatus status;

  /// بلا مهارات لا تُحسب تطابقات، فتظهر دعوة لإضافتها.
  final bool hasSkills;
  final List<MatchSuggestionModel> matches;
  final MatchTypeFilter type;
  final MatchFilterModel filter;
  final String? selectedId;

  /// بعد تصفية اللوحة فقط، وهو عدد «الكل».
  List<MatchSuggestionModel> get filtered => filteredBy(filter);

  List<MatchSuggestionModel> filteredBy(MatchFilterModel f) => [
    for (final m in matches)
      if (f.accepts(m)) m,
  ];

  /// الظاهر بعد شريحة النوع أيضاً.
  List<MatchSuggestionModel> get visible => [
    for (final m in filtered)
      if (switch (type) {
        MatchTypeFilter.all => true,
        MatchTypeFilter.mutual => m.isMutual,
        MatchTypeFilter.oneWay => !m.isMutual,
      })
        m,
  ];

  MatchesState copyWith({
    LoadStatus? status,
    bool? hasSkills,
    List<MatchSuggestionModel>? matches,
    MatchTypeFilter? type,
    MatchFilterModel? filter,
    String? selectedId,
  }) => MatchesState(
    status: status ?? this.status,
    hasSkills: hasSkills ?? this.hasSkills,
    matches: matches ?? this.matches,
    type: type ?? this.type,
    filter: filter ?? this.filter,
    selectedId: selectedId ?? this.selectedId,
  );

  @override
  List<Object?> get props => [
    status,
    hasSkills,
    matches,
    type,
    filter,
    selectedId,
  ];
}

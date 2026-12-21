import 'package:equatable/equatable.dart';

import '../../skills/model/my_skill_model.dart';
import 'match_subject.dart';
import 'match_suggestion_model.dart';

/// تصفية التطابقات: البحث والمواد والمستوى والحد الأدنى للنسبة.
/// المرحلة والفارق العمري مطبّقان دائماً من الخادم فلا تظهر هنا.
class MatchFilterModel extends Equatable {
  const MatchFilterModel({
    this.query = '',
    this.subjects = const {},
    this.level,
    this.minScore = minScoreFloor,
  });

  /// أقل حد يمكن اختياره، وهو الافتراضي فلا يخفي شيئاً.
  static const int minScoreFloor = 50;
  static const int minScoreCeiling = 100;

  final String query;
  final Set<MatchSubject> subjects;
  final SkillLevel? level;
  final int minScore;

  bool get isActive => this != const MatchFilterModel();

  bool accepts(MatchSuggestionModel m) {
    final needle = query.trim().toLowerCase();
    final fields = [m.username, m.displayName, ...m.teaches, ...m.learns];
    return m.score >= minScore &&
        (level == null || m.teachLevel == level) &&
        (subjects.isEmpty || m.subjects.any(subjects.contains)) &&
        (needle.isEmpty || fields.any((f) => f.toLowerCase().contains(needle)));
  }

  MatchFilterModel copyWith({
    String? query,
    Set<MatchSubject>? subjects,
    SkillLevel? Function()? level,
    int? minScore,
  }) => MatchFilterModel(
    query: query ?? this.query,
    subjects: subjects ?? this.subjects,
    level: level == null ? this.level : level(),
    minScore: minScore ?? this.minScore,
  );

  @override
  List<Object?> get props => [query, subjects, level, minScore];
}

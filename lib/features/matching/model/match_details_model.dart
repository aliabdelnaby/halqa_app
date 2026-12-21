import 'package:equatable/equatable.dart';

import '../../skills/model/my_skill_model.dart';
import 'match_factor.dart';
import 'match_suggestion_model.dart';

/// تفاصيل تطابق واحد: المقترح نفسه، وتحليل نسبته لكل عامل، وما تعلّمه أنت
/// له (في المتبادل فقط).
class MatchDetailsModel extends Equatable {
  const MatchDetailsModel({
    required this.match,
    required this.factorScores,
    this.youTeach,
    this.youTeachLevel,
  });

  factory MatchDetailsModel.fromMap(Map<String, dynamic> map) =>
      MatchDetailsModel(
        match: MatchSuggestionModel.fromMap(
          map['match'] as Map<String, dynamic>,
        ),
        factorScores: {
          for (final MapEntry(:key, :value)
              in (map['factor_scores'] as Map<String, dynamic>).entries)
            MatchFactor.values.byName(key): value as int,
        },
        youTeach: map['you_teach'] as String?,
        youTeachLevel: switch (map['you_teach_level']) {
          final String level => SkillLevel.values.byName(level),
          _ => null,
        },
      );

  final MatchSuggestionModel match;

  /// نصيب كل عامل من النسبة (لا يتجاوز وزنه). للعرض فقط: الحساب في الخادم.
  final Map<MatchFactor, int> factorScores;

  /// المهارة التي تعلّمها أنت للزميل ومستواك فيها.
  final String? youTeach;
  final SkillLevel? youTeachLevel;

  int scoreOf(MatchFactor factor) => factorScores[factor] ?? 0;

  Map<String, dynamic> toMap() => {
    'match': match.toMap(),
    'factor_scores': {
      for (final MapEntry(:key, :value) in factorScores.entries)
        key.name: value,
    },
    'you_teach': youTeach,
    'you_teach_level': youTeachLevel?.name,
  };

  @override
  List<Object?> get props => [match, factorScores, youTeach, youTeachLevel];
}

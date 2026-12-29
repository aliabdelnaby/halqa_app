import 'package:supabase_flutter/supabase_flutter.dart';

import '../../auth/model/registration_model.dart';
import '../../auth/model/student_profile_model.dart';
import '../../skills/data/supabase_my_skills_repository.dart';
import '../../skills/model/my_skill_model.dart';
import '../../skills/model/profile_skill_model.dart';
import '../model/match_details_model.dart';
import '../model/match_factor.dart';
import '../model/match_overview_model.dart';
import '../model/match_subject.dart';
import '../model/match_suggestion_model.dart';
import '../model/student_public_profile_model.dart';
import 'matching_repository.dart';

/// التطابق من الخادم: `match_candidates()` تطبّق القواعد الثابتة وتحسب
/// النسبة، و`student_public_profile()` تعيد الملف العام. الأسماء تُستخرج هنا
/// من قائمة المواد كما في «مهاراتي».
class SupabaseMatchingRepository implements MatchingRepository {
  SupabaseMatchingRepository(this._client, {Stream<void>? blockChanges})
    : _changes = blockChanges ?? const Stream<void>.empty();

  final SupabaseClient _client;

  /// الحظر وإلغاؤه يعيدان تحميل التطابقات والرئيسية.
  final Stream<void> _changes;

  @override
  Stream<void> get changes => _changes;

  Future<List<Map<String, dynamic>>> _candidates([String? studentId]) async {
    final rows = await _client.rpc<List<dynamic>>(
      'match_candidates',
      params: {'p_student': ?studentId},
    );
    return rows.cast<Map<String, dynamic>>();
  }

  static String _title(Map<String, dynamic> skill) =>
      SupabaseMySkillsRepository.subjectOf(skill).title;

  static List<Map<String, dynamic>> _skills(Object? list) =>
      (list as List).cast<Map<String, dynamic>>();

  // مواد التصفية الأربع بمعرّفها في القائمة، وما سواها «أخرى».
  static MatchSubject _filterSubject(Map<String, dynamic> skill) =>
      switch (skill['subject_id']) {
        'math' => MatchSubject.math,
        'physics' => MatchSubject.physics,
        'computer' => MatchSubject.computer,
        'english' => MatchSubject.english,
        _ => MatchSubject.other,
      };

  static int _score(Map<String, dynamic> row) =>
      (row['skills_score'] as int) +
      (row['mutual_score'] as int) +
      (row['level_score'] as int);

  static MatchSuggestionModel _suggestion(Map<String, dynamic> row) {
    final teaches = _skills(row['teaches']);
    final learnFrom = row['learn_from'] as Map<String, dynamic>;
    final youTeach = row['you_teach'] as Map<String, dynamic>?;
    return MatchSuggestionModel(
      id: row['id'] as String,
      displayName: row['display_name'] as String? ?? row['username'] as String,
      username: row['username'] as String,
      gender: StudentGender.values.byName(row['gender'] as String),
      stage: EducationStage.values.byName(row['stage'] as String),
      grade: row['grade'] as int,
      teaches: [for (final s in teaches) _title(s)],
      learns: [for (final s in _skills(row['learns'])) _title(s)],
      isMutual: youTeach != null,
      score: _score(row),
      // TODO(matching): الطالب بلا تقييمات يظهر 0.0 حتى يُصمَّم له شكل.
      rating: (row['rating'] as num?)?.toDouble() ?? 0,
      completedExchanges: row['completed_exchanges'] as int,
      teachLevel: SkillLevel.values.byName(learnFrom['level'] as String),
      subjects: {for (final s in teaches) _filterSubject(s)}.toList(),
      reasonLearn: _title(learnFrom),
      reasonTeach: youTeach == null ? null : _title(youTeach),
    );
  }

  @override
  Future<MatchOverviewModel> fetchOverview() async {
    final rows = await _candidates();
    return MatchOverviewModel(
      opportunitiesCount: rows.length,
      suggestions: [for (final row in rows) _suggestion(row)],
    );
  }

  @override
  Future<MatchDetailsModel> fetchMatchDetails(String studentId) async {
    final rows = await _candidates(studentId);
    // لم يعد مطابقاً (غيّر مهاراته أو حُظر).
    if (rows.isEmpty) throw StateError('Match $studentId not available');
    final row = rows.first;
    final youTeach = row['you_teach'] as Map<String, dynamic>?;
    return MatchDetailsModel(
      match: _suggestion(row),
      factorScores: {
        MatchFactor.skills: row['skills_score'] as int,
        MatchFactor.mutual: row['mutual_score'] as int,
        MatchFactor.level: row['level_score'] as int,
      },
      youTeach: youTeach == null ? null : _title(youTeach),
      youTeachLevel: youTeach == null
          ? null
          : SkillLevel.values.byName(youTeach['level'] as String),
    );
  }

  static ProfileSkillModel _profileSkill(Map<String, dynamic> skill) {
    final subject = SupabaseMySkillsRepository.subjectOf(skill);
    return ProfileSkillModel(
      title: subject.title,
      description: skill['lessons'] as String? ?? '',
      iconKey: subject.iconKey,
    );
  }

  @override
  Future<StudentPublicProfileModel> fetchStudentProfile(
    String studentId,
  ) async {
    final map = await _client.rpc<Map<String, dynamic>?>(
      'student_public_profile',
      params: {'p_student': studentId},
    );
    if (map == null) throw StateError('Student $studentId not available');
    return StudentPublicProfileModel(
      id: map['id'] as String,
      displayName: map['display_name'] as String? ?? map['username'] as String,
      username: map['username'] as String,
      stage: EducationStage.values.byName(map['stage'] as String),
      grade: map['grade'] as int,
      bio: map['bio'] as String,
      teaches: [for (final s in _skills(map['teaches'])) _profileSkill(s)],
      learns: [for (final s in _skills(map['learns'])) _profileSkill(s)],
      completedSessions: map['completed_sessions'] as int,
      points: map['points'] as int,
    );
  }
}

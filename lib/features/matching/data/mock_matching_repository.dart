import '../../auth/model/registration_model.dart';
import '../../auth/model/student_profile_model.dart';
import '../../skills/model/my_skill_model.dart';
import '../../moderation/data/mock_moderation_store.dart';
import '../model/match_details_model.dart';
import '../model/match_factor.dart';
import '../model/match_overview_model.dart';
import '../model/match_subject.dart';
import '../model/match_suggestion_model.dart';
import '../model/student_public_profile_model.dart';
import 'matching_repository.dart';
import 'mock_match_details.dart';
import 'mock_student_profiles.dart';

/// اقتراحات وهمية متنوعة حتى يُبنى التطابق الحقيقي. كلها من المرحلة
/// الثانوية والصفوف المجاورة لصف الحساب الوهمي (الثاني)، ومن الجنس نفسه.
/// النسب وأسباب الترشيح ثابتة بنفس التصميم، وتناسب مهارات الحساب الوهمي.
/// المحظورون في [moderationStore] لا يظهرون.
class MockMatchingRepository implements MatchingRepository {
  const MockMatchingRepository({
    this.delay = const Duration(milliseconds: 600),
    this.suggestions = defaultSuggestions,
    this.moderationStore,
  });

  final Duration delay;
  final MockModerationStore? moderationStore;

  /// المقترحون، أو قائمة فارغة لاختبار حالة «لا توجد تطابقات».
  final List<MatchSuggestionModel> suggestions;

  static const defaultSuggestions = [
    MatchSuggestionModel(
      id: 'mock-1',
      displayName: 'فهد العتيبي',
      username: 'fahad_design',
      gender: StudentGender.male,
      stage: EducationStage.secondary,
      grade: 2,
      teaches: ['التصميم', 'الخط العربي'],
      learns: ['برمجة Python'],
      isMutual: true,
      score: 96,
      rating: 4.9,
      completedExchanges: 12,
      teachLevel: SkillLevel.advanced,
      subjects: [MatchSubject.other],
      reasonTeach: 'Python',
      reasonLearn: 'التصميم',
    ),
    MatchSuggestionModel(
      id: 'mock-2',
      displayName: 'عبدالرحمن القحطاني',
      username: 'abdulrahman_eng',
      gender: StudentGender.male,
      stage: EducationStage.secondary,
      grade: 1,
      teaches: ['اللغة الإنجليزية', 'المحادثة'],
      learns: ['الرياضيات', 'المونتاج'],
      score: 69,
      rating: 4.7,
      completedExchanges: 6,
      teachLevel: SkillLevel.advanced,
      subjects: [MatchSubject.english],
      reasonLearn: 'المحادثة الإنجليزية',
    ),
    MatchSuggestionModel(
      id: 'mock-3',
      displayName: 'سلطان الحربي',
      username: 'sultan_robot',
      gender: StudentGender.male,
      stage: EducationStage.secondary,
      grade: 2,
      teaches: ['الروبوتات', 'العروض التفاعلية'],
      learns: ['الفيزياء'],
      isMutual: true,
      score: 92,
      rating: 4.8,
      completedExchanges: 9,
      teachLevel: SkillLevel.intermediate,
      subjects: [MatchSubject.computer],
      reasonTeach: 'الفيزياء',
      reasonLearn: 'الروبوتات',
    ),
    MatchSuggestionModel(
      id: 'mock-4',
      displayName: 'ياسر الدوسري',
      username: 'yasser_art',
      gender: StudentGender.male,
      stage: EducationStage.secondary,
      grade: 3,
      teaches: ['التصميم الجرافيكي'],
      learns: ['التصوير', 'صناعة الفيديو'],
      score: 68,
      rating: 4.6,
      completedExchanges: 4,
      teachLevel: SkillLevel.intermediate,
      subjects: [MatchSubject.other],
      reasonLearn: 'التصميم الجرافيكي',
    ),
    MatchSuggestionModel(
      id: 'mock-5',
      displayName: 'عمر الزهراني',
      username: 'omar_math',
      gender: StudentGender.male,
      stage: EducationStage.secondary,
      grade: 3,
      teaches: ['الرياضيات والجبر'],
      learns: ['الرسم الرقمي', 'العلوم'],
      score: 58,
      rating: 4.5,
      completedExchanges: 3,
      teachLevel: SkillLevel.advanced,
      subjects: [MatchSubject.math],
      reasonLearn: 'الرياضيات والجبر',
    ),
  ];

  List<MatchSuggestionModel> get _visible {
    final blocked = moderationStore?.blockedIds ?? const {};
    return [
      for (final s in suggestions)
        if (!blocked.contains(s.id)) s,
    ];
  }

  @override
  Stream<void> get changes =>
      moderationStore?.changes ?? const Stream<void>.empty();

  @override
  Future<MatchOverviewModel> fetchOverview() async {
    await Future<void>.delayed(delay);
    final visible = _visible;
    return MatchOverviewModel(
      opportunitiesCount: visible.length,
      suggestions: visible,
    );
  }

  @override
  Future<MatchDetailsModel> fetchMatchDetails(String studentId) async {
    await Future<void>.delayed(delay);
    final match = _visible.firstWhere((s) => s.id == studentId);
    final (skills, level, youTeach, youLevel) = mockMatchBreakdowns[studentId]!;
    return MatchDetailsModel(
      match: match,
      factorScores: {
        MatchFactor.skills: skills,
        MatchFactor.mutual: match.isMutual ? MatchFactor.mutual.weight : 0,
        MatchFactor.level: level,
      },
      youTeach: youTeach,
      youTeachLevel: youLevel,
    );
  }

  /// يبني الملف من بيانات المقترح نفسه حتى تتطابق المهارات في الصفحتين.
  @override
  Future<StudentPublicProfileModel> fetchStudentProfile(
    String studentId,
  ) async {
    await Future<void>.delayed(delay);
    final student = suggestions.firstWhere((s) => s.id == studentId);
    final (bio, sessions, points) = mockProfileExtras[studentId]!;
    return StudentPublicProfileModel(
      id: student.id,
      displayName: student.displayName,
      username: student.username,
      stage: student.stage,
      grade: student.grade,
      bio: bio,
      teaches: [for (final t in student.teaches) mockSkillDetails[t]!],
      learns: [for (final t in student.learns) mockSkillDetails[t]!],
      completedSessions: sessions,
      points: points,
    );
  }
}

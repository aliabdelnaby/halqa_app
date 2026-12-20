import '../../auth/model/registration_model.dart';
import '../../auth/model/student_profile_model.dart';
import '../model/match_overview_model.dart';
import '../model/match_suggestion_model.dart';
import '../model/student_public_profile_model.dart';
import 'matching_repository.dart';
import 'mock_student_profiles.dart';

/// اقتراحات وهمية متنوعة حتى يُبنى التطابق الحقيقي. كلها من المرحلة
/// الثانوية والصفوف المجاورة لصف الحساب الوهمي (الثاني)، ومن الجنس نفسه.
class MockMatchingRepository implements MatchingRepository {
  const MockMatchingRepository({
    this.delay = const Duration(milliseconds: 600),
  });

  final Duration delay;

  static const _suggestions = [
    MatchSuggestionModel(
      id: 'mock-1',
      displayName: 'فهد العتيبي',
      gender: StudentGender.male,
      stage: EducationStage.secondary,
      grade: 2,
      teaches: ['التصميم', 'الخط العربي'],
      learns: ['برمجة Python'],
      isMutual: true,
    ),
    MatchSuggestionModel(
      id: 'mock-2',
      displayName: 'عبدالرحمن القحطاني',
      gender: StudentGender.male,
      stage: EducationStage.secondary,
      grade: 1,
      teaches: ['اللغة الإنجليزية', 'المحادثة'],
      learns: ['الرياضيات', 'المونتاج'],
    ),
    MatchSuggestionModel(
      id: 'mock-3',
      displayName: 'سلطان الحربي',
      gender: StudentGender.male,
      stage: EducationStage.secondary,
      grade: 2,
      teaches: ['اللغات', 'العروض التفاعلية'],
      learns: ['العلوم'],
      isMutual: true,
    ),
    MatchSuggestionModel(
      id: 'mock-4',
      displayName: 'ياسر الدوسري',
      gender: StudentGender.male,
      stage: EducationStage.secondary,
      grade: 3,
      teaches: ['التصميم الجرافيكي'],
      learns: ['التصوير', 'صناعة الفيديو'],
    ),
    MatchSuggestionModel(
      id: 'mock-5',
      displayName: 'عمر الزهراني',
      gender: StudentGender.male,
      stage: EducationStage.secondary,
      grade: 3,
      teaches: ['الرياضيات والجبر'],
      learns: ['الرسم الرقمي', 'العلوم'],
    ),
  ];

  static final _overview = MatchOverviewModel(
    opportunitiesCount: _suggestions.length,
    suggestions: _suggestions,
  );

  @override
  Future<MatchOverviewModel> fetchOverview() async {
    await Future<void>.delayed(delay);
    return _overview;
  }

  /// يبني الملف من بيانات المقترح نفسه حتى تتطابق المهارات في الصفحتين.
  @override
  Future<StudentPublicProfileModel> fetchStudentProfile(
    String studentId,
  ) async {
    await Future<void>.delayed(delay);
    final student = _suggestions.firstWhere((s) => s.id == studentId);
    final (bio, sessions, points) = mockProfileExtras[studentId]!;
    return StudentPublicProfileModel(
      id: student.id,
      displayName: student.displayName,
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

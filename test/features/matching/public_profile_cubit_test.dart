import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/matching/data/mock_matching_repository.dart';
import 'package:halqa_app/features/matching/model/student_public_profile_model.dart';
import 'package:halqa_app/features/matching/viewmodel/public_profile_cubit.dart';

void main() {
  const repository = MockMatchingRepository(delay: Duration.zero);

  test('يحمّل ملف الطالب بنفس مهارات بطاقته في الاكتشاف', () async {
    final cubit = PublicProfileCubit(repository, 'mock-1');
    addTearDown(cubit.close);
    await cubit.load();

    final profile = cubit.state.profile!;
    expect(cubit.state.status, LoadStatus.success);
    expect(profile.displayName, 'فهد العتيبي');
    expect(profile.teaches.map((s) => s.title), ['التصميم', 'الخط العربي']);
    expect(profile.learns.map((s) => s.title), ['برمجة Python']);
    expect(profile.sharedSkillsCount, 2);
    expect(profile.completedSessions, 12);
    expect(profile.points, 340);
  });

  test('كل المقترحين لهم ملفات كاملة', () async {
    final overview = await repository.fetchOverview();
    for (final student in overview.suggestions) {
      final profile = await repository.fetchStudentProfile(student.id);
      expect(profile.teaches, hasLength(student.teaches.length));
      expect(profile.learns, hasLength(student.learns.length));
      expect(profile.bio, isNotEmpty);
    }
  });

  test('طالب غير موجود يعرض الخطأ', () async {
    final cubit = PublicProfileCubit(repository, 'missing');
    addTearDown(cubit.close);
    await cubit.load();
    expect(cubit.state.status, LoadStatus.failure);
  });

  test('الملف يُحوَّل إلى Map ويعود كما هو', () async {
    final profile = await repository.fetchStudentProfile('mock-3');
    expect(StudentPublicProfileModel.fromMap(profile.toMap()), profile);
  });
}

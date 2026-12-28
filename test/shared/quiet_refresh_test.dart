import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/skills/data/mock_my_skills_repository.dart';
import 'package:halqa_app/features/skills/model/my_skill_model.dart';
import 'package:halqa_app/features/skills/viewmodel/my_skills_cubit.dart';

/// مستودع يفشل عند الطلب، لاختبار السحب للتحديث بلا اتصال.
class _FlakySkills extends MockMySkillsRepository {
  _FlakySkills() : super(delay: Duration.zero);

  bool fail = false;

  @override
  Future<List<MySkillModel>> fetchMySkills() =>
      fail ? Future.error(Exception('offline')) : super.fetchMySkills();
}

void main() {
  test('السحب الفاشل يبقي البيانات ويرجع false', () async {
    final repo = _FlakySkills();
    final cubit = MySkillsCubit(repo);
    expect(await cubit.load(), isTrue);
    final skills = cubit.state.skills;

    repo.fail = true;
    expect(await cubit.load(quiet: true), isFalse);
    expect(cubit.state.status, LoadStatus.success);
    expect(cubit.state.skills, skills);

    // التحميل العادي الفاشل يعرض صفحة الخطأ كما كان.
    expect(await cubit.load(), isFalse);
    expect(cubit.state.status, LoadStatus.failure);
    await cubit.close();
  });

  test('السحب الناجح يحدّث البيانات', () async {
    final repo = _FlakySkills();
    final cubit = MySkillsCubit(repo);
    await cubit.load();
    expect(await cubit.load(quiet: true), isTrue);
    expect(cubit.state.status, LoadStatus.success);
    await cubit.close();
  });
}

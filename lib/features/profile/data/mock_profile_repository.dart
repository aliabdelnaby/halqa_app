import '../../auth/model/contact_target_model.dart';
import '../../auth/model/registration_model.dart';
import '../../auth/model/student_profile_model.dart';
import '../../requests/data/mock_exchange_store.dart';
import '../../skills/data/mock_my_skills_store.dart';
import '../../skills/model/my_skill_model.dart';
import '../model/student_account_model.dart';
import 'profile_repository.dart';

/// حساب وهمي بنفس بيانات التصميم، حتى يُربط Supabase. مع [store] يُحسب عدد
/// الطلبات الواردة من المخزن المشترك فينقص بعد الرد، ومع [skillsStore] تأتي
/// المهارات من «مهاراتي» فتتحدث بعد الإضافة والتعديل.
class MockProfileRepository implements ProfileRepository {
  const MockProfileRepository({
    this.delay = const Duration(milliseconds: 600),
    this.store,
    this.skillsStore,
  });

  final Duration delay;
  final MockExchangeStore? store;
  final MockMySkillsStore? skillsStore;

  static const _account = StudentAccountModel(
    displayName: 'خالد عبدالله الشهري',
    gender: StudentGender.male,
    stage: EducationStage.secondary,
    grade: 2,
    contact: ContactTargetModel(
      channel: ContactChannel.phone,
      destination: '+966501234890',
    ),
    isVerified: true,
    exchangesCount: 4,
    // مجموع سجل النقاط في إنجازاتي (4 تبادلات × 100).
    achievementPoints: 400,
    rating: 4.9,
    incomingRequestsCount: 2,
  );

  @override
  Future<StudentAccountModel> fetchCurrentAccount() async {
    await Future<void>.delayed(delay);
    // بلا مخزن مشترك نأخذ المهارات الأولى نفسها من مخزن جديد.
    final skills = skillsStore ?? MockMySkillsStore();
    return _account.copyWith(
      incomingRequestsCount: store?.pendingIncomingCount,
      teachSkills: skills.titlesOf(SkillKind.teach),
      learnSkills: skills.titlesOf(SkillKind.learn),
    );
  }
}

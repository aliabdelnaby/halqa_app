import 'dart:async';

import '../../auth/data/auth_repository.dart';
import '../../auth/model/contact_target_model.dart';
import '../../auth/model/registration_model.dart';
import '../../auth/model/student_profile_model.dart';
import '../../requests/data/mock_exchange_store.dart';
import '../../skills/data/mock_my_skills_store.dart';
import '../../skills/model/my_skill_model.dart';
import '../model/profile_edit_model.dart';
import '../model/student_account_model.dart';
import '../model/weekly_availability_model.dart';
import 'profile_repository.dart';

/// حساب وهمي بنفس بيانات التصميم، حتى يُربط Supabase. مع [store] يُحسب عدد
/// الطلبات الواردة من المخزن المشترك فينقص بعد الرد، ومع [skillsStore] تأتي
/// المهارات من «مهاراتي» فتتحدث بعد الإضافة والتعديل. تعديل الملف يبقى في
/// الذاكرة حتى يُغلق التطبيق.
class MockProfileRepository implements ProfileRepository {
  MockProfileRepository({
    this.delay = const Duration(milliseconds: 600),
    this.store,
    this.skillsStore,
  }) {
    // تعديل «مهاراتي» يغيّر مهارات الحساب، فيُطلق تغييراً مثل تعديل الملف.
    skillsStore?.changes.listen((_) => _changes.add(null));
    // واكتمال جلسة يزيد التبادلات والنقاط.
    store?.changes.listen((_) => _changes.add(null));
  }

  final Duration delay;
  final MockExchangeStore? store;
  final MockMySkillsStore? skillsStore;

  /// أسماء مستخدمين لطلاب آخرين (الزملاء الوهميون في التطابقات)، حتى تظهر
  /// رسالة «مستخدم مسبقًا».
  static const takenUsernames = {
    'fahad_design',
    'abdulrahman_eng',
    'sultan_robot',
    'yasser_art',
    'omar_math',
  };

  static const _account = StudentAccountModel(
    displayName: 'خالد عبدالله الشهري',
    username: 'khaled_sh',
    gender: StudentGender.male,
    stage: EducationStage.secondary,
    grade: 2,
    contact: ContactTargetModel(
      channel: ContactChannel.email,
      destination: 'khaled.sh@example.com',
    ),
    schoolName: 'ثانوية النخبة',
    bio: 'أحب البرمجة وتبسيط الرياضيات، وأسعى لتبادل المعرفة ومساعدة زملائي.',
    isVerified: true,
    exchangesCount: 4,
    // مجموع سجل النقاط في إنجازاتي (4 تبادلات × 100).
    achievementPoints: 400,
    rating: 4.9,
    incomingRequestsCount: 2,
  );

  ProfileEditModel _profile = ProfileEditModel.fromAccount(_account);

  /// بلا أوقات في البداية، فتظهر خطوة الأوقات ناقصة كما في التصميم.
  WeeklyAvailabilityModel _availability = const WeeklyAvailabilityModel();
  final _changes = StreamController<void>.broadcast();

  @override
  Stream<void> get changes => _changes.stream;

  @override
  Future<StudentAccountModel> fetchCurrentAccount() async {
    await Future<void>.delayed(delay);
    // بلا مخزن مشترك نأخذ المهارات الأولى نفسها من مخزن جديد.
    final skills = skillsStore ?? MockMySkillsStore();
    final completed = store?.completedExchanges ?? const [];
    return _account
        .withProfile(_profile)
        .copyWith(
          // كل تبادل يكتمل بالتقييم يضيف تبادلاً و100 نقطة كسجل الإنجازات.
          exchangesCount: _account.exchangesCount + completed.length,
          achievementPoints:
              _account.achievementPoints +
              completed.fold(0, (sum, e) => sum + e.points),
          incomingRequestsCount: store?.pendingIncomingCount,
          teachSkills: skills.titlesOf(SkillKind.teach),
          learnSkills: skills.titlesOf(SkillKind.learn),
        );
  }

  @override
  Future<void> updateProfile(ProfileEditModel profile) async {
    await Future<void>.delayed(delay);
    if (takenUsernames.contains(profile.username.toLowerCase())) {
      throw const UsernameTakenException();
    }
    _profile = profile;
    _changes.add(null);
  }

  @override
  Future<WeeklyAvailabilityModel> fetchAvailability() async {
    await Future<void>.delayed(delay);
    return _availability;
  }

  /// بلا تأخير حتى يبقى الاختيار سريعاً، ولا يُطلق تغييراً لأن الحساب لا
  /// يعرض الأوقات.
  @override
  Future<void> updateAvailability(WeeklyAvailabilityModel availability) async {
    _availability = availability;
  }
}

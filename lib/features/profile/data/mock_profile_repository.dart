import '../../auth/model/contact_target_model.dart';
import '../../auth/model/registration_model.dart';
import '../../auth/model/student_profile_model.dart';
import '../../requests/data/mock_exchange_store.dart';
import '../model/student_account_model.dart';
import 'profile_repository.dart';

/// حساب وهمي بنفس بيانات التصميم، حتى يُربط Supabase. مع [store] يُحسب عدد
/// الطلبات الواردة من المخزن المشترك فينقص بعد الرد.
class MockProfileRepository implements ProfileRepository {
  const MockProfileRepository({
    this.delay = const Duration(milliseconds: 600),
    this.store,
  });

  final Duration delay;
  final MockExchangeStore? store;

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
    achievementPoints: 420,
    rating: 4.9,
    incomingRequestsCount: 2,
    teachSkills: ['العلوم', 'برمجة Python'],
    learnSkills: ['التصميم', 'اللغات'],
  );

  @override
  Future<StudentAccountModel> fetchCurrentAccount() async {
    await Future<void>.delayed(delay);
    return switch (store) {
      final s? => _account.copyWith(
        incomingRequestsCount: s.pendingIncomingCount,
      ),
      null => _account,
    };
  }
}

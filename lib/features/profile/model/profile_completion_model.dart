import 'package:equatable/equatable.dart';

import 'student_account_model.dart';
import 'weekly_availability_model.dart';

/// خطوات إكمال الملف بترتيب العرض، ولكل خطوة 20% من النسبة.
enum ProfileCompletionStep {
  basicInfo,
  bio,
  teachSkills,
  learnSkills,
  availableTimes,
}

/// ما اكتمل من الملف، محسوباً من الحساب والأوقات دون تخزين منفصل.
class ProfileCompletionModel extends Equatable {
  const ProfileCompletionModel({
    required this.account,
    required this.availability,
  });

  final StudentAccountModel account;
  final WeeklyAvailabilityModel availability;

  /// البيانات الأساسية مكتملة دائماً لأن الاسم واسم المستخدم إلزاميان.
  bool isDone(ProfileCompletionStep step) => switch (step) {
    ProfileCompletionStep.basicInfo => true,
    ProfileCompletionStep.bio => (account.bio ?? '').trim().isNotEmpty,
    ProfileCompletionStep.teachSkills => account.teachSkills.isNotEmpty,
    ProfileCompletionStep.learnSkills => account.learnSkills.isNotEmpty,
    ProfileCompletionStep.availableTimes => !availability.isEmpty,
  };

  int get percent =>
      100 *
      ProfileCompletionStep.values.where(isDone).length ~/
      ProfileCompletionStep.values.length;

  bool get isComplete => percent == 100;

  @override
  List<Object?> get props => [account, availability];
}

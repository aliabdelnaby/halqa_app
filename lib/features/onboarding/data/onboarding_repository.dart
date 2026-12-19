/// واجهة حفظ «شاهد المستخدم صفحات الترحيب»، حتى لا تظهر له مرة أخرى.
abstract interface class OnboardingRepository {
  bool hasSeenOnboarding();
  Future<void> markOnboardingSeen();
}

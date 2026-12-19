import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/onboarding_repository.dart';

/// يحفظ رقم صفحة الترحيب الظاهرة حالياً (يبدأ من 0).
class OnboardingCubit extends Cubit<int> {
  OnboardingCubit(this._repository, {required this.pageCount}) : super(0);

  final OnboardingRepository _repository;
  final int pageCount;

  /// الصفحة الأخيرة يتغيّر فيها نص الزر الرئيسي إلى «ابدأ الآن».
  bool get isLastPage => state == pageCount - 1;

  void pageChanged(int index) => emit(index);

  /// يُستدعى عند الخروج من الترحيب بأي زر (ابدأ، تخطي، تسجيل الدخول)،
  /// حتى لا يظهر الترحيب في الفتح التالي.
  Future<void> complete() => _repository.markOnboardingSeen();
}

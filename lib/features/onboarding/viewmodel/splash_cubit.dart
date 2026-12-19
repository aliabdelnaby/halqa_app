import 'package:flutter_bloc/flutter_bloc.dart';

/// يدير مدة شاشة البداية. الحالة true تعني «انتهى الوقت، انتقل للترحيب».
class SplashCubit extends Cubit<bool> {
  SplashCubit() : super(false);

  /// مدة ظهور شاشة البداية (قرار المنتج: ثانيتان ونصف).
  static const Duration duration = Duration(milliseconds: 2500);

  Future<void> start() async {
    await Future<void>.delayed(duration);
    // قد تُغلق الشاشة قبل انتهاء الوقت.
    if (!isClosed) emit(true);
  }
}

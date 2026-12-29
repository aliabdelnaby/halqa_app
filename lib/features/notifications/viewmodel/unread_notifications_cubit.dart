import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/notifications_repository.dart';

/// نقطة الجرس: true ما دام هناك إشعار غير مقروء. واحد فوق التبويبات تقرؤه
/// رؤوسها الخمسة، ويتابع الإشعارات لحظياً.
class UnreadNotificationsCubit extends Cubit<bool> {
  UnreadNotificationsCubit(NotificationsRepository repository) : super(false) {
    _subscription = repository.watchHasUnread().listen(
      emit,
      // بلا إنترنت تختفي النقطة بدل أن تظهر خطأً، ولا تُعاد المحاولة هنا.
      onError: (_) => emit(false),
    );
  }

  late final StreamSubscription<bool> _subscription;

  @override
  Future<void> close() async {
    await _subscription.cancel();
    return super.close();
  }
}

import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/notifications_repository.dart';
import '../model/notifications_signal_model.dart';

/// نقطة الجرس: true ما دام هناك إشعار غير مقروء. واحد فوق التبويبات تقرؤه
/// رؤوسها الخمسة، ويتابع الإشعارات لحظياً.
class UnreadNotificationsCubit extends Cubit<bool> {
  /// [onArrival] يُستدعى عند وصول إشعار جديد بعد الفتح (لا عند أول قيمة)،
  /// لأن كل إشعار يعني تغيّراً في الطلبات أو الجلسات أو النقاط، فيُعاد تحميل
  /// الحساب وعدّاداته دون سحب للتحديث.
  UnreadNotificationsCubit(
    NotificationsRepository repository, {
    void Function()? onArrival,
  }) : super(false) {
    _subscription = repository.watchSignal().listen(
      (signal) => _onSignal(signal, onArrival),
      // بلا إنترنت تختفي النقطة بدل أن تظهر خطأً، ولا تُعاد المحاولة هنا.
      onError: (_) => emit(false),
    );
  }

  late final StreamSubscription<NotificationsSignalModel> _subscription;

  /// أحدث إشعار رأيناه، وقبل أول قيمة لا نعرفه بعد.
  String? _latestId;
  bool _started = false;

  void _onSignal(NotificationsSignalModel signal, void Function()? onArrival) {
    final arrived =
        _started && signal.latestId != null && signal.latestId != _latestId;
    _started = true;
    _latestId = signal.latestId;
    emit(signal.hasUnread);
    if (arrived) onArrival?.call();
  }

  @override
  Future<void> close() async {
    await _subscription.cancel();
    return super.close();
  }
}

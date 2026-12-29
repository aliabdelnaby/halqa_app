import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/notifications_repository.dart';
import '../model/notifications_signal_model.dart';

/// نقطة الجرس: true ما دام هناك إشعار غير مقروء. واحد فوق التبويبات تقرؤه
/// رؤوسها الخمسة، ويتابع الإشعارات لحظياً.
class UnreadNotificationsCubit extends Cubit<bool> {
  UnreadNotificationsCubit(NotificationsRepository repository) : super(false) {
    _subscription = repository.watchSignal().listen(
      _onSignal,
      // بلا إنترنت تختفي النقطة بدل أن تظهر خطأً، ولا تُعاد المحاولة هنا.
      onError: (_) => emit(false),
    );
  }

  late final StreamSubscription<NotificationsSignalModel> _subscription;
  final _arrivals = StreamController<void>.broadcast();

  /// وصول إشعار جديد بعد الفتح (لا أول قيمة ولا القراءة). كل إشعار يعني
  /// تغيّراً في الطلبات أو الجلسات أو النقاط، فتعيد الصفحات المفتوحة
  /// التحميل بلا سحب (`NotificationArrivalListener`).
  Stream<void> get arrivals => _arrivals.stream;

  /// أحدث إشعار رأيناه، وقبل أول قيمة لا نعرفه بعد.
  String? _latestId;
  bool _started = false;

  void _onSignal(NotificationsSignalModel signal) {
    final arrived =
        _started && signal.latestId != null && signal.latestId != _latestId;
    _started = true;
    _latestId = signal.latestId;
    emit(signal.hasUnread);
    if (arrived) _arrivals.add(null);
  }

  @override
  Future<void> close() async {
    await _subscription.cancel();
    await _arrivals.close();
    return super.close();
  }
}

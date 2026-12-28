import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/notifications_repository.dart';
import '../model/notification_model.dart';
import 'notifications_state.dart';

/// قائمة الإشعارات، وتعليمها مقروءة واحداً واحداً أو كلها.
class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit(this._repository, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now,
      super(NotificationsState());

  final NotificationsRepository _repository;
  final DateTime Function() _clock;

  /// [quiet] للسحب للتحديث: تبقى البيانات الظاهرة، وعند الفشل لا تُستبدل بصفحة
  /// الخطأ بل يرجع false لتعرض الشاشة رسالة.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    if (!keep) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final items = await _repository.fetchNotifications();
      if (!isClosed) {
        emit(
          state.copyWith(
            status: LoadStatus.success,
            notifications: items,
            now: _clock(),
          ),
        );
      }
      return true;
    } catch (_) {
      if (!isClosed && !keep) emit(state.copyWith(status: LoadStatus.failure));
      return false;
    }
  }

  /// يُعلَّم فوراً في الواجهة لأن الطالب ينتقل بعده، ولا يُعاد عند الفشل:
  /// يبقى غير مقروء في المصدر ويظهر كذلك عند التحميل التالي.
  Future<void> markRead(String id) async {
    final target = state.notifications.where((n) => n.id == id).firstOrNull;
    if (target == null || target.isRead) return;
    emit(state.copyWith(notifications: _marked((n) => n.id == id)));
    try {
      await _repository.markRead(id);
    } catch (_) {}
  }

  /// يرجع false إن فشل الحفظ، فتُعاد الحالة السابقة وتعرض الشاشة رسالة.
  Future<bool> markAllRead() async {
    if (!state.hasUnread) return true;
    final previous = state.notifications;
    emit(state.copyWith(notifications: _marked((_) => true)));
    try {
      await _repository.markAllRead();
      return true;
    } catch (_) {
      if (!isClosed) emit(state.copyWith(notifications: previous));
      return false;
    }
  }

  List<NotificationModel> _marked(bool Function(NotificationModel) test) => [
    for (final n in state.notifications) test(n) ? n.copyWith(isRead: true) : n,
  ];
}

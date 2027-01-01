import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../../../core/utils/paged_items.dart';
import '../data/notifications_repository.dart';
import '../model/notification_model.dart';
import 'notifications_state.dart';

/// قائمة الإشعارات على صفحات، وتعليمها مقروءة واحداً واحداً أو كلها.
class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit(this._repository, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now,
      super(NotificationsState());

  final NotificationsRepository _repository;
  final DateTime Function() _clock;

  /// يزيد مع كل إعادة تحميل، فتُهمل صفحة تالية طُلبت قبلها.
  int _generation = 0;

  /// [quiet] للسحب للتحديث: تبقى البيانات الظاهرة بكل ما حُمِّل منها، وعند
  /// الفشل لا تُستبدل بصفحة الخطأ بل يرجع false لتعرض الشاشة رسالة.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    final generation = ++_generation;
    if (!keep) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final page = await _repository.fetchNotifications(
        limit: keep ? state.page.reloadLimit : PageResult.size,
      );
      if (!isClosed && generation == _generation) {
        emit(
          state.copyWith(
            status: LoadStatus.success,
            page: PagedItems.of(page),
            now: _clock(),
          ),
        );
      }
      return true;
    } catch (_) {
      if (!isClosed && !keep && generation == _generation) {
        emit(state.copyWith(status: LoadStatus.failure));
      }
      return false;
    }
  }

  Future<void> loadMore() async {
    final page = state.page;
    if (!page.hasMore || page.loadingMore) return;
    final generation = _generation;
    emit(state.copyWith(page: page.startedMore));
    try {
      final next = await _repository.fetchNotifications(
        offset: page.items.length,
      );
      if (isClosed || generation != _generation) return;
      emit(state.copyWith(page: state.page.appended(next, (n) => n.id)));
    } catch (_) {
      if (!isClosed && generation == _generation) {
        emit(state.copyWith(page: state.page.failed));
      }
    }
  }

  void _set(List<NotificationModel> items) =>
      emit(state.copyWith(page: state.page.withItems(items)));

  /// يُعلَّم فوراً في الواجهة لأن الطالب ينتقل بعده، ولا يُعاد عند الفشل:
  /// يبقى غير مقروء في المصدر ويظهر كذلك عند التحميل التالي.
  Future<void> markRead(String id) async {
    final target = state.notifications.where((n) => n.id == id).firstOrNull;
    if (target == null || target.isRead) return;
    _set(_marked((n) => n.id == id));
    try {
      await _repository.markRead(id);
    } catch (_) {}
  }

  /// يقرأ الكل في المصدر، حتى ما لم يُحمَّل بعد. يرجع false إن فشل الحفظ،
  /// فتُعاد الحالة السابقة وتعرض الشاشة رسالة.
  Future<bool> markAllRead() async {
    if (!state.hasUnread) return true;
    final previous = state.notifications;
    _set(_marked((_) => true));
    try {
      await _repository.markAllRead();
      return true;
    } catch (_) {
      if (!isClosed) _set(previous);
      return false;
    }
  }

  List<NotificationModel> _marked(bool Function(NotificationModel) test) => [
    for (final n in state.notifications) test(n) ? n.copyWith(isRead: true) : n,
  ];
}

import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../../../core/utils/paged_items.dart';
import '../model/admin_alert_model.dart';

/// حالة «التنبيهات» عند المدير.
class AdminAlertsState extends Equatable {
  const AdminAlertsState({
    this.status = LoadStatus.loading,
    this.page = const PagedItems(),
  });

  final LoadStatus status;

  /// الأحدث أولاً، صفحةً بعد صفحة.
  final PagedItems<AdminAlertModel> page;

  List<AdminAlertModel> get alerts => page.items;

  bool get hasUnread => alerts.any((a) => !a.isRead);

  AdminAlertsState copyWith({
    LoadStatus? status,
    PagedItems<AdminAlertModel>? page,
  }) =>
      AdminAlertsState(status: status ?? this.status, page: page ?? this.page);

  @override
  List<Object?> get props => [status, page];
}

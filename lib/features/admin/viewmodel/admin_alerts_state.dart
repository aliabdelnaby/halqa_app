import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/admin_alert_model.dart';

/// حالة «التنبيهات» عند المدير.
class AdminAlertsState extends Equatable {
  const AdminAlertsState({
    this.status = LoadStatus.loading,
    this.alerts = const [],
  });

  final LoadStatus status;

  /// الأحدث أولاً.
  final List<AdminAlertModel> alerts;

  bool get hasUnread => alerts.any((a) => !a.isRead);

  AdminAlertsState copyWith({
    LoadStatus? status,
    List<AdminAlertModel>? alerts,
  }) => AdminAlertsState(
    status: status ?? this.status,
    alerts: alerts ?? this.alerts,
  );

  @override
  List<Object?> get props => [status, alerts];
}

import '../model/admin_alert_model.dart';

/// تنبيهات وهمية للعرض والاختبار: ثلاثة غير مقروءة وثلاثة مقروءة، بطلاب
/// `MockAdminData.students` وبلاغاته.
List<AdminAlertModel> mockAdminAlerts(DateTime now) => [
  AdminAlertModel(
    id: 'alert-1',
    type: AdminAlertType.reportBeforeSession,
    value: 5,
    createdAt: now.subtract(const Duration(minutes: 12)),
    studentId: 'student-9',
    username: 'majed_99',
    targetId: 'session-3',
  ),
  AdminAlertModel(
    id: 'alert-2',
    type: AdminAlertType.manyReports,
    value: 3,
    createdAt: now.subtract(const Duration(hours: 2)),
    studentId: 'student-9',
    username: 'majed_99',
  ),
  AdminAlertModel(
    id: 'alert-3',
    type: AdminAlertType.staleReport,
    value: 52,
    createdAt: now.subtract(const Duration(hours: 4)),
    targetId: 'report-2',
  ),
  AdminAlertModel(
    id: 'alert-4',
    type: AdminAlertType.repeatedNoShows,
    value: 2,
    createdAt: now.subtract(const Duration(days: 1, hours: 3)),
    studentId: 'student-21',
    username: 'saad_m',
    isRead: true,
  ),
  AdminAlertModel(
    id: 'alert-5',
    type: AdminAlertType.contactAttempts,
    value: 3,
    createdAt: now.subtract(const Duration(days: 2)),
    studentId: 'student-12',
    username: 'faisal_d',
    isRead: true,
  ),
  AdminAlertModel(
    id: 'alert-6',
    type: AdminAlertType.lateCancellations,
    value: 2,
    createdAt: now.subtract(const Duration(days: 5)),
    studentId: 'student-1',
    username: 'khaled_s',
    isRead: true,
  ),
];

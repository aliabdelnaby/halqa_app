import 'package:equatable/equatable.dart';

/// أنواع تنبيهات المدير، بأسمائها في `admin_alerts.type`. كلها عن طالب إلا
/// [staleReport] و[staleSupport] (بلاغ أو طلب دعم بلا رد).
enum AdminAlertType {
  manyReports,
  reportBeforeSession,
  repeatOffender,
  repeatedNoShows,
  manyBlocks,
  manyRejections,
  contactAttempts,
  lowRatings,
  repeatedScreenshots,
  lateCancellations,
  staleReport,
  staleSupport,
}

/// تنبيه للمدير كتبه الخادم حين بلغ طالب حداً في `app_settings`، أو بقي
/// بلاغ أو طلب دعم بلا رد. [value] الرقم الذي بلغه (عدد أو ساعات).
class AdminAlertModel extends Equatable {
  const AdminAlertModel({
    required this.id,
    required this.type,
    required this.value,
    required this.createdAt,
    this.studentId,
    this.username,
    this.targetId,
    this.isRead = false,
  });

  factory AdminAlertModel.fromMap(Map<String, dynamic> map) => AdminAlertModel(
    id: map['id'] as String,
    type: AdminAlertType.values.byName(map['type'] as String),
    value: (map['value'] as num?)?.toInt() ?? 0,
    createdAt: DateTime.parse(map['created_at'] as String).toLocal(),
    studentId: map['student_id'] as String?,
    username: map['username'] as String?,
    targetId: map['target_id'] as String?,
    isRead: map['is_read'] as bool? ?? false,
  );

  final String id;
  final AdminAlertType type;
  final int value;
  final DateTime createdAt;

  /// الطالب المعني، وnull لتنبيه البلاغ أو طلب الدعم المتأخر أو لحساب محذوف.
  final String? studentId;
  final String? username;

  /// الجلسة أو البلاغ أو طلب الدعم حسب النوع.
  final String? targetId;
  final bool isRead;

  AdminAlertModel markRead() => AdminAlertModel(
    id: id,
    type: type,
    value: value,
    createdAt: createdAt,
    studentId: studentId,
    username: username,
    targetId: targetId,
    isRead: true,
  );

  @override
  List<Object?> get props => [
    id,
    type,
    value,
    createdAt,
    studentId,
    username,
    targetId,
    isRead,
  ];
}

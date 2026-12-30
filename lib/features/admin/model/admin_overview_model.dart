import 'package:equatable/equatable.dart';

/// أرقام رئيسية المدير: الطلاب والجلسات والطلبات وما ينتظر المراجعة.
/// الطلاب = من أكمل التسجيل.
class AdminOverviewModel extends Equatable {
  const AdminOverviewModel({
    this.students = 0,
    this.maleStudents = 0,
    this.femaleStudents = 0,
    this.newStudentsWeek = 0,
    this.suspendedStudents = 0,
    this.pendingRequests = 0,
    this.upcomingSessions = 0,
    this.completedSessions = 0,
    this.openReports = 0,
    this.openSupport = 0,
  });

  factory AdminOverviewModel.fromMap(Map<String, dynamic> map) {
    int n(String key) => (map[key] as num?)?.toInt() ?? 0;
    return AdminOverviewModel(
      students: n('students'),
      maleStudents: n('male_students'),
      femaleStudents: n('female_students'),
      newStudentsWeek: n('new_students_week'),
      suspendedStudents: n('suspended_students'),
      pendingRequests: n('pending_requests'),
      upcomingSessions: n('upcoming_sessions'),
      completedSessions: n('completed_sessions'),
      openReports: n('open_reports'),
      openSupport: n('open_support'),
    );
  }

  final int students;
  final int maleStudents;
  final int femaleStudents;

  /// سجّلوا خلال آخر 7 أيام.
  final int newStudentsWeek;
  final int suspendedStudents;

  /// طلبات تبادل تنتظر الرد وموعدها لم يفت.
  final int pendingRequests;
  final int upcomingSessions;
  final int completedSessions;
  final int openReports;

  /// طلبات «تواصل مع فريق الدعم» قيد المراجعة.
  final int openSupport;

  /// ما ينتظر المدير: البلاغات وطلبات الدعم المفتوحة.
  int get awaitingReview => openReports + openSupport;

  Map<String, dynamic> toMap() => {
    'students': students,
    'male_students': maleStudents,
    'female_students': femaleStudents,
    'new_students_week': newStudentsWeek,
    'suspended_students': suspendedStudents,
    'pending_requests': pendingRequests,
    'upcoming_sessions': upcomingSessions,
    'completed_sessions': completedSessions,
    'open_reports': openReports,
    'open_support': openSupport,
  };

  @override
  List<Object?> get props => [
    students,
    maleStudents,
    femaleStudents,
    newStudentsWeek,
    suspendedStudents,
    pendingRequests,
    upcomingSessions,
    completedSessions,
    openReports,
    openSupport,
  ];
}

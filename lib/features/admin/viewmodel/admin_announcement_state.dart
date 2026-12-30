import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/admin_announcement_model.dart';

/// حالة «إرسال إعلان»: الفئة المختارة، وعدد من سيصلهم (null أثناء الحساب أو
/// عند فشله)، والإرسال الجاري، وسجل الإعلانات السابقة.
class AdminAnnouncementState extends Equatable {
  const AdminAnnouncementState({
    this.audience = const AdminAudience(),
    this.audienceCount,
    this.countFailed = false,
    this.isSending = false,
    this.logStatus = LoadStatus.loading,
    this.log = const [],
  });

  final AdminAudience audience;
  final int? audienceCount;
  final bool countFailed;
  final bool isSending;
  final LoadStatus logStatus;

  /// الأحدث أولاً.
  final List<AdminAnnouncementRecord> log;

  AdminAnnouncementState copyWith({
    AdminAudience? audience,
    int? Function()? audienceCount,
    bool? countFailed,
    bool? isSending,
    LoadStatus? logStatus,
    List<AdminAnnouncementRecord>? log,
  }) => AdminAnnouncementState(
    audience: audience ?? this.audience,
    audienceCount: audienceCount != null ? audienceCount() : this.audienceCount,
    countFailed: countFailed ?? this.countFailed,
    isSending: isSending ?? this.isSending,
    logStatus: logStatus ?? this.logStatus,
    log: log ?? this.log,
  );

  @override
  List<Object?> get props => [
    audience,
    audienceCount,
    countFailed,
    isSending,
    logStatus,
    log,
  ];
}

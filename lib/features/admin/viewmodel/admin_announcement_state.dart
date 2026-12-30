import 'package:equatable/equatable.dart';

import '../model/admin_announcement_model.dart';

/// حالة «إرسال إعلان»: الفئة المختارة، وعدد من سيصلهم (null أثناء الحساب أو
/// عند فشله)، والإرسال الجاري.
class AdminAnnouncementState extends Equatable {
  const AdminAnnouncementState({
    this.audience = const AdminAudience(),
    this.audienceCount,
    this.countFailed = false,
    this.isSending = false,
  });

  final AdminAudience audience;
  final int? audienceCount;
  final bool countFailed;
  final bool isSending;

  AdminAnnouncementState copyWith({
    AdminAudience? audience,
    int? Function()? audienceCount,
    bool? countFailed,
    bool? isSending,
  }) => AdminAnnouncementState(
    audience: audience ?? this.audience,
    audienceCount: audienceCount != null ? audienceCount() : this.audienceCount,
    countFailed: countFailed ?? this.countFailed,
    isSending: isSending ?? this.isSending,
  );

  @override
  List<Object?> get props => [audience, audienceCount, countFailed, isSending];
}

import 'package:equatable/equatable.dart';

import 'admin_subject_model.dart';

/// مدد الاحتفاظ التي يعدّلها المدير، بمفاتيحها في جدول `app_settings`.
enum AdminRetention {
  chat('chat_retention_days'),
  attachments('attachment_retention_days'),
  closedReports('report_retention_days_after_close');

  const AdminRetention(this.key);

  final String key;

  /// الحدود نفسها في `admin_set_retention`.
  static const int minDays = 1;
  static const int maxDays = 3650;
}

/// تبويب الإعدادات: المواد كلها بترتيبها، ومدد الاحتفاظ بالأيام، وحساب المدير.
class AdminSettingsModel extends Equatable {
  const AdminSettingsModel({
    required this.subjects,
    required this.retention,
    required this.adminName,
    this.adminEmail,
  });

  final List<AdminSubjectModel> subjects;
  final Map<AdminRetention, int> retention;
  final String adminName;
  final String? adminEmail;

  AdminSettingsModel copyWith({
    List<AdminSubjectModel>? subjects,
    Map<AdminRetention, int>? retention,
  }) => AdminSettingsModel(
    subjects: subjects ?? this.subjects,
    retention: retention ?? this.retention,
    adminName: adminName,
    adminEmail: adminEmail,
  );

  @override
  List<Object?> get props => [subjects, retention, adminName, adminEmail];
}

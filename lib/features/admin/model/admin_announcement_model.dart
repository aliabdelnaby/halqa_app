import 'package:equatable/equatable.dart';

import '../../auth/model/registration_model.dart';
import '../../auth/model/student_profile_model.dart';

/// الفئة التي يصلها الإعلان. null في الجنس أو المرحلة = الكل. الموقوفون ومن
/// لم يكمل التسجيل لا يصلهم شيء.
class AdminAudience extends Equatable {
  const AdminAudience({this.gender, this.stage});

  final StudentGender? gender;
  final EducationStage? stage;

  /// معاملات `admin_announcement_audience` و`admin_send_announcement`.
  Map<String, dynamic> toParams() => {
    'p_gender': gender?.name,
    'p_stage': stage?.name,
  };

  @override
  List<Object?> get props => [gender, stage];
}

/// إعلان المدير: عنوان ونص كما كتبهما، يصلان إشعاراً داخل التطبيق.
class AdminAnnouncementDraft extends Equatable {
  const AdminAnnouncementDraft({
    required this.title,
    required this.body,
    required this.audience,
  });

  /// كقيود `admin_send_announcement`.
  static const int maxTitleLength = 60;
  static const int maxBodyLength = 300;

  final String title;
  final String body;
  final AdminAudience audience;

  @override
  List<Object?> get props => [title, body, audience];
}

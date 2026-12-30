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

/// إعلان مرسل في سجل المدير: نصه وفئته وعدد من وصلهم ووقته.
class AdminAnnouncementRecord extends Equatable {
  const AdminAnnouncementRecord({
    required this.id,
    required this.title,
    required this.body,
    required this.audience,
    required this.recipients,
    required this.sentAt,
  });

  /// من صف `admin_announcement_log`.
  factory AdminAnnouncementRecord.fromMap(Map<String, dynamic> map) {
    final gender = map['gender'] as String?;
    final stage = map['stage'] as String?;
    return AdminAnnouncementRecord(
      id: map['id'] as String,
      title: map['title'] as String? ?? '',
      body: map['body'] as String? ?? '',
      audience: AdminAudience(
        gender: gender == null ? null : StudentGender.values.byName(gender),
        stage: stage == null ? null : EducationStage.values.byName(stage),
      ),
      recipients: map['recipients'] as int? ?? 0,
      sentAt: DateTime.parse(map['created_at'] as String).toLocal(),
    );
  }

  final String id;
  final String title;
  final String body;
  final AdminAudience audience;
  final int recipients;
  final DateTime sentAt;

  @override
  List<Object?> get props => [id, title, body, audience, recipients, sentAt];
}

import 'package:equatable/equatable.dart';

import '../../auth/model/contact_target_model.dart';
import '../../auth/model/registration_model.dart';
import '../../auth/model/student_profile_model.dart';
import 'profile_edit_model.dart';

/// بيانات حساب الطالب الحالي كما تعرضها الرئيسية وحسابي والإعدادات.
/// الجنس ووسيلة التواصل للاستخدام الداخلي ولا يظهران في الملف العام.
class StudentAccountModel extends Equatable {
  const StudentAccountModel({
    required this.displayName,
    required this.username,
    required this.gender,
    required this.stage,
    required this.grade,
    required this.contact,
    this.schoolName,
    this.bio,
    this.isVerified = false,
    this.exchangesCount = 0,
    this.achievementPoints = 0,
    this.rating,
    this.incomingRequestsCount = 0,
    this.teachSkills = const [],
    this.learnSkills = const [],
  });

  factory StudentAccountModel.fromMap(Map<String, dynamic> map) =>
      StudentAccountModel(
        displayName: map['display_name'] as String,
        username: map['username'] as String,
        gender: StudentGender.values.byName(map['gender'] as String),
        stage: EducationStage.values.byName(map['stage'] as String),
        grade: map['grade'] as int,
        contact: ContactTargetModel(
          channel: ContactChannel.values.byName(
            map['contact_channel'] as String,
          ),
          destination: map['contact'] as String,
        ),
        schoolName: map['school_name'] as String?,
        bio: map['bio'] as String?,
        isVerified: map['is_verified'] as bool? ?? false,
        exchangesCount: map['exchanges_count'] as int? ?? 0,
        achievementPoints: map['achievement_points'] as int? ?? 0,
        rating: (map['rating'] as num?)?.toDouble(),
        incomingRequestsCount: map['incoming_requests_count'] as int? ?? 0,
        teachSkills: List<String>.from(map['teach_skills'] as List? ?? []),
        learnSkills: List<String>.from(map['learn_skills'] as List? ?? []),
      );

  final String displayName;
  final String username;
  final StudentGender gender;
  final EducationStage stage;
  final int grade;
  final ContactTargetModel contact;
  final String? schoolName;

  /// نبذة قصيرة تظهر في الملف العام، بلا قيمة إن لم يكتبها.
  final String? bio;
  final bool isVerified;
  final int exchangesCount;
  final int achievementPoints;

  /// بلا قيمة قبل أول تقييم.
  final double? rating;
  final int incomingRequestsCount;

  /// المهارات التي يستطيع تعليمها، والتي يريد تعلمها.
  final List<String> teachSkills;
  final List<String> learnSkills;

  /// نسخة بعدد طلبات واردة أو مهارات محدّثة (بعد الرد على طلب أو تعديل مهاراتي).
  StudentAccountModel copyWith({
    int? exchangesCount,
    int? achievementPoints,
    int? incomingRequestsCount,
    List<String>? teachSkills,
    List<String>? learnSkills,
  }) => StudentAccountModel(
    displayName: displayName,
    username: username,
    gender: gender,
    stage: stage,
    grade: grade,
    contact: contact,
    schoolName: schoolName,
    bio: bio,
    isVerified: isVerified,
    exchangesCount: exchangesCount ?? this.exchangesCount,
    achievementPoints: achievementPoints ?? this.achievementPoints,
    rating: rating,
    incomingRequestsCount: incomingRequestsCount ?? this.incomingRequestsCount,
    teachSkills: teachSkills ?? this.teachSkills,
    learnSkills: learnSkills ?? this.learnSkills,
  );

  /// نسخة بالبيانات العامة بعد «تعديل الملف الشخصي».
  StudentAccountModel withProfile(ProfileEditModel profile) =>
      StudentAccountModel(
        displayName: profile.displayName,
        username: profile.username,
        gender: gender,
        stage: stage,
        grade: grade,
        contact: contact,
        schoolName: profile.schoolName.isEmpty ? null : profile.schoolName,
        bio: profile.bio.isEmpty ? null : profile.bio,
        isVerified: isVerified,
        exchangesCount: exchangesCount,
        achievementPoints: achievementPoints,
        rating: rating,
        incomingRequestsCount: incomingRequestsCount,
        teachSkills: teachSkills,
        learnSkills: learnSkills,
      );

  Map<String, dynamic> toMap() => {
    'display_name': displayName,
    'username': username,
    'gender': gender.name,
    'stage': stage.name,
    'grade': grade,
    'contact_channel': contact.channel.name,
    'contact': contact.destination,
    'school_name': schoolName,
    'bio': bio,
    'is_verified': isVerified,
    'exchanges_count': exchangesCount,
    'achievement_points': achievementPoints,
    'rating': rating,
    'incoming_requests_count': incomingRequestsCount,
    'teach_skills': teachSkills,
    'learn_skills': learnSkills,
  };

  @override
  List<Object?> get props => [
    displayName,
    username,
    gender,
    stage,
    grade,
    contact,
    schoolName,
    bio,
    isVerified,
    exchangesCount,
    achievementPoints,
    rating,
    incomingRequestsCount,
    teachSkills,
    learnSkills,
  ];
}

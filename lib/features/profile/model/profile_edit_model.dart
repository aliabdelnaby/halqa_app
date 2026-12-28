import 'package:equatable/equatable.dart';

import 'student_account_model.dart';

/// ما يعدّله الطالب في «تعديل الملف الشخصي»: البيانات العامة فقط. المرحلة
/// والصف ووسيلة التحقق لا تُعدَّل من هنا لأنها تؤثر على المطابقة والتوثيق.
class ProfileEditModel extends Equatable {
  const ProfileEditModel({
    required this.firstName,
    required this.lastName,
    required this.username,
    this.bio = '',
    this.schoolName = '',
  });

  /// الكلمة الأولى من الاسم المعروض هي الاسم الأول، والباقي اسم العائلة.
  factory ProfileEditModel.fromAccount(StudentAccountModel account) {
    final words = account.displayName.trim().split(RegExp(r'\s+'));
    return ProfileEditModel(
      firstName: words.first,
      lastName: words.skip(1).join(' '),
      username: account.username,
      bio: account.bio ?? '',
      schoolName: account.schoolName ?? '',
    );
  }

  factory ProfileEditModel.fromMap(Map<String, dynamic> map) =>
      ProfileEditModel(
        firstName: map['first_name'] as String,
        lastName: map['last_name'] as String,
        username: map['username'] as String,
        bio: map['bio'] as String? ?? '',
        schoolName: map['school_name'] as String? ?? '',
      );

  static const int maxNameLength = 30;
  static const int maxBioLength = 150;
  static const int maxSchoolLength = 60;

  final String firstName;
  final String lastName;
  final String username;

  /// فارغ يعني بلا نبذة أو بلا مدرسة.
  final String bio;
  final String schoolName;

  /// الاسم كما يظهر في الحساب والملف العام.
  String get displayName => '${firstName.trim()} ${lastName.trim()}'.trim();

  /// نسخة بلا مسافات زائدة في الأطراف، وهي ما يُحفظ ويُقارن.
  ProfileEditModel trimmed() => ProfileEditModel(
    firstName: firstName.trim(),
    lastName: lastName.trim(),
    username: username.trim(),
    bio: bio.trim(),
    schoolName: schoolName.trim(),
  );

  ProfileEditModel copyWith({
    String? firstName,
    String? lastName,
    String? username,
    String? bio,
    String? schoolName,
  }) => ProfileEditModel(
    firstName: firstName ?? this.firstName,
    lastName: lastName ?? this.lastName,
    username: username ?? this.username,
    bio: bio ?? this.bio,
    schoolName: schoolName ?? this.schoolName,
  );

  Map<String, dynamic> toMap() => {
    'first_name': firstName,
    'last_name': lastName,
    'username': username,
    'bio': bio.isEmpty ? null : bio,
    'school_name': schoolName.isEmpty ? null : schoolName,
  };

  @override
  List<Object> get props => [firstName, lastName, username, bio, schoolName];
}

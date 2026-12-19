import 'package:equatable/equatable.dart';

import 'contact_target_model.dart';

/// جنس الطالب: يُختار مرة واحدة عند التسجيل للفصل في المطابقة،
/// ولا يظهر في الملف العام ولا يُغيَّر من الملف الشخصي.
enum StudentGender { male, female }

/// بيانات إنشاء الحساب: اسم المستخدم وكلمة المرور ووسيلة التحقق والجنس.
/// بلا toMap عمداً: كلمة المرور لا تُخزَّن ولا تُرسل إلا لمزود المصادقة.
class RegistrationModel extends Equatable {
  const RegistrationModel({
    required this.username,
    required this.password,
    required this.contact,
    required this.gender,
  });

  final String username;
  final String password;
  final ContactTargetModel contact;
  final StudentGender gender;

  @override
  List<Object> get props => [username, password, contact, gender];
}

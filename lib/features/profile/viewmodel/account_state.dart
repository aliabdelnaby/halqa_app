import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/student_account_model.dart';

/// حالة حساب الطالب الحالي، مشتركة بين تبويبات التطبيق.
class AccountState extends Equatable {
  const AccountState({this.status = LoadStatus.loading, this.account});

  final LoadStatus status;
  final StudentAccountModel? account;

  @override
  List<Object?> get props => [status, account];
}

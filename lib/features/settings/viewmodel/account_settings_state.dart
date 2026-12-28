import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/account_preferences_model.dart';

/// حالة صفحة الإعدادات والخصوصية.
class AccountSettingsState extends Equatable {
  const AccountSettingsState({
    this.status = LoadStatus.loading,
    this.preferences = const AccountPreferencesModel(),
    this.isSigningOut = false,
    this.isDeletingAccount = false,
    this.deleteFailed = false,
    this.isSignedOut = false,
  });

  final LoadStatus status;
  final AccountPreferencesModel preferences;
  final bool isSigningOut;
  final bool isDeletingAccount;

  /// فشل آخر محاولة حذف، فتظهر رسالة.
  final bool deleteFailed;

  /// تنتقل الصفحة للبوابة عند تحققها (بعد الخروج أو حذف الحساب).
  final bool isSignedOut;

  AccountSettingsState copyWith({
    LoadStatus? status,
    AccountPreferencesModel? preferences,
    bool? isSigningOut,
    bool? isDeletingAccount,
    bool? deleteFailed,
    bool? isSignedOut,
  }) => AccountSettingsState(
    status: status ?? this.status,
    preferences: preferences ?? this.preferences,
    isSigningOut: isSigningOut ?? this.isSigningOut,
    isDeletingAccount: isDeletingAccount ?? this.isDeletingAccount,
    deleteFailed: deleteFailed ?? this.deleteFailed,
    isSignedOut: isSignedOut ?? this.isSignedOut,
  );

  @override
  List<Object> get props => [
    status,
    preferences,
    isSigningOut,
    isDeletingAccount,
    deleteFailed,
    isSignedOut,
  ];
}

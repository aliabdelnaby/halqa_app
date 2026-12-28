import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../../auth/data/auth_repository.dart';
import '../data/account_preferences_repository.dart';
import '../model/account_preferences_model.dart';
import 'account_settings_state.dart';

/// يدير تفضيلات الإشعارات والخصوصية وتسجيل الخروج وحذف الحساب.
class AccountSettingsCubit extends Cubit<AccountSettingsState> {
  AccountSettingsCubit(this._preferences, this._auth)
    : super(const AccountSettingsState());

  final AccountPreferencesRepository _preferences;
  final AuthRepository _auth;

  Future<void> load() async {
    try {
      final prefs = await _preferences.fetch();
      if (!isClosed) {
        emit(state.copyWith(status: LoadStatus.success, preferences: prefs));
      }
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.failure));
    }
  }

  /// يغيّر الخيار فوراً في الواجهة، ويرجعه إن فشل الحفظ.
  Future<void> update(
    AccountPreferencesModel Function(AccountPreferencesModel) change,
  ) async {
    final previous = state.preferences;
    final next = change(previous);
    emit(state.copyWith(preferences: next));
    try {
      await _preferences.save(next);
    } catch (_) {
      if (!isClosed) emit(state.copyWith(preferences: previous));
    }
  }

  Future<void> signOut() async {
    if (state.isSigningOut) return;
    emit(state.copyWith(isSigningOut: true));
    try {
      await _auth.signOut();
      if (!isClosed) emit(state.copyWith(isSignedOut: true));
    } catch (_) {
      if (!isClosed) emit(state.copyWith(isSigningOut: false));
    }
  }

  /// يُستدعى بعد تأكيد الطالب. عند الفشل يبقى في الصفحة ويُبلَّغ.
  Future<void> deleteAccount() async {
    if (state.isDeletingAccount) return;
    emit(state.copyWith(isDeletingAccount: true, deleteFailed: false));
    try {
      await _auth.deleteAccount();
      if (!isClosed) emit(state.copyWith(isSignedOut: true));
    } catch (_) {
      if (!isClosed) {
        emit(state.copyWith(isDeletingAccount: false, deleteFailed: true));
      }
    }
  }
}

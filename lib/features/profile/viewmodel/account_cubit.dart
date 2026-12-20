import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/profile_repository.dart';
import 'account_state.dart';

/// يحمّل حساب الطالب مرة واحدة فوق التبويبات، فتقرأه الرئيسية وحسابي
/// والإعدادات دون طلبات مكررة.
class AccountCubit extends Cubit<AccountState> {
  AccountCubit(this._repository) : super(const AccountState());

  final ProfileRepository _repository;

  Future<void> load() async {
    emit(AccountState(account: state.account));
    try {
      final account = await _repository.fetchCurrentAccount();
      if (!isClosed) {
        emit(AccountState(status: LoadStatus.success, account: account));
      }
    } catch (_) {
      if (!isClosed) emit(const AccountState(status: LoadStatus.failure));
    }
  }
}

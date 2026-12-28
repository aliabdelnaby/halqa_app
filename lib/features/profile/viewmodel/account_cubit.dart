import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/profile_repository.dart';
import 'account_state.dart';

/// يحمّل حساب الطالب مرة واحدة فوق التبويبات، فتقرأه الرئيسية وحسابي
/// والإعدادات دون طلبات مكررة. ويعيد التحميل بعد تعديل الملف، لأن صفحة
/// التعديل تُفتح فوق التبويبات فلا تصل إليه مباشرة.
class AccountCubit extends Cubit<AccountState> {
  AccountCubit(this._repository) : super(const AccountState()) {
    _changes = _repository.changes.listen((_) => load());
  }

  final ProfileRepository _repository;
  late final StreamSubscription<void> _changes;

  /// [quiet] للسحب للتحديث: تبقى البيانات الظاهرة، وعند الفشل لا تُستبدل بصفحة
  /// الخطأ بل يرجع false لتعرض الشاشة رسالة.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    if (!keep) emit(AccountState(account: state.account));
    try {
      final account = await _repository.fetchCurrentAccount();
      if (!isClosed) {
        emit(AccountState(status: LoadStatus.success, account: account));
      }
      return true;
    } catch (_) {
      if (!isClosed && !keep) {
        emit(const AccountState(status: LoadStatus.failure));
      }
      return false;
    }
  }

  @override
  Future<void> close() async {
    await _changes.cancel();
    return super.close();
  }
}

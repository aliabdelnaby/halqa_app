import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/admin_repository.dart';
import 'admin_home_state.dart';

/// رئيسية المدير: أرقام المنصة.
class AdminHomeCubit extends Cubit<AdminHomeState> {
  AdminHomeCubit(this._admin) : super(const AdminHomeState());

  final AdminRepository _admin;

  /// [quiet] للسحب للتحديث: تبقى الأرقام الظاهرة، وعند الفشل يرجع false.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    if (!keep) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final overview = await _admin.fetchOverview();
      if (!isClosed) {
        emit(state.copyWith(status: LoadStatus.success, overview: overview));
      }
      return true;
    } catch (_) {
      if (!isClosed && !keep) emit(state.copyWith(status: LoadStatus.failure));
      return false;
    }
  }
}

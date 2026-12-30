import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../../auth/data/auth_repository.dart';
import '../data/admin_repository.dart';
import 'admin_home_state.dart';

/// رئيسية المدير: أرقام المنصة، وتسجيل الخروج.
class AdminHomeCubit extends Cubit<AdminHomeState> {
  AdminHomeCubit(this._admin, this._auth) : super(const AdminHomeState());

  final AdminRepository _admin;
  final AuthRepository _auth;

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

  /// يرجع false عند الفشل لتعرض الشاشة رسالة.
  Future<bool> signOut() async {
    if (state.isSigningOut) return false;
    emit(state.copyWith(isSigningOut: true));
    try {
      await _auth.signOut();
      if (!isClosed) emit(state.copyWith(signedOut: true));
      return true;
    } catch (_) {
      if (!isClosed) emit(state.copyWith(isSigningOut: false));
      return false;
    }
  }
}

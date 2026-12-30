import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../auth/data/auth_repository.dart';

/// تسجيل خروج المدير، فوق التبويبات لأنه من الرئيسية والإعدادات معاً.
class AdminSessionState extends Equatable {
  const AdminSessionState({this.isSigningOut = false, this.signedOut = false});

  final bool isSigningOut;

  /// خرج فعلاً، فينتقل الهيكل للبوابة.
  final bool signedOut;

  @override
  List<Object?> get props => [isSigningOut, signedOut];
}

class AdminSessionCubit extends Cubit<AdminSessionState> {
  AdminSessionCubit(this._auth) : super(const AdminSessionState());

  final AuthRepository _auth;

  /// يرجع false عند الفشل لتعرض الشاشة رسالة.
  Future<bool> signOut() async {
    if (state.isSigningOut) return false;
    emit(const AdminSessionState(isSigningOut: true));
    try {
      await _auth.signOut();
      if (!isClosed) emit(const AdminSessionState(signedOut: true));
      return true;
    } catch (_) {
      if (!isClosed) emit(const AdminSessionState());
      return false;
    }
  }
}

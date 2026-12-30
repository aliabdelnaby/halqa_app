import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../../auth/model/registration_model.dart';
import '../../auth/model/student_profile_model.dart';
import '../data/admin_repository.dart';
import '../model/admin_announcement_model.dart';
import 'admin_announcement_state.dart';

/// «إرسال إعلان» عند المدير: اختيار الفئة (الجنس والمرحلة) وعدد من سيصلهم،
/// ثم الإرسال، وسجل الإعلانات السابقة.
class AdminAnnouncementCubit extends Cubit<AdminAnnouncementState> {
  AdminAnnouncementCubit(this._repository)
    : super(const AdminAnnouncementState());

  final AdminRepository _repository;

  void selectGender(StudentGender? gender) =>
      _setAudience(AdminAudience(gender: gender, stage: state.audience.stage));

  void selectStage(EducationStage? stage) =>
      _setAudience(AdminAudience(gender: state.audience.gender, stage: stage));

  void _setAudience(AdminAudience audience) {
    if (audience == state.audience) return;
    emit(state.copyWith(audience: audience));
    countAudience();
  }

  /// يتجاهل نتيجة فئة تغيّرت أثناء الحساب، فلا يظهر عدد فئة سابقة.
  Future<void> countAudience() async {
    final audience = state.audience;
    emit(state.copyWith(audienceCount: () => null, countFailed: false));
    try {
      final count = await _repository.countAudience(audience);
      if (!isClosed && state.audience == audience) {
        emit(state.copyWith(audienceCount: () => count));
      }
    } catch (_) {
      if (!isClosed && state.audience == audience) {
        emit(state.copyWith(countFailed: true));
      }
    }
  }

  Future<void> loadLog() async {
    emit(state.copyWith(logStatus: LoadStatus.loading));
    try {
      final log = await _repository.fetchAnnouncementLog();
      if (!isClosed) {
        emit(state.copyWith(logStatus: LoadStatus.success, log: log));
      }
    } catch (_) {
      if (!isClosed) emit(state.copyWith(logStatus: LoadStatus.failure));
    }
  }

  /// يرجع عدد من وصلهم، أو null عند الفشل لتعرض الشاشة رسالة.
  Future<int?> send({required String title, required String body}) async {
    if (state.isSending) return null;
    emit(state.copyWith(isSending: true));
    try {
      final sent = await _repository.sendAnnouncement(
        AdminAnnouncementDraft(
          title: title,
          body: body,
          audience: state.audience,
        ),
      );
      if (!isClosed) emit(state.copyWith(isSending: false));
      return sent;
    } catch (_) {
      if (!isClosed) emit(state.copyWith(isSending: false));
      return null;
    }
  }
}

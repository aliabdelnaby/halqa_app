import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/help_repository.dart';
import '../model/help_faq.dart';
import '../model/support_report_model.dart';
import 'help_state.dart';

/// صفحة المساعدة والأمان: التبويب المختار، والبحث في الأسئلة، وإرسال طلب
/// دعم يُضاف أول «بلاغاتي».
class HelpCubit extends Cubit<HelpState> {
  HelpCubit(
    this._repository, {
    DateTime Function()? clock,
    HelpTab initialTab = HelpTab.center,
  }) : _clock = clock ?? DateTime.now,
       super(HelpState(tab: initialTab));

  final HelpRepository _repository;
  final DateTime Function() _clock;

  /// [quiet] للسحب للتحديث: تبقى البيانات الظاهرة، وعند الفشل لا تُستبدل بصفحة
  /// الخطأ بل يرجع false لتعرض الشاشة رسالة.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    if (!keep) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final (faqs, reports) = await (
        _repository.fetchFaqs(),
        _repository.fetchMyReports(),
      ).wait;
      if (!isClosed) {
        emit(
          state.copyWith(
            status: LoadStatus.success,
            faqs: faqs,
            reports: reports,
            now: _clock(),
          ),
        );
      }
      return true;
    } catch (_) {
      if (!isClosed && !keep) emit(state.copyWith(status: LoadStatus.failure));
      return false;
    }
  }

  void selectTab(HelpTab tab) => emit(state.copyWith(tab: tab));

  void search(String query) => emit(state.copyWith(query: query));

  /// يرجع false إن فشل الإرسال، فيبقى النموذج بما كُتب وتعرض الشاشة رسالة.
  Future<bool> submit({
    required SupportRequestType type,
    required String subject,
    required String details,
  }) async {
    if (state.formStatus == SupportFormStatus.sending) return false;
    emit(state.copyWith(formStatus: SupportFormStatus.sending));
    try {
      final report = await _repository.submitRequest(
        type: type,
        subject: subject.trim(),
        details: details.trim(),
      );
      if (!isClosed) {
        emit(
          state.copyWith(
            formStatus: SupportFormStatus.sent,
            reports: [report, ...state.reports],
            now: _clock(),
          ),
        );
      }
      return true;
    } catch (_) {
      if (!isClosed) {
        emit(state.copyWith(formStatus: SupportFormStatus.editing));
      }
      return false;
    }
  }

  /// «إرسال طلب آخر»: نموذج فارغ جديد.
  void newRequest() => emit(
    state.copyWith(
      formStatus: SupportFormStatus.editing,
      formVersion: state.formVersion + 1,
    ),
  );
}

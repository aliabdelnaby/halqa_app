import '../model/exchange_request_item_model.dart';
import '../model/exchange_request_model.dart';
import '../model/exchange_request_options_model.dart';
import '../model/rejection_reason_model.dart';

/// طلبات التبادل: إرسال طلب جديد، ومتابعة الواردة والمرسلة والرد عليها.
abstract interface class ExchangeRequestsRepository {
  /// الزميل وخيارات المهارات للطرفين. يرمي خطأً إن لم يوجد الزميل.
  Future<ExchangeRequestOptionsModel> fetchOptions(String peerId);

  Future<void> sendRequest(ExchangeRequestModel request);

  /// الطلبات الواردة ثم المرسلة، الأحدث أولاً.
  Future<List<ExchangeRequestItemModel>> fetchIncoming();
  Future<List<ExchangeRequestItemModel>> fetchSent();

  /// قبول التبادل والموعد معاً.
  Future<void> acceptRequest(String requestId);

  /// رفض الطلب كاملاً بسبب إجباري.
  Future<void> rejectRequest(String requestId, RejectionReasonModel reason);

  /// إلغاء طلب مرسل ما دام ينتظر الرد. يرمي خطأً إن سبق الرد عليه.
  Future<void> cancelRequest(String requestId);
}

/// سبب رفض الخادم للطلب أو لقبوله.
enum ExchangeConflict {
  /// يوجد طلب منتظر بين الطرفين (في أي اتجاه).
  duplicateRequest,

  /// الموعد يتداخل مع جلسة قادمة (للمرسل عند الإرسال، ولأي طرف عند القبول).
  scheduleConflict,

  /// للمرسل [ExchangeRequestModel.maxPendingSent] طلبات منتظرة بالفعل.
  tooManyPending,
}

class ExchangeConflictException implements Exception {
  const ExchangeConflictException(this.conflict);

  final ExchangeConflict conflict;
}

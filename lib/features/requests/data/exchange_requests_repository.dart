import '../model/exchange_request_model.dart';
import '../model/exchange_request_options_model.dart';

/// طلبات التبادل التي يرسلها الطالب الحالي.
abstract interface class ExchangeRequestsRepository {
  /// الزميل وخيارات المهارات للطرفين. يرمي خطأً إن لم يوجد الزميل.
  Future<ExchangeRequestOptionsModel> fetchOptions(String peerId);

  Future<void> sendRequest(ExchangeRequestModel request);
}

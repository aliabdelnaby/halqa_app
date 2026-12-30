import 'package:halqa_app/features/admin/data/admin_repository.dart';

/// مستودع مدير يفشل في كل شيء، لحالات الخطأ.
class FailingAdminRepository implements AdminRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      Future<Never>.error(Exception('failing'));
}

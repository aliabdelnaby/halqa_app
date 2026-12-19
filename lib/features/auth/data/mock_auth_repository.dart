import 'auth_repository.dart';

/// مصادقة وهمية لتجربة الواجهة: تقبل أي بيانات بعد تأخير قصير يشبه الشبكة.
class MockAuthRepository implements AuthRepository {
  const MockAuthRepository({this.delay = const Duration(milliseconds: 800)});

  final Duration delay;

  @override
  Future<void> signIn({required String username, required String password}) =>
      Future<void>.delayed(delay);
}

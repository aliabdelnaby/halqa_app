import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/shared/widgets/app_avatar.dart';

void main() {
  test('الحرف الأول من الاسم الأول والثاني', () {
    expect(AppAvatar.initialsOf('خالد عبدالله الشهري'), 'خ\u200Cع');
    expect(AppAvatar.initialsOf('  فهد   العتيبي '), 'ف\u200Cع');
    expect(AppAvatar.initialsOf('عمر'), 'ع');
    expect(AppAvatar.initialsOf('khaled alshehri'), 'K\u200CA');
  });
}

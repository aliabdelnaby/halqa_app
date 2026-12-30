import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/admin/data/admin_repository.dart';
import 'package:halqa_app/features/admin/data/mock_admin_repository.dart';
import 'package:halqa_app/features/admin/model/admin_announcement_model.dart';
import 'package:halqa_app/features/admin/view/admin_announcement_screen.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_announcement_cubit.dart';
import 'package:halqa_app/features/auth/model/registration_model.dart';
import 'package:halqa_app/features/auth/model/student_profile_model.dart';
import 'package:halqa_app/features/notifications/model/notification_model.dart';

import '../../helpers/responsive_test_helper.dart';
import 'failing_admin_repository.dart';

/// مستودع يسجّل آخر إعلان أُرسل.
class _RecordingRepository extends MockAdminRepository {
  _RecordingRepository() : super(delay: Duration.zero);

  AdminAnnouncementDraft? sent;

  @override
  Future<int> sendAnnouncement(AdminAnnouncementDraft draft) {
    sent = draft;
    return super.sendAnnouncement(draft);
  }
}

Widget _screen(AdminRepository repository) =>
    RepositoryProvider<AdminRepository>.value(
      value: repository,
      child: const AdminAnnouncementScreen(),
    );

void main() {
  group('الفئة والعدد', () {
    test('الكل أولاً ثم يتغير العدد مع الجنس والمرحلة', () async {
      final cubit = AdminAnnouncementCubit(
        MockAdminRepository(delay: Duration.zero),
      );
      await cubit.countAudience();
      // خمسة طلاب وهميين أحدهم موقوف.
      expect(cubit.state.audienceCount, 4);

      cubit.selectGender(StudentGender.female);
      await pumpEventQueue();
      expect(cubit.state.audienceCount, 1);

      cubit.selectGender(null);
      cubit.selectStage(EducationStage.secondary);
      await pumpEventQueue();
      // طالب الثانوي الوحيد موقوف.
      expect(cubit.state.audienceCount, 0);
      await cubit.close();
    });

    test('فشل العدد يظهر إعادة المحاولة', () async {
      final cubit = AdminAnnouncementCubit(FailingAdminRepository());
      await cubit.countAudience();
      expect(cubit.state.countFailed, isTrue);
      expect(cubit.state.audienceCount, isNull);
      await cubit.close();
    });

    test('الإرسال بالفئة المختارة ويرجع العدد', () async {
      final repository = _RecordingRepository();
      final cubit = AdminAnnouncementCubit(repository);
      cubit.selectGender(StudentGender.male);
      await pumpEventQueue();
      final sent = await cubit.send(title: 'عنوان', body: 'نص');
      expect(sent, 3);
      expect(repository.sent?.audience.gender, StudentGender.male);
      expect(repository.sent?.audience.toParams(), {
        'p_gender': 'male',
        'p_stage': null,
      });
      expect(cubit.state.isSending, isFalse);
      await cubit.close();
    });

    test('فشل الإرسال يرجع null', () async {
      final cubit = AdminAnnouncementCubit(FailingAdminRepository());
      expect(await cubit.send(title: 'عنوان', body: 'نص'), isNull);
      expect(cubit.state.isSending, isFalse);
      await cubit.close();
    });
  });

  group('الإعلانات السابقة', () {
    test('تُحمَّل الأحدث أولاً، والمرسل يظهر أولها', () async {
      final repository = MockAdminRepository(delay: Duration.zero);
      final cubit = AdminAnnouncementCubit(repository);
      await cubit.loadLog();
      expect(cubit.state.logStatus, LoadStatus.success);
      expect(cubit.state.log, hasLength(2));

      cubit.selectGender(StudentGender.female);
      await pumpEventQueue();
      await cubit.send(title: ' تنبيه ', body: 'نص');
      await cubit.loadLog();
      final first = cubit.state.log.first;
      expect(cubit.state.log, hasLength(3));
      expect(first.title, 'تنبيه');
      expect(first.audience.gender, StudentGender.female);
      expect(first.recipients, 1);
      await cubit.close();
    });

    test('فشل التحميل', () async {
      final cubit = AdminAnnouncementCubit(FailingAdminRepository());
      await cubit.loadLog();
      expect(cubit.state.logStatus, LoadStatus.failure);
      await cubit.close();
    });

    test('من صف الخادم', () {
      final record = AdminAnnouncementRecord.fromMap({
        'id': 'a1',
        'title': 'عنوان',
        'body': 'نص',
        'gender': 'female',
        'stage': null,
        'recipients': 12,
        'created_at': '2026-12-30T10:00:00Z',
      });
      expect(record.audience, const AdminAudience(gender: StudentGender.female));
      expect(record.recipients, 12);
    });
  });

  test('الإعلان يصل بعنوانه ونصه من payload', () {
    final n = NotificationModel.fromMap({
      'id': 'n-a',
      'type': 'announcement',
      'created_at': DateTime(2026, 12, 30).toIso8601String(),
      'title': 'جديد في حلقة',
      'body': 'أضفنا مواد جديدة',
    });
    expect(n.type, NotificationType.announcement);
    expect(n.announcementTitle, 'جديد في حلقة');
    expect(n.announcementBody, 'أضفنا مواد جديدة');
    expect(NotificationModel.fromMap(n.toMap()), n);
  });

  testResponsive(
    'admin announcement',
    () => _screen(MockAdminRepository(delay: Duration.zero)),
  );

  testResponsive(
    'admin announcement filled',
    () => _screen(MockAdminRepository(delay: Duration.zero)),
    interact: (tester) async {
      await tester.tap(find.textContaining(RegExp('طالبات|Girls')));
      await tester.pump();
      final fields = find.byType(TextField);
      await tester.enterText(fields.first, 'ع' * 60);
      await tester.enterText(fields.last, 'نص طويل للإعلان ' * 18);
      await tester.pump();
    },
  );

  testResponsive(
    'admin announcement nobody',
    () => _screen(MockAdminRepository(delay: Duration.zero, students: [])),
  );

  testResponsive(
    'admin announcement empty log',
    () => _screen(
      MockAdminRepository(delay: Duration.zero, announcements: []),
    ),
  );

  testResponsive(
    'admin announcement count failed',
    () => _screen(FailingAdminRepository()),
  );
}

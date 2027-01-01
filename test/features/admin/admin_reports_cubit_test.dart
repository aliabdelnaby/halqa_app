import 'package:flutter_test/flutter_test.dart';

import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/admin/data/admin_repository.dart';
import 'package:halqa_app/features/admin/data/mock_admin_repository.dart';
import 'package:halqa_app/features/admin/model/admin_report_model.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_reports_cubit.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_reports_state.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_skill_reviews_cubit.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_support_cubit.dart';
import 'package:halqa_app/features/moderation/model/support_report_model.dart';

import 'failing_admin_repository.dart';

/// مستودع يفشل في الإجراءات فقط.
class _FailingActions extends MockAdminRepository {
  _FailingActions() : super(delay: Duration.zero);

  @override
  Future<void> closeReport(String reportId) async => throw Exception();

  @override
  Future<void> resolveSupport(String requestId, {String? reply}) async =>
      throw Exception();

  @override
  Future<void> approveSkill(String skillId) async => throw Exception();
}

void main() {
  AdminReportsCubit cubit([AdminRepository? repository]) => AdminReportsCubit(
    repository ?? MockAdminRepository(delay: Duration.zero),
  );

  test('يحمّل البلاغات ويبدأ بالمفتوحة', () async {
    final admin = cubit();
    await admin.load();
    expect(admin.state.status, LoadStatus.success);
    expect(admin.state.countOf(AdminReportStatus.open), 3);
    expect(admin.state.countOf(AdminReportStatus.closed), 1);
    expect(admin.state.visible.every((r) => r.isOpen), isTrue);
    // بلاغان مفتوحان على ماجد، والموقوف يظهر موقوفاً.
    expect(admin.state.visible.first.reportedOpenReports, 2);
    expect(admin.state.visible[1].reportedSuspended, isTrue);
    await admin.selectTab(AdminReportStatus.closed);
    expect(admin.state.visible, hasLength(1));
    await admin.close();
  });

  test('إغلاق البلاغ ينقله للمغلقة وينقص عدد بلاغات الطالب', () async {
    final admin = cubit();
    await admin.load();
    final report = admin.state.visible.first;
    expect(await admin.closeReport(report), AdminReportAction.closed);
    expect(admin.state.countOf(AdminReportStatus.open), 2);
    final other = admin.state.visible.firstWhere(
      (r) => r.reportedId == report.reportedId,
    );
    expect(other.reportedOpenReports, 1);
    expect(admin.state.busyId, isNull);
    await admin.close();
  });

  test('الإيقاف يظهر في كل بلاغات الطالب، ثم يُلغى', () async {
    final admin = cubit();
    await admin.load();
    final report = admin.state.visible.first;
    bool suspended() => admin.state.visible
        .where((r) => r.reportedId == report.reportedId)
        .every((r) => r.reportedSuspended);
    expect(await admin.toggleSuspension(report), AdminReportAction.suspended);
    expect(suspended(), isTrue);
    expect(
      await admin.toggleSuspension(admin.state.visible.first),
      AdminReportAction.unsuspended,
    );
    expect(
      admin.state.visible
          .where((r) => r.reportedId == report.reportedId)
          .any((r) => r.reportedSuspended),
      isFalse,
    );
    await admin.close();
  });

  test('فشل الإجراء يرجع null ويبقي البلاغ', () async {
    final admin = cubit(_FailingActions());
    await admin.load();
    expect(await admin.closeReport(admin.state.visible.first), isNull);
    expect(admin.state.countOf(AdminReportStatus.open), 3);
    expect(admin.state.busyId, isNull);
    await admin.close();
  });

  test('فشل التحميل يظهر صفحة الخطأ', () async {
    final admin = cubit(FailingAdminRepository());
    await admin.load();
    expect(admin.state.status, LoadStatus.failure);
    await admin.close();
  });

  group('طلبات الدعم', () {
    test('«تم الحل» ينقل الطلب للمحلولة', () async {
      final support = AdminSupportCubit(
        MockAdminRepository(delay: Duration.zero),
      );
      await support.load();
      expect(support.state.countOf(SupportReportStatus.inReview), 2);
      expect(await support.resolve(support.state.visible.first), isTrue);
      expect(support.state.countOf(SupportReportStatus.inReview), 1);
      expect(support.state.countOf(SupportReportStatus.resolved), 2);
      await support.selectTab(SupportReportStatus.resolved);
      expect(support.state.visible.first.resolvedAt, isNotNull);
      await support.close();
    });

    test('الرد المكتوب يُحفظ مع الحل', () async {
      final support = AdminSupportCubit(
        MockAdminRepository(delay: Duration.zero),
      );
      await support.load();
      final id = support.state.visible.first.id;
      await support.resolve(support.state.visible.first, reply: 'تم التحديث');
      await support.selectTab(SupportReportStatus.resolved);
      final resolved = support.state.visible.firstWhere((r) => r.id == id);
      expect(resolved.reply, 'تم التحديث');
      await support.close();
    });

    test('فشل الحل يرجع false ويبقي الطلب', () async {
      final support = AdminSupportCubit(_FailingActions());
      await support.load();
      expect(await support.resolve(support.state.visible.first), isFalse);
      expect(support.state.countOf(SupportReportStatus.inReview), 2);
      expect(support.state.busyId, isNull);
      await support.close();
    });
  });

  group('مهارات للمراجعة', () {
    test('القبول يُخرج المهارة من القائمة وينقص العدّاد', () async {
      final repository = MockAdminRepository(delay: Duration.zero);
      final skills = AdminSkillReviewsCubit(repository);
      await skills.load();
      expect(skills.state.skills, hasLength(2));
      expect(await skills.approve(skills.state.skills.first), isTrue);
      expect(skills.state.skills, hasLength(1));
      expect((await repository.fetchOverview()).pendingSkills, 1);
      await skills.close();
    });

    test('الحذف يُخرجها من القائمة ومن صفحة الطالب', () async {
      final repository = MockAdminRepository(delay: Duration.zero);
      final skills = AdminSkillReviewsCubit(repository);
      await skills.load();
      final games = skills.state.skills.firstWhere((s) => s.id == 'skill-3');
      expect(await skills.delete(games), isTrue);
      expect(skills.state.skills.map((s) => s.id), isNot(contains('skill-3')));
      final student = await repository.fetchStudent('student-1');
      expect(student.teach.map((s) => s.id), isNot(contains('skill-3')));
      await skills.close();
    });

    test('الحذف من صفحة الطالب يحدّث القائمة', () async {
      final repository = MockAdminRepository(delay: Duration.zero);
      final skills = AdminSkillReviewsCubit(repository);
      await skills.load();
      await repository.deleteSkill('skill-3');
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(skills.state.skills.map((s) => s.id), ['skill-6']);
      await skills.close();
    });

    test('فشل القبول يرجع false ويبقي المهارة', () async {
      final skills = AdminSkillReviewsCubit(_FailingActions());
      await skills.load();
      expect(await skills.approve(skills.state.skills.first), isFalse);
      expect(skills.state.skills, hasLength(2));
      expect(skills.state.busyId, isNull);
      await skills.close();
    });

    test('فشل التحميل يظهر صفحة الخطأ', () async {
      final skills = AdminSkillReviewsCubit(FailingAdminRepository());
      await skills.load();
      expect(skills.state.status, LoadStatus.failure);
      await skills.close();
    });
  });
}

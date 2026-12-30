import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/features/admin/data/admin_repository.dart';
import 'package:halqa_app/features/admin/data/mock_admin_repository.dart';
import 'package:halqa_app/features/admin/model/admin_settings_model.dart';
import 'package:halqa_app/features/admin/model/admin_subject_model.dart';
import 'package:halqa_app/features/admin/view/admin_settings_screen.dart';
import 'package:halqa_app/features/admin/view/admin_subjects_screen.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_settings_cubit.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_subjects_cubit.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_subjects_state.dart';
import 'package:halqa_app/features/admin/widgets/admin_retention_sheet.dart';
import 'package:halqa_app/features/admin/widgets/admin_subject_sheet.dart';

import '../../helpers/responsive_test_helper.dart';
import 'failing_admin_repository.dart';

/// مستودع يفشل في حفظ تفعيل المادة فقط.
class _FailingToggle extends MockAdminRepository {
  _FailingToggle() : super(delay: Duration.zero);

  @override
  Future<void> setSubjectActive(String id, {required bool active}) async =>
      throw Exception();
}

void main() {
  test('تعديل مدة الاحتفاظ', () async {
    final settings = AdminSettingsCubit(
      MockAdminRepository(delay: Duration.zero),
    );
    await settings.load();
    expect(await settings.setRetention(AdminRetention.chat, 60), isTrue);
    expect(settings.state.settings!.retention[AdminRetention.chat], 60);
    await settings.close();
  });

  test('إضافة مادة وإيقافها والبحث والتصفية', () async {
    final cubit = AdminSubjectsCubit(MockAdminRepository(delay: Duration.zero));
    await cubit.load();
    final count = cubit.state.subjects.length;
    expect(
      await cubit.save((
        id: null,
        title: 'الكيمياء',
        titleEn: 'Chemistry',
        group: AdminSubjectGroup.core,
      )),
      isTrue,
    );
    expect(cubit.state.subjects, hasLength(count + 1));
    cubit.search('chem');
    expect(cubit.state.visible.single.title, 'الكيمياء');
    cubit.search('');
    final first = cubit.state.subjects.first;
    expect(await cubit.setActive(first, false), isTrue);
    cubit.selectFilter(AdminSubjectFilter.inactive);
    expect(cubit.state.visible.map((s) => s.id), contains(first.id));
    expect(cubit.state.count(AdminSubjectFilter.all), count + 1);
    await cubit.close();
  });

  test('حذف مادة غير مستخدمة ورفض حذف المستخدمة', () async {
    final cubit = AdminSubjectsCubit(MockAdminRepository(delay: Duration.zero));
    await cubit.load();
    final count = cubit.state.subjects.length;
    final unused = cubit.state.subjects.last;
    expect(await cubit.delete(unused), AdminSubjectDeleteResult.done);
    expect(cubit.state.subjects, hasLength(count - 1));
    final used = cubit.state.subjects.firstWhere((s) => s.id == 'math');
    expect(await cubit.delete(used), AdminSubjectDeleteResult.inUse);
    expect(cubit.state.subjects, hasLength(count - 1));
    expect(cubit.state.isBusy, isFalse);
    await cubit.close();
  });

  test('فشل إيقاف المادة يرجع المفتاح لحاله', () async {
    final cubit = AdminSubjectsCubit(_FailingToggle());
    await cubit.load();
    final first = cubit.state.subjects.first;
    expect(await cubit.setActive(first, false), isFalse);
    expect(cubit.state.subjects.first.isActive, isTrue);
    await cubit.close();
  });

  testResponsive('admin settings', () => const AdminSettingsScreen());

  testResponsive(
    'admin settings error',
    () => RepositoryProvider<AdminRepository>.value(
      value: FailingAdminRepository(),
      child: const AdminSettingsScreen(),
    ),
  );

  testResponsive('admin subjects', () => const AdminSubjectsScreen());

  testResponsive(
    'admin subjects no results',
    () => const AdminSubjectsScreen(),
    interact: (tester) async {
      await tester.enterText(find.byType(TextField), 'zzz');
      await tester.pump();
    },
  );

  testResponsive(
    'admin subjects error',
    () => RepositoryProvider<AdminRepository>.value(
      value: FailingAdminRepository(),
      child: const AdminSubjectsScreen(),
    ),
  );

  testResponsive(
    'admin subject sheet edit',
    () => const Scaffold(
      body: SafeArea(
        child: AdminSubjectSheet(
          subject: AdminSubjectModel(
            id: 'math',
            title: 'الحاسب وتقنية المعلومات',
            titleEn: 'Computer & Information Technology',
            group: AdminSubjectGroup.elective,
          ),
        ),
      ),
    ),
  );

  testResponsive(
    'admin retention sheet invalid',
    () => const Scaffold(
      body: SafeArea(
        child: AdminRetentionSheet(
          retention: AdminRetention.closedReports,
          days: 365,
        ),
      ),
    ),
    interact: (tester) async {
      await tester.enterText(find.byType(TextField), '99999');
      await tester.pump();
    },
  );
}

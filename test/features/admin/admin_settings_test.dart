import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/features/admin/data/admin_repository.dart';
import 'package:halqa_app/features/admin/data/mock_admin_repository.dart';
import 'package:halqa_app/features/admin/model/admin_settings_model.dart';
import 'package:halqa_app/features/admin/model/admin_subject_model.dart';
import 'package:halqa_app/features/admin/view/admin_settings_screen.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_settings_cubit.dart';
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
  test('إضافة مادة وتعديل مدة وإيقاف مادة', () async {
    final settings = AdminSettingsCubit(
      MockAdminRepository(delay: Duration.zero),
    );
    await settings.load();
    final count = settings.state.settings!.subjects.length;
    expect(
      await settings.saveSubject((
        id: null,
        title: 'الكيمياء',
        titleEn: 'Chemistry',
        group: AdminSubjectGroup.core,
      )),
      isTrue,
    );
    expect(settings.state.settings!.subjects, hasLength(count + 1));
    expect(await settings.setRetention(AdminRetention.chat, 60), isTrue);
    expect(settings.state.settings!.retention[AdminRetention.chat], 60);
    final math = settings.state.settings!.subjects.first;
    expect(await settings.setSubjectActive(math, false), isTrue);
    expect(settings.state.settings!.subjects.first.isActive, isFalse);
    await settings.close();
  });

  test('فشل إيقاف المادة يرجع المفتاح لحاله', () async {
    final settings = AdminSettingsCubit(_FailingToggle());
    await settings.load();
    final math = settings.state.settings!.subjects.first;
    expect(await settings.setSubjectActive(math, false), isFalse);
    expect(settings.state.settings!.subjects.first.isActive, isTrue);
    await settings.close();
  });

  testResponsive('admin settings', () => const AdminSettingsScreen());

  testResponsive(
    'admin settings error',
    () => RepositoryProvider<AdminRepository>.value(
      value: FailingAdminRepository(),
      child: const AdminSettingsScreen(),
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

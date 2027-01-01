import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/core/utils/paged_items.dart';
import 'package:halqa_app/features/admin/data/admin_repository.dart';
import 'package:halqa_app/features/admin/data/mock_admin_repository.dart';
import 'package:halqa_app/features/admin/model/admin_student_details_model.dart';
import 'package:halqa_app/features/admin/model/admin_student_model.dart';
import 'package:halqa_app/features/admin/view/admin_student_screen.dart';
import 'package:halqa_app/features/admin/view/admin_students_screen.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_student_cubit.dart';
import 'package:halqa_app/features/admin/viewmodel/admin_students_cubit.dart';
import 'package:halqa_app/features/admin/widgets/admin_grade_sheet.dart';
import 'package:halqa_app/features/auth/model/registration_model.dart';
import 'package:halqa_app/features/auth/model/student_profile_model.dart';

import '../../helpers/responsive_test_helper.dart';
import 'failing_admin_repository.dart';

Widget _failing(Widget child) => RepositoryProvider<AdminRepository>.value(
  value: FailingAdminRepository(),
  child: child,
);

void main() {
  test('البحث والتصفية في قائمة الطلاب', () async {
    final students = AdminStudentsCubit(
      MockAdminRepository(delay: Duration.zero),
    );
    await students.load();
    expect(students.state.status, LoadStatus.success);
    expect(students.state.students, hasLength(5));
    expect(students.state.total, 5);
    // البحث على الخادم بعد توقف الكتابة.
    students.search('@MAJED');
    await Future<void>.delayed(AdminStudentsCubit.searchDelay * 2);
    expect(students.state.students.single.username, 'majed_99');
    expect(students.state.students.single.openReports, 2);
    students
      ..search('')
      ..selectFilter(AdminStudentFilter.female);
    await pumpEventQueue();
    expect(students.state.students.single.username, 'noura_h');
    students.selectFilter(AdminStudentFilter.suspended);
    await pumpEventQueue();
    expect(students.state.students.single.username, 'faisal_d');
    // العدد في الرأس لكل الطلاب لا لنتيجة البحث.
    expect(students.state.total, 5);
    await students.close();
  });

  test('الصفحة التالية تُضاف عند الطلب وتقف بعد آخرها', () async {
    final students = AdminStudentsCubit(
      MockAdminRepository(
        delay: Duration.zero,
        students: [
          for (var i = 0; i < 25; i++)
            AdminStudentModel(
              id: 's$i',
              username: 'student_$i',
              name: 'طالب $i',
              gender: StudentGender.male,
            ),
        ],
      ),
    );
    await students.load();
    expect(students.state.students, hasLength(PageResult.size));
    expect(students.state.page.hasMore, isTrue);
    await students.loadMore();
    expect(students.state.students, hasLength(25));
    expect(students.state.page.hasMore, isFalse);
    expect(students.state.students.map((s) => s.id).toSet(), hasLength(25));
    await students.close();
  });

  test('بيانات الطالب: الإيقاف وتعديل الصف', () async {
    final student = AdminStudentCubit(
      MockAdminRepository(delay: Duration.zero),
      'student-9',
    );
    await student.load();
    expect(student.state.details?.reports, hasLength(2));
    expect(await student.toggleSuspension(), isTrue);
    expect(student.state.details?.student.suspended, isTrue);
    expect(await student.setGrade(EducationStage.secondary, 3), isTrue);
    expect(student.state.details?.student.stage, EducationStage.secondary);
    expect(student.state.details?.student.grade, 3);
    expect(student.state.isBusy, isFalse);
    await student.close();
  });

  test('مرات الغياب من الخادم ومن الوهمي', () async {
    final details = AdminStudentDetailsModel.fromMap({
      'id': 's1',
      'username': 'ali',
      'display_name': 'علي',
      'stage': 'secondary',
      'grade': 1,
      'gender': 'male',
      'created_at': '2026-12-01T10:00:00Z',
      'no_shows': 3,
    });
    expect(details.noShows, 3);
    final repo = MockAdminRepository(delay: Duration.zero);
    expect((await repo.fetchStudent('student-1')).noShows, 2);
  });

  test('حذف المهارة المكتوبة', () async {
    final student = AdminStudentCubit(
      MockAdminRepository(delay: Duration.zero),
      'student-9',
    );
    await student.load();
    final custom = student.state.details!.teach.firstWhere((s) => s.custom);
    expect(await student.deleteSkill(custom.id), isTrue);
    expect(student.state.details!.teach.any((s) => s.custom), isFalse);
    await student.close();
  });

  test('النبذة الفارغة null، ومسحها يزيلها', () async {
    final details = AdminStudentDetailsModel.fromMap({
      'id': 's1',
      'username': 'ali',
      'display_name': 'علي',
      'stage': 'secondary',
      'grade': 1,
      'gender': 'male',
      'created_at': '2026-12-01T10:00:00Z',
      'bio': '   ',
    });
    expect(details.bio, isNull);

    final student = AdminStudentCubit(
      MockAdminRepository(delay: Duration.zero),
      'student-1',
    );
    await student.load();
    expect(student.state.details!.bio, isNotNull);
    expect(await student.clearBio(), isTrue);
    expect(student.state.details!.bio, isNull);
    await student.close();
  });

  testResponsive('admin students', () => const AdminStudentsScreen());

  testResponsive(
    'admin students suspended',
    () => const AdminStudentsScreen(filter: AdminStudentFilter.suspended),
  );

  testResponsive(
    'admin students no results',
    () => const AdminStudentsScreen(),
    interact: (tester) async {
      await tester.enterText(find.byType(TextField), 'zzz');
      await tester.pump();
    },
  );

  testResponsive(
    'admin students error',
    () => _failing(const AdminStudentsScreen()),
  );

  testResponsive(
    'admin student reported',
    () => const AdminStudentScreen(studentId: 'student-9'),
  );

  testResponsive(
    'admin student suspended',
    () => const AdminStudentScreen(studentId: 'student-12'),
  );

  testResponsive(
    'admin student no-shows',
    () => const AdminStudentScreen(studentId: 'student-1'),
  );

  testResponsive(
    'admin student error',
    () => _failing(const AdminStudentScreen(studentId: 'student-9')),
  );

  testResponsive(
    'admin grade sheet',
    () => const Scaffold(
      body: SafeArea(
        child: AdminGradeSheet(stage: EducationStage.primary, grade: 6),
      ),
    ),
  );
}

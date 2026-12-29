import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/app/account_resume_refresher.dart';
import 'package:halqa_app/features/profile/data/mock_profile_repository.dart';
import 'package:halqa_app/features/profile/model/student_account_model.dart';
import 'package:halqa_app/features/profile/viewmodel/account_cubit.dart';

/// يعدّ مرات تحميل الحساب.
class _CountingProfile extends MockProfileRepository {
  _CountingProfile() : super(delay: Duration.zero);

  int loads = 0;

  @override
  Future<StudentAccountModel> fetchCurrentAccount() {
    loads++;
    return super.fetchCurrentAccount();
  }
}

void main() {
  testWidgets('الرجوع للتطبيق من الخلفية يعيد تحميل الحساب', (tester) async {
    final repository = _CountingProfile();
    await tester.pumpWidget(
      BlocProvider(
        lazy: false,
        create: (_) => AccountCubit(repository)..load(),
        child: const AccountResumeRefresher(child: SizedBox()),
      ),
    );
    await tester.pumpAndSettle();
    expect(repository.loads, 1);

    final binding = tester.binding;
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await tester.pump();
    expect(repository.loads, 1);

    binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(repository.loads, 2);
  });
}

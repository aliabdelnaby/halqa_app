import 'package:flutter_test/flutter_test.dart';

import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/profile/data/mock_profile_repository.dart';
import 'package:halqa_app/features/profile/viewmodel/profile_edit_cubit.dart';
import 'package:halqa_app/features/profile/viewmodel/profile_edit_state.dart';

void main() {
  late MockProfileRepository repository;
  late ProfileEditCubit cubit;

  setUp(() async {
    repository = MockProfileRepository(delay: Duration.zero);
    cubit = ProfileEditCubit(repository);
    await cubit.load();
  });

  tearDown(() => cubit.close());

  test('loads the account split into first and family name', () {
    final draft = cubit.state.draft!;
    expect(cubit.state.status, LoadStatus.success);
    expect(draft.firstName, 'خالد');
    expect(draft.lastName, 'عبدالله الشهري');
    expect(draft.username, 'khaled_sh');
    expect(cubit.state.canSave, isFalse);
  });

  test('save is disabled until there is a real change', () {
    cubit.updateBio('${cubit.state.draft!.bio}   ');
    expect(cubit.state.hasChanges, isFalse);
    cubit.updateSchoolName('ثانوية الأمل');
    expect(cubit.state.canSave, isTrue);
  });

  test('required names and username format block saving', () {
    cubit.updateFirstName('  ');
    expect(cubit.state.firstNameError, ProfileFieldError.required);
    expect(cubit.state.canSave, isFalse);

    cubit.updateFirstName('فيصل');
    cubit.updateUsername('ab');
    expect(cubit.state.usernameError, ProfileFieldError.usernameInvalid);
    expect(cubit.state.canSave, isFalse);
  });

  test('a taken username shows an error until it changes', () async {
    cubit.updateUsername('Omar_Math');
    await cubit.save();
    expect(cubit.state.usernameError, ProfileFieldError.usernameTaken);
    expect(cubit.state.canSave, isFalse);

    cubit.updateUsername('omar_new');
    expect(cubit.state.usernameError, isNull);
    expect(cubit.state.canSave, isTrue);
  });

  test('saving updates the account and notifies listeners', () async {
    final changed = expectLater(repository.changes, emits(null));
    cubit.updateFirstName(' فيصل ');
    await cubit.save();

    expect(cubit.state.submit, ProfileEditSubmit.saved);
    expect(cubit.state.hasChanges, isFalse);
    await changed;
    final account = await repository.fetchCurrentAccount();
    expect(account.displayName, 'فيصل عبدالله الشهري');
  });
}

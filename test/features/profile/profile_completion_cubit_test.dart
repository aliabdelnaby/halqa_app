import 'package:flutter_test/flutter_test.dart';

import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/profile/data/mock_profile_repository.dart';
import 'package:halqa_app/features/profile/model/profile_completion_model.dart';
import 'package:halqa_app/features/profile/model/weekly_availability_model.dart';
import 'package:halqa_app/features/profile/viewmodel/profile_completion_cubit.dart';
import 'package:halqa_app/features/skills/data/mock_my_skills_store.dart';

void main() {
  late MockMySkillsStore skills;
  late MockProfileRepository repository;
  late ProfileCompletionCubit cubit;

  const sundayAfternoon = AvailabilitySlot(
    DateTime.sunday,
    AvailabilityPeriod.afternoon,
  );

  setUp(() async {
    skills = MockMySkillsStore();
    repository = MockProfileRepository(
      delay: Duration.zero,
      skillsStore: skills,
    );
    cubit = ProfileCompletionCubit(repository);
    await cubit.load();
  });

  tearDown(() => cubit.close());

  test('mock account starts at 80% with times missing', () {
    final completion = cubit.state.completion!;
    expect(cubit.state.status, LoadStatus.success);
    expect(completion.percent, 80);
    expect(completion.isDone(ProfileCompletionStep.availableTimes), isFalse);
  });

  test('picking a slot saves it and completes the profile', () async {
    cubit.toggle(sundayAfternoon);
    expect(cubit.state.completion!.percent, 100);
    expect((await repository.fetchAvailability()).count, 1);

    cubit.toggle(sundayAfternoon);
    expect(cubit.state.availability.isEmpty, isTrue);
  });

  test('clear all empties the saved times', () async {
    cubit
      ..toggle(sundayAfternoon)
      ..toggle(
        const AvailabilitySlot(DateTime.monday, AvailabilityPeriod.evening),
      )
      ..clearAll();
    expect(cubit.state.availability.isEmpty, isTrue);
    expect((await repository.fetchAvailability()).isEmpty, isTrue);
  });

  test('removing all learn skills reopens that step', () async {
    for (final skill in skills.skills.where((s) => s.kind.name == 'learn')) {
      skills.delete(skill);
    }
    await pumpEventQueue();
    final completion = cubit.state.completion!;
    expect(completion.isDone(ProfileCompletionStep.learnSkills), isFalse);
    expect(completion.percent, 60);
  });
}

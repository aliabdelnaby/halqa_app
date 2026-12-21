import '../../skills/model/my_skill_model.dart';

/// تحليل النسبة الوهمي لكل مقترح: (توافق المهارات من 50، مستوى الإتقان من 20،
/// وما تعلّمه أنت ومستواك فيه للمتبادل). التبادل المتبادل 30 للمتبادل و0
/// للأحادي، والمجموع يساوي نسبة المقترح.
const Map<String, (int, int, String?, SkillLevel?)> mockMatchBreakdowns = {
  'mock-1': (48, 18, 'برمجة Python', SkillLevel.advanced),
  'mock-2': (49, 20, null, null),
  'mock-3': (46, 16, 'الفيزياء', SkillLevel.intermediate),
  'mock-4': (49, 19, null, null),
  'mock-5': (42, 16, null, null),
};

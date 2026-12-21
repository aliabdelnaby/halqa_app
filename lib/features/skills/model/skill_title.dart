/// اسم المهارة المكتوب بلا مسافات زائدة، كما يُحفظ ويُعرض.
String cleanSkillTitle(String title) =>
    title.trim().replaceAll(RegExp(r'\s+'), ' ');

/// صيغة المقارنة: لا فرق في حالة الحروف اللاتينية، حتى لا تُضاف «python»
/// و«Python » مرتين.
String normalizeSkillTitle(String title) =>
    cleanSkillTitle(title).toLowerCase();

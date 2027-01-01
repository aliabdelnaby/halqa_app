/// اسم المهارة المكتوب بلا مسافات زائدة، كما يُحفظ ويُعرض.
String cleanSkillTitle(String title) =>
    title.trim().replaceAll(RegExp(r'\s+'), ' ');

// التشكيل والتطويل، وصور الألف، تُكتب بأكثر من شكل للكلمة نفسها.
final _arabicMarks = RegExp('[\u064B-\u0652\u0670\u0640]');
final _alefForms = RegExp('[أإآٱ]');

/// صيغة المقارنة: لا فرق في حالة الحروف اللاتينية، ولا بين أ/إ/آ وا، وى وي،
/// وة وه، ولا بالتشكيل، حتى لا تُضاف «python» و«Python » مرتين. القاعدة
/// نفسها في `normalize_skill_title` على الخادم التي تطابق المهارات المكتوبة.
String normalizeSkillTitle(String title) => cleanSkillTitle(
  title
      .toLowerCase()
      .replaceAll(_arabicMarks, '')
      .replaceAll(_alefForms, 'ا')
      .replaceAll('ى', 'ي')
      .replaceAll('ة', 'ه'),
);

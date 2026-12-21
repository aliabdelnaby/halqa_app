/// عوامل نسبة التطابق وأوزانها كما في التصميم، للعرض في «كيف نحسب؟» فقط.
/// الحساب الفعلي مؤجل إلى الخادم.
enum MatchFactor {
  skills(50),
  mutual(30),
  level(20);

  const MatchFactor(this.weight);

  /// الوزن بالنسبة المئوية.
  final int weight;
}

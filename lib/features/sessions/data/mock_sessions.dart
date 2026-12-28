import '../model/session_model.dart';

/// أهداف جلسة «الفيزياء ↔ التصميم»، مشتركة مع طلبها المقبول في المرسلة.
const mockPhysicsDesignGoals = [
  'شرح أساسيات قوانين نيوتن وتطبيقاتها العملية',
  'تصميم ملصق علمي باستخدام مبادئ التباين والألوان',
];

/// معرّف الجلسة الجارية الآن، ولها رسائل الشات الوهمية.
const mockLiveSessionId = 'session-live';

/// الجلسات الوهمية الأولى، ومواعيدها من [now] فتبقى القادمة قادمة دائماً.
/// الأولى جارية منذ ربع ساعة حتى يُجرَّب الشات والتقييم، والثانية هي الطلب
/// المقبول «الفيزياء ↔ التصميم» في الطلبات المرسلة.
List<SessionModel> mockSessions(DateTime now) {
  DateTime at(int days, int hour) =>
      DateTime(now.year, now.month, now.day + days, hour);
  return [
    SessionModel(
      id: mockLiveSessionId,
      peerId: 'mock-1',
      peerName: 'فهد العتيبي',
      peerUsername: 'fahad_design',
      firstSkill: 'Python',
      secondSkill: 'التصميم الجرافيكي',
      startsAt: now.subtract(const Duration(minutes: 15)),
      goals: const ['المتغيرات والأنواع', 'الشروط والحلقات', 'أساسيات الألوان'],
    ),
    // انتهت أمس ولم تُقيَّم: تبقى في القادمة بشارة «بانتظار تقييمك».
    SessionModel(
      id: 'session-unrated',
      peerId: 'peer-turki',
      peerName: 'تركي المطيري',
      peerUsername: 'turki_science',
      firstSkill: 'مهارات الإلقاء',
      secondSkill: 'العلوم',
      startsAt: at(-1, 17),
      goals: const ['تنظيم أفكار العرض', 'تجارب علمية بسيطة'],
    ),
    SessionModel(
      id: 'session-1',
      peerId: 'mock-1',
      peerName: 'فهد العتيبي',
      peerUsername: 'fahad_design',
      firstSkill: 'الفيزياء',
      secondSkill: 'التصميم',
      startsAt: at(3, 16),
      goals: mockPhysicsDesignGoals,
    ),
    SessionModel(
      id: 'session-2',
      peerId: 'peer-majed',
      peerName: 'ماجد السبيعي',
      peerUsername: 'majed_lang',
      firstSkill: 'برمجة Python',
      secondSkill: 'المحادثة الإنجليزية',
      startsAt: at(4, 17),
      goals: const [
        'كتابة أول برنامج بلغة Python',
        'محادثة عن الهوايات اليومية',
      ],
    ),
    SessionModel(
      id: 'session-3',
      peerId: 'peer-turki',
      peerName: 'تركي المطيري',
      peerUsername: 'turki_science',
      firstSkill: 'العلوم',
      secondSkill: 'اللغات',
      startsAt: at(-6, 16),
      status: SessionStatus.completed,
    ),
    SessionModel(
      id: 'session-4',
      peerId: 'peer-majed',
      peerName: 'ماجد السبيعي',
      peerUsername: 'majed_lang',
      firstSkill: 'برمجة Python',
      secondSkill: 'التصميم',
      startsAt: at(-12, 18),
      status: SessionStatus.completed,
    ),
  ];
}

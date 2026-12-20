import '../model/session_model.dart';

/// أهداف جلسة «الفيزياء ↔ التصميم»، مشتركة مع طلبها المقبول في المرسلة.
const mockPhysicsDesignGoals = [
  'شرح أساسيات قوانين نيوتن وتطبيقاتها العملية',
  'تصميم ملصق علمي باستخدام مبادئ التباين والألوان',
];

/// الجلسات الوهمية الأولى، ومواعيدها من اليوم فتبقى القادمة قادمة دائماً.
/// الأولى هي الطلب المقبول «الفيزياء ↔ التصميم» في الطلبات المرسلة.
List<SessionModel> mockSessions(DateTime today) {
  DateTime at(int days, int hour) =>
      DateTime(today.year, today.month, today.day + days, hour);
  return [
    SessionModel(
      id: 'session-1',
      peerName: 'فهد العتيبي',
      firstSkill: 'الفيزياء',
      secondSkill: 'التصميم',
      startsAt: at(3, 16),
      goals: mockPhysicsDesignGoals,
    ),
    SessionModel(
      id: 'session-2',
      peerName: 'ماجد السبيعي',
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
      peerName: 'تركي المطيري',
      firstSkill: 'العلوم',
      secondSkill: 'اللغات',
      startsAt: at(-6, 16),
      status: SessionStatus.completed,
    ),
    SessionModel(
      id: 'session-4',
      peerName: 'ماجد السبيعي',
      firstSkill: 'برمجة Python',
      secondSkill: 'التصميم',
      startsAt: at(-12, 18),
      status: SessionStatus.completed,
    ),
  ];
}

import '../model/session_model.dart';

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
      goals: const [
        SessionGoalModel(
          title: 'شرح أساسيات قوانين نيوتن وتطبيقاتها العملية',
          minutes: 30,
        ),
        SessionGoalModel(
          title: 'تصميم ملصق علمي باستخدام مبادئ التباين والألوان',
          minutes: 30,
        ),
      ],
    ),
    SessionModel(
      id: 'session-2',
      peerName: 'ماجد السبيعي',
      firstSkill: 'برمجة Python',
      secondSkill: 'المحادثة الإنجليزية',
      startsAt: at(4, 17),
      goals: const [
        SessionGoalModel(title: 'كتابة أول برنامج بلغة Python', minutes: 30),
        SessionGoalModel(title: 'محادثة عن الهوايات اليومية', minutes: 30),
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

import '../../auth/model/student_profile_model.dart';
import '../../sessions/data/mock_sessions.dart';
import '../model/exchange_request_item_model.dart';
import '../model/rejection_reason_model.dart';

/// موعد بعد [days] يوماً من [now] في الساعة [hour].
DateTime _at(DateTime now, int days, int hour) =>
    DateTime(now.year, now.month, now.day + days, hour);

/// الطلبات الواردة الوهمية: زميلان من المرحلة نفسها بانتظار الرد.
List<ExchangeRequestItemModel> mockIncomingRequests(DateTime now) => [
  ExchangeRequestItemModel(
    id: 'in-1',
    direction: RequestDirection.incoming,
    peerName: 'عبدالرحمن القحطاني',
    peerStage: EducationStage.secondary,
    peerGrade: 1,
    myTeachSkill: 'برمجة Python',
    myLearnSkill: 'التصميم الجرافيكي',
    startsAt: _at(now, 2, 17),
    goals: const [
      'مبادئ اختيار الألوان والخطوط في التصميم',
      'كتابة أول برنامج بلغة Python يطبع رسالة ترحيب',
    ],
  ),
  ExchangeRequestItemModel(
    id: 'in-2',
    direction: RequestDirection.incoming,
    peerName: 'سلطان الحربي',
    peerStage: EducationStage.secondary,
    peerGrade: 2,
    myTeachSkill: 'العلوم',
    myLearnSkill: 'المحادثة الإنجليزية',
    startsAt: _at(now, 4, 19),
    goals: const [
      'التعريف بالنفس وطرح الأسئلة بالإنجليزية',
      'مراجعة درس الخلية ومكوناتها',
    ],
  ),
];

/// الطلبات المرسلة الوهمية: منتظر ومقبول ومرفوض ومنتهٍ. المقبول هو جلسة «الفيزياء ↔
/// التصميم» نفسها في جلساتي.
List<ExchangeRequestItemModel> mockSentRequests(DateTime now) => [
  ExchangeRequestItemModel(
    id: 'out-1',
    direction: RequestDirection.sent,
    peerName: 'ياسر الدوسري',
    peerStage: EducationStage.secondary,
    peerGrade: 3,
    myTeachSkill: 'برمجة Python',
    myLearnSkill: 'التصميم',
    startsAt: _at(now, 1, 17),
    goals: const [
      'أساسيات المتغيرات والشروط في Python',
      'مبادئ التصميم الأولى: التباين والمحاذاة',
    ],
  ),
  ExchangeRequestItemModel(
    id: 'out-2',
    direction: RequestDirection.sent,
    peerName: 'فهد العتيبي',
    peerStage: EducationStage.secondary,
    peerGrade: 2,
    myTeachSkill: 'الفيزياء',
    myLearnSkill: 'التصميم',
    startsAt: _at(now, 3, 16),
    goals: mockPhysicsDesignGoals,
    status: RequestStatus.accepted,
  ),
  ExchangeRequestItemModel(
    id: 'out-3',
    direction: RequestDirection.sent,
    peerName: 'عمر الزهراني',
    peerStage: EducationStage.secondary,
    peerGrade: 3,
    myTeachSkill: 'العلوم',
    myLearnSkill: 'المونتاج',
    startsAt: _at(now, -4, 16),
    goals: const ['تجربة علمية بسيطة عن الكثافة', 'قص المقاطع وترتيبها'],
    status: RequestStatus.rejected,
    rejection: const RejectionReasonModel(
      reason: RejectionReason.scheduleNotSuitable,
    ),
  ),
  // فات موعده بلا رد، فيظهر «انتهى موعده».
  ExchangeRequestItemModel(
    id: 'out-4',
    direction: RequestDirection.sent,
    peerName: 'نواف السبيعي',
    peerStage: EducationStage.secondary,
    peerGrade: 1,
    myTeachSkill: 'مهارات الإلقاء',
    myLearnSkill: 'الروبوتات',
    startsAt: _at(now, -2, 18),
    goals: const [
      'تقنيات بداية العرض وجذب الانتباه',
      'مكونات الروبوت الأساسية',
    ],
  ),
];

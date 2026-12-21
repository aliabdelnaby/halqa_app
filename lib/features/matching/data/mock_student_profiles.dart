import '../../skills/model/profile_skill_model.dart';

/// وصف وأيقونة كل مهارة في البيانات الوهمية، بنفس أسماء مهارات المقترحين.
const mockSkillDetails = <String, ProfileSkillModel>{
  'التصميم': ProfileSkillModel(
    title: 'التصميم',
    description: 'تنسيق العروض التقديمية والملصقات الدراسية بأسلوب منظم وواضح.',
    iconKey: 'palette',
  ),
  'الخط العربي': ProfileSkillModel(
    title: 'الخط العربي',
    description: 'أساسيات خط الرقعة والنسخ وتحسين جمال الكتابة اليدوية.',
    iconKey: 'draw',
  ),
  'برمجة Python': ProfileSkillModel(
    title: 'برمجة Python',
    description: 'أساسيات التفكير المنطقي وبناء المشاريع البرمجية المبسطة.',
    iconKey: 'code',
  ),
  'اللغة الإنجليزية': ProfileSkillModel(
    title: 'اللغة الإنجليزية',
    description: 'القواعد الأساسية وتوسيع المفردات بأمثلة من المنهج.',
    iconKey: 'translate',
  ),
  'المحادثة': ProfileSkillModel(
    title: 'المحادثة',
    description: 'التدرب على الحوار اليومي بالإنجليزية بثقة ونطق صحيح.',
    iconKey: 'speaking',
  ),
  'الرياضيات': ProfileSkillModel(
    title: 'الرياضيات',
    description: 'فهم المسائل خطوة بخطوة والاستعداد للاختبارات.',
    iconKey: 'calculate',
  ),
  'المونتاج': ProfileSkillModel(
    title: 'المونتاج',
    description:
        'تحرير المقاطع التعليمية القصيرة وإضافة النصوص والمؤثرات الصوتية.',
    iconKey: 'video',
  ),
  'اللغات': ProfileSkillModel(
    title: 'اللغات',
    description: 'طرق عملية لحفظ المفردات وتعلم لغة جديدة بانتظام.',
    iconKey: 'translate',
  ),
  'العروض التفاعلية': ProfileSkillModel(
    title: 'العروض التفاعلية',
    description: 'تصميم عروض تقديمية تفاعلية تشد انتباه الزملاء.',
    iconKey: 'slideshow',
  ),
  'الروبوتات': ProfileSkillModel(
    title: 'الروبوتات',
    description: 'تجميع الروبوتات البسيطة وبرمجة حركتها بالحساسات.',
    iconKey: 'robot',
  ),
  'الفيزياء': ProfileSkillModel(
    title: 'الفيزياء',
    description: 'فهم قوانين الحركة وحل مسائلها بخطوات واضحة.',
    iconKey: 'science',
  ),
  'العلوم': ProfileSkillModel(
    title: 'العلوم',
    description: 'فهم التجارب العلمية وربط المفاهيم بالحياة اليومية.',
    iconKey: 'science',
  ),
  'التصميم الجرافيكي': ProfileSkillModel(
    title: 'التصميم الجرافيكي',
    description: 'اختيار الألوان والخطوط وتصميم الشعارات والملصقات.',
    iconKey: 'design',
  ),
  'التصوير': ProfileSkillModel(
    title: 'التصوير',
    description: 'أساسيات الإضاءة وزوايا التصوير بالجوال.',
    iconKey: 'camera',
  ),
  'صناعة الفيديو': ProfileSkillModel(
    title: 'صناعة الفيديو',
    description: 'كتابة فكرة المقطع وتصويره وإخراجه بشكل مرتب.',
    iconKey: 'video',
  ),
  'الرياضيات والجبر': ProfileSkillModel(
    title: 'الرياضيات والجبر',
    description: 'حل المعادلات وتبسيط العبارات الجبرية بطرق سهلة.',
    iconKey: 'calculate',
  ),
  'الرسم الرقمي': ProfileSkillModel(
    title: 'الرسم الرقمي',
    description: 'الرسم على الجهاز اللوحي واستخدام الطبقات والألوان.',
    iconKey: 'brush',
  ),
};

/// ما يكمل الملف العام لكل مقترح: النبذة والجلسات المكتملة والنقاط.
const mockProfileExtras = <String, (String bio, int sessions, int points)>{
  'mock-1': (
    'أحب التصميم والخط العربي، وأسعد بمشاركة ما أتعلمه مع زملائي في جلسات تعاونية منظمة.',
    12,
    340,
  ),
  'mock-2': (
    'أحب اللغة الإنجليزية والمحادثة، وأبحث عن زميل يساعدني في الرياضيات والمونتاج.',
    8,
    210,
  ),
  'mock-3': (
    'أحب بناء الروبوتات وتصميم العروض التفاعلية، وأرغب في تقوية فهمي للفيزياء.',
    15,
    420,
  ),
  'mock-4': (
    'أصمم الشعارات والملصقات، وأحلم بصناعة مقاطع فيديو تعليمية مميزة.',
    5,
    130,
  ),
  'mock-5': (
    'أحب الرياضيات وحل المسائل، وأريد تعلم الرسم الرقمي وتقوية العلوم.',
    10,
    290,
  ),
};

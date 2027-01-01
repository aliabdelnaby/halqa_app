-- حلقة: بيانات العرض (ليست migration، ولا تُطبَّق على المشروع تلقائياً).
--
-- الخطوات:
-- 1) من لوحة Supabase: Authentication ← Users ← Add user ← Create new user،
--    مع تفعيل «Auto Confirm User»، لكل بريد من الستة التالية وبكلمة مرور
--    تختارها أنت (لا تُكتب هنا):
--      khalid@halqa.demo   fahad@halqa.demo   saud@halqa.demo
--      omar@halqa.demo     noura@halqa.demo   sara@halqa.demo
-- 2) افتح SQL Editor والصق هذا الملف كاملاً وشغّله.
-- 3) ادخل من التطبيق باسم المستخدم (مثل khalid_dev) وكلمة المرور.
--
-- الملف يُعاد تشغيله بأمان: يمسح بيانات الحسابات الستة ويبنيها من جديد
-- بمواعيد محسوبة من وقت التشغيل. شغّله قبل العرض مباشرة حتى تكون جلسة
-- خالد وفهد «جارية الآن» فيُجرَّب الشات والتقييم أمام اللجنة.
--
-- الحسابات (كلها في المرحلة المتوسطة):
--   خالد  khalid_dev    الحساب الرئيسي للعرض
--   فهد   fahad_design  تطابق متبادل مع خالد
--   سعود  saud_en       تطابق أحادي (يعلّم الإنجليزية)
--   عمر   omar_math     أرسل لخالد طلباً جديداً، وعليه بلاغ، ومهارة للمراجعة
--   نورة  noura_ar      طالبة: طلب دعم لتعديل الصف (قيد المراجعة)
--   سارة  sara_en       طالبة: تطابق متبادل مع نورة

begin;

-- المشغّلات تتحقق من المواعيد (مستقبلية فقط) وتكتب الإشعارات، وبيانات
-- العرض فيها جلسات سابقة؛ فتُوقف مؤقتاً داخل هذه المعاملة فقط.
alter table public.profiles disable trigger user;
alter table public.skills disable trigger user;
alter table public.exchange_requests disable trigger user;
alter table public.sessions disable trigger user;
alter table public.session_messages disable trigger user;
alter table public.session_ratings disable trigger user;
alter table public.support_requests disable trigger user;

do $$
declare
  k uuid; f uuid; s uuid; o uuid; n uuid; sa uuid;
  ids uuid[];
  r uuid; ses uuid; live uuid; past_os uuid;
  tz constant text := 'Asia/Riyadh';
  -- «يوم + ساعة» بتوقيت السعودية.
  d date := (now() at time zone 'Asia/Riyadh')::date;
  c jsonb;
begin
  select id into k from auth.users where lower(email) = 'khalid@halqa.demo';
  select id into f from auth.users where lower(email) = 'fahad@halqa.demo';
  select id into s from auth.users where lower(email) = 'saud@halqa.demo';
  select id into o from auth.users where lower(email) = 'omar@halqa.demo';
  select id into n from auth.users where lower(email) = 'noura@halqa.demo';
  select id into sa from auth.users where lower(email) = 'sara@halqa.demo';
  if k is null or f is null or s is null or o is null or n is null or sa is null then
    raise exception 'أنشئ الحسابات الستة أولاً من Authentication ← Users (انظر أعلى الملف)';
  end if;
  ids := array[k, f, s, o, n, sa];

  -- ─── مسح بيانات العرض السابقة ───
  delete from public.notifications where recipient_id = any(ids);
  delete from public.sessions where sender_id = any(ids) or receiver_id = any(ids);
  delete from public.exchange_requests where sender_id = any(ids) or receiver_id = any(ids);
  delete from public.skills where owner_id = any(ids);
  delete from public.availability_slots where owner_id = any(ids);
  delete from public.student_reports where reporter_id = any(ids) or reported_id = any(ids);
  delete from public.support_requests where requester_id = any(ids);
  delete from public.blocks where blocker_id = any(ids) or blocked_id = any(ids);

  -- ─── الملفات ───
  insert into public.profiles (id, username, display_name, bio, school_name,
      stage, grade, consents_accepted_at, monthly_goal, suspended_at)
  values
    (k, 'khalid_dev', 'خالد الشهري', 'أحب البرمجة والفيزياء، وأريد أن أتعلم التصميم والإنجليزية.', 'متوسطة الرواد', 'intermediate', 2, now() - interval '40 days', 4, null),
    (f, 'fahad_design', 'فهد العتيبي', 'مصمم صغير، أرسم الشعارات وأتعلم البرمجة.', null, 'intermediate', 2, now() - interval '38 days', null, null),
    (s, 'saud_en', 'سعود القحطاني', 'أتحدث الإنجليزية بطلاقة وأحتاج مساعدة في الرياضيات.', null, 'intermediate', 3, now() - interval '35 days', null, null),
    (o, 'omar_math', 'عمر الدوسري', 'الرياضيات متعتي، وأريد فهم الفيزياء أكثر.', null, 'intermediate', 2, now() - interval '30 days', null, null),
    (n, 'noura_ar', 'نورة الحربي', 'أحب القراءة والكتابة بالعربية.', null, 'intermediate', 2, now() - interval '25 days', null, null),
    (sa, 'sara_en', 'سارة المالكي', 'أتعلم العربية وأعلّم الإنجليزية.', null, 'intermediate', 2, now() - interval '24 days', null, null)
  on conflict (id) do update set
    username = excluded.username, display_name = excluded.display_name,
    bio = excluded.bio, school_name = excluded.school_name,
    stage = excluded.stage, grade = excluded.grade, role = 'student',
    consents_accepted_at = excluded.consents_accepted_at,
    monthly_goal = excluded.monthly_goal, suspended_at = null,
    show_in_matching = true;

  insert into public.student_private (id, gender, birth_date) values
    (k, 'male', date '2013-05-10'), (f, 'male', date '2013-08-20'),
    (s, 'male', date '2012-09-01'), (o, 'male', date '2013-11-03'),
    (n, 'female', date '2013-04-01'), (sa, 'female', date '2013-09-15')
  on conflict (id) do update set
    gender = excluded.gender, birth_date = excluded.birth_date;

  -- ─── المهارات ───
  insert into public.skills (owner_id, kind, subject_id, custom_title, level, lessons, reviewed_at) values
    (k, 'teach', 'computer', null, 'advanced', 'أساسيات Python: المتغيرات والشروط والحلقات', null),
    (k, 'teach', 'physics', null, 'intermediate', 'قوانين نيوتن والحركة', null),
    (k, 'learn', 'digital_design', null, 'beginner', null, null),
    (k, 'learn', 'english', null, 'beginner', null, null),
    (f, 'teach', 'digital_design', null, 'advanced', 'الألوان والخطوط وتصميم الشعارات', null),
    (f, 'teach', 'english', null, 'intermediate', 'المحادثة اليومية', null),
    (f, 'learn', 'computer', null, 'beginner', null, null),
    (s, 'teach', 'english', null, 'advanced', 'القواعد والمحادثة والكتابة', null),
    (s, 'learn', 'math', null, 'beginner', null, null),
    (o, 'teach', 'math', null, 'advanced', 'المعادلات والهندسة', null),
    (o, 'learn', 'physics', null, 'beginner', null, null),
    (n, 'teach', 'arabic', null, 'advanced', 'النحو والتعبير الكتابي', null),
    (n, 'learn', 'english', null, 'beginner', null, null),
    (sa, 'teach', 'english', null, 'intermediate', 'المفردات والمحادثة', null),
    (sa, 'learn', 'arabic', null, 'beginner', null, null);
  -- مهارة مكتوبة بـ«أخرى» لم يراجعها المدير: تظهر في «المهارات» عنده.
  insert into public.skills (owner_id, kind, custom_title, level, lessons, created_at)
  values (o, 'teach', 'الخط العربي', 'intermediate', 'خط الرقعة والنسخ', now() - interval '3 hours');

  insert into public.availability_slots (owner_id, weekday, period) values
    (k, 7, 'lateAfternoon'), (k, 2, 'evening'), (k, 4, 'lateAfternoon'),
    (f, 7, 'lateAfternoon'), (f, 3, 'evening'),
    (s, 1, 'afternoon'), (s, 4, 'evening');

  -- ─── التبادلات المكتملة لخالد (ثلاثة أسابيع متتالية) ───
  -- 1) خالد ← فهد قبل 21 يوماً.
  insert into public.exchange_requests (sender_id, receiver_id, teach_skill, learn_skill, starts_at, goals, status, responded_at, created_at)
  values (k, f, 'الحاسب وتقنية المعلومات', 'التصميم الرقمي', ((d - 21) + time '17:00') at time zone tz,
    array['أساسيات Python: المتغيرات والشروط', 'مبادئ التصميم: الألوان والخطوط'], 'accepted', now() - interval '23 days', now() - interval '24 days')
  returning id into r;
  insert into public.sessions (request_id, sender_id, receiver_id, first_skill, second_skill, starts_at, goals, status, completed_at, created_at)
  select r, k, f, teach_skill, learn_skill, starts_at, goals, 'completed', starts_at + interval '65 minutes', responded_at
  from public.exchange_requests where id = r returning id into ses;
  insert into public.session_messages (session_id, sender_id, kind, body, created_at)
  select ses, m.who, 'text', m.body, x.starts_at + m.delay
  from public.sessions x, (values
    (k, 'السلام عليكم فهد، جاهز نبدأ؟', interval '1 minute'),
    (f, 'وعليكم السلام، جاهز 👍', interval '2 minutes'),
    (k, 'نبدأ بالمتغيرات: المتغير صندوق نحفظ فيه قيمة، مثل name = "فهد"', interval '4 minutes'),
    (f, 'فهمت، وكيف أكتب شرط؟', interval '12 minutes'),
    (k, 'نستخدم if ثم الشرط ثم نقطتين، وتحتها الأوامر بمسافة', interval '13 minutes'),
    (f, 'دوري الحين: أهم شيء في التصميم تختار لونين أساسيين فقط', interval '35 minutes'),
    (k, 'شكرًا فهد، استفدت كثير!', interval '62 minutes')
  ) as m(who, body, delay) where x.id = ses;
  insert into public.session_ratings (session_id, rater_id, stars, tags, created_at) values
    (ses, k, 5, array['clearExplanation', 'patient'], now() - interval '21 days'),
    (ses, f, 5, array['clearExplanation', 'punctual', 'goalsMet'], now() - interval '21 days');

  -- 2) فهد ← خالد قبل 14 يوماً.
  insert into public.exchange_requests (sender_id, receiver_id, teach_skill, learn_skill, starts_at, goals, status, responded_at, created_at)
  values (f, k, 'اللغة الإنجليزية', 'الحاسب وتقنية المعلومات', ((d - 14) + time '18:00') at time zone tz,
    array['المحادثة اليومية', 'الحلقات في Python'], 'accepted', now() - interval '16 days', now() - interval '17 days')
  returning id into r;
  insert into public.sessions (request_id, sender_id, receiver_id, first_skill, second_skill, starts_at, goals, status, completed_at, created_at)
  select r, f, k, teach_skill, learn_skill, starts_at, goals, 'completed', starts_at + interval '62 minutes', responded_at
  from public.exchange_requests where id = r returning id into ses;
  insert into public.session_ratings (session_id, rater_id, stars, tags, created_at) values
    (ses, k, 5, array['punctual', 'usefulMaterials'], now() - interval '14 days'),
    (ses, f, 4, array['clearExplanation'], now() - interval '14 days');

  -- 3) سعود ← خالد قبل 7 أيام.
  insert into public.exchange_requests (sender_id, receiver_id, teach_skill, learn_skill, starts_at, goals, status, responded_at, created_at)
  values (s, k, 'اللغة الإنجليزية', 'الفيزياء', ((d - 7) + time '16:00') at time zone tz,
    array['قواعد الأزمنة', 'قوانين نيوتن'], 'accepted', now() - interval '9 days', now() - interval '10 days')
  returning id into r;
  insert into public.sessions (request_id, sender_id, receiver_id, first_skill, second_skill, starts_at, goals, status, completed_at, created_at)
  select r, s, k, teach_skill, learn_skill, starts_at, goals, 'completed', starts_at + interval '61 minutes', responded_at
  from public.exchange_requests where id = r returning id into ses;
  insert into public.session_ratings (session_id, rater_id, stars, tags, created_at) values
    (ses, k, 5, array['clearExplanation', 'goalsMet'], now() - interval '7 days'),
    (ses, s, 5, array['patient', 'punctual'], now() - interval '7 days');

  -- ─── جلسة خالد وفهد «جارية الآن» (بدأت مع بداية الساعة الحالية) ───
  insert into public.exchange_requests (sender_id, receiver_id, teach_skill, learn_skill, starts_at, goals, status, responded_at, created_at)
  values (k, f, 'الحاسب وتقنية المعلومات', 'التصميم الرقمي', date_trunc('hour', now()),
    array['مشروع Python صغير: آلة حاسبة', 'تصميم شعار بسيط'], 'accepted', now() - interval '2 days', now() - interval '3 days')
  returning id into r;
  insert into public.sessions (request_id, sender_id, receiver_id, first_skill, second_skill, starts_at, goals, status, created_at)
  select r, k, f, teach_skill, learn_skill, starts_at, goals, 'upcoming', responded_at
  from public.exchange_requests where id = r returning id into live;
  insert into public.session_messages (session_id, sender_id, kind, body, created_at)
  select live, m.who, 'text', m.body, least(now(), date_trunc('hour', now()) + m.delay)
  from (values
    (f, 'هلا خالد، أنا جاهز للجلسة 👋', interval '0 minutes'),
    (f, 'جهزت برنامج التصميم وفتحته', interval '1 minute')
  ) as m(who, body, delay);

  -- ─── جلسة قادمة غداً: فهد ← خالد ───
  insert into public.exchange_requests (sender_id, receiver_id, teach_skill, learn_skill, starts_at, goals, status, responded_at, created_at)
  values (f, k, 'التصميم الرقمي', 'الحاسب وتقنية المعلومات', ((d + 1) + time '18:00') at time zone tz,
    array['تصميم بطاقة تهنئة', 'الدوال في Python'], 'accepted', now() - interval '1 day', now() - interval '1 day 4 hours')
  returning id into r;
  insert into public.sessions (request_id, sender_id, receiver_id, first_skill, second_skill, starts_at, goals, status, created_at)
  select r, f, k, teach_skill, learn_skill, starts_at, goals, 'upcoming', responded_at
  from public.exchange_requests where id = r;

  -- ─── طلبات منتظرة ───
  -- وارد لخالد من عمر (يظهر في «الواردة» وعدّاد حسابي).
  insert into public.exchange_requests (sender_id, receiver_id, teach_skill, learn_skill, starts_at, goals, message, created_at)
  values (o, k, 'الرياضيات', 'الفيزياء', ((d + 2) + time '18:00') at time zone tz,
    array['المعادلات من الدرجة الأولى', 'قوانين الحركة'], 'أهلًا خالد، شفت إنك متقن الفيزياء، وأقدر أساعدك في الرياضيات.', now() - interval '2 hours')
  returning id into r;
  perform public.notify(k, 'newRequest', r::text, jsonb_build_object(
    'peer_username', 'omar_math', 'my_teach_skill', 'الفيزياء', 'my_learn_skill', 'الرياضيات',
    'session_at', ((d + 2) + time '18:00') at time zone tz));
  update public.notifications set created_at = now() - interval '2 hours' where target_id = r::text;

  -- مرسل من خالد لسعود.
  insert into public.exchange_requests (sender_id, receiver_id, teach_skill, learn_skill, starts_at, goals, created_at)
  values (k, s, 'الفيزياء', 'اللغة الإنجليزية', ((d + 3) + time '17:00') at time zone tz,
    array['كتابة فقرة قصيرة بالإنجليزية', 'السرعة والتسارع'], now() - interval '5 hours');

  -- مرفوض سابقاً (يظهر في «المرسلة» بسببه).
  insert into public.exchange_requests (sender_id, receiver_id, teach_skill, learn_skill, starts_at, goals, status, rejection_reason, responded_at, created_at)
  values (k, o, 'الحاسب وتقنية المعلومات', 'الرياضيات', ((d - 10) + time '19:00') at time zone tz,
    array['مقدمة في البرمجة'], 'rejected', 'scheduleNotSuitable', now() - interval '12 days', now() - interval '13 days');

  -- ─── عمر وسعود: جلسة سابقة فيها طلب حساب خارجي، وبلاغ مفتوح ───
  insert into public.exchange_requests (sender_id, receiver_id, teach_skill, learn_skill, starts_at, goals, status, responded_at, created_at)
  values (o, s, 'الرياضيات', 'اللغة الإنجليزية', ((d - 4) + time '17:00') at time zone tz,
    array['الكسور والنسب', 'المحادثة اليومية'], 'accepted', now() - interval '6 days', now() - interval '7 days')
  returning id into r;
  insert into public.sessions (request_id, sender_id, receiver_id, first_skill, second_skill, starts_at, goals, status, completed_at, created_at)
  select r, o, s, teach_skill, learn_skill, starts_at, goals, 'completed', starts_at + interval '60 minutes', responded_at
  from public.exchange_requests where id = r returning id into past_os;
  insert into public.session_messages (session_id, sender_id, kind, body, created_at)
  select past_os, m.who, 'text', m.body, x.starts_at + m.delay
  from public.sessions x, (values
    (o, 'مرحبا سعود، نبدأ بالكسور؟', interval '1 minute'),
    (s, 'تمام، تفضل', interval '2 minutes'),
    (o, 'بصراحة الشرح هنا صعب، أعطني حسابك في سناب نكمل هناك', interval '20 minutes'),
    (s, 'لا، خلّنا داخل التطبيق أفضل', interval '21 minutes'),
    (o, 'براحتك', interval '22 minutes')
  ) as m(who, body, delay) where x.id = past_os;
  insert into public.session_ratings (session_id, rater_id, stars, tags, note, created_at) values
    (past_os, s, 2, array['other'], 'طلب مني حسابي في تطبيق آخر', now() - interval '4 days'),
    (past_os, o, 4, array['punctual'], null, now() - interval '4 days');
  insert into public.student_reports (reporter_id, reported_id, reason, note, created_at)
  values (s, o, 'personalDataRequest', 'طلب حسابي في سناب أثناء الجلسة', now() - interval '4 days');

  -- ─── طلبات الدعم ───
  insert into public.support_requests (requester_id, type, subject, details, created_at)
  values (n, 'technicalIssue', 'تعديل الصف الدراسي',
    'سجلت بالخطأ في الصف الثاني المتوسط وأنا في الصف الثالث، أرجو التعديل.', now() - interval '1 day');
  insert into public.support_requests (requester_id, type, subject, details, status, admin_reply, created_at, resolved_at)
  values (k, 'inquiry', 'تغيير موعد جلسة',
    'هل أقدر أغيّر موعد جلسة بعد ما قبلها زميلي؟', 'resolved',
    'أهلًا خالد، ألغِ الجلسة قبل موعدها من «جلساتي» مع ذكر السبب، ثم أرسل طلبًا جديدًا بالموعد المناسب.',
    now() - interval '6 days', now() - interval '5 days')
  returning id into r;

  -- ─── إشعارات خالد (الأحدث غير مقروء) ───
  insert into public.notifications (recipient_id, type, target_id, payload, is_read, created_at) values
    (k, 'requestAccepted', live::text, jsonb_build_object('peer_username', 'fahad_design',
      'my_teach_skill', 'الحاسب وتقنية المعلومات', 'my_learn_skill', 'التصميم الرقمي',
      'session_at', date_trunc('hour', now())), false, now() - interval '2 days'),
    (k, 'reportUpdate', r::text, jsonb_build_object('has_reply', true), true, now() - interval '5 days'),
    (k, 'pointsEarned', ses::text, jsonb_build_object('points', 100), true, now() - interval '7 days'),
    (f, 'requestAccepted', live::text, jsonb_build_object('peer_username', 'khalid_dev',
      'my_teach_skill', 'التصميم الرقمي', 'my_learn_skill', 'الحاسب وتقنية المعلومات',
      'session_at', date_trunc('hour', now())), true, now() - interval '2 days');

  -- «تطابق كامل» بالنسبة التي يحسبها الخادم فعلاً.
  c := public.match_candidates_for(k, f) -> 0;
  if c is not null then
    insert into public.notifications (recipient_id, type, target_id, payload, is_read, created_at)
    values (k, 'fullMatch', f::text, jsonb_build_object('peer_username', 'fahad_design',
      'match_score', (c ->> 'skills_score')::int + (c ->> 'mutual_score')::int + (c ->> 'level_score')::int),
      true, now() - interval '30 days');
  end if;
end $$;

alter table public.profiles enable trigger user;
alter table public.skills enable trigger user;
alter table public.exchange_requests enable trigger user;
alter table public.sessions enable trigger user;
alter table public.session_messages enable trigger user;
alter table public.session_ratings enable trigger user;
alter table public.support_requests enable trigger user;

commit;

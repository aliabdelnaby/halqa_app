-- حلقة: التطابق الذكي والملف العام للزميل.
-- القواعد الثابتة: الجنس نفسه، والمرحلة نفسها، وفارق العمر 24 شهراً على
-- الأكثر، وبلا حظر، وظاهر في التطابقات، وأكمل تسجيله، ويعلّم مهارة أريد
-- تعلمها. security definer لأن تاريخ الميلاد لا يُقرأ لغير صاحبه، والدوال
-- لا تعيد إلا البيانات العامة.
--
-- النسبة مؤقتة بأوزان «كيف نحسب؟» (50/30/20) حتى تُعتمد الأوزان النهائية:
--   المهارات 50 × (مهاراتي للتعلم التي يعلّمها ÷ كل مهاراتي للتعلم)،
--   والتبادل المتبادل 30 إن كان يريد تعلم مهارة أعلّمها،
--   والمستوى 20 لمتقدم و14 لمتوسط و8 لمبتدئ (أعلى مستوى فيما يعلّمني).
-- TODO(matching): الأوزان وحساب كل عامل قرار مؤجل.

-- المادة نفسها: معرّف القائمة، أو النص المكتوب بلا اعتبار لحالة الحروف.
create function public.skill_key(p_subject text, p_custom text)
returns text
language sql immutable set search_path = ''
as $$ select coalesce(p_subject, lower(p_custom)); $$;

-- أرقام طالب للعرض: التبادلات المكتملة، والنقاط، ومتوسط ما تلقاه من تقييم.
create function public.student_stats(p_user uuid)
returns table (exchanges int, points int, rating numeric)
language sql stable security definer set search_path = ''
as $$
  with done as (
    select s.id from public.sessions s
    where s.status = 'completed' and p_user in (s.sender_id, s.receiver_id)
  )
  select
    (select count(*)::int from done),
    -- TODO(points): 100 لكل تبادل مؤقتاً كما في account_stats.
    (select count(*)::int * 100 from done),
    (select round(avg(r.stars), 1) from public.session_ratings r
      where r.session_id in (select id from done) and r.rater_id <> p_user);
$$;

revoke execute on function public.student_stats(uuid)
  from public, anon, authenticated;

-- مهارات طالب كمصفوفة JSON بالترتيب الذي أضافها به.
create function public.skills_json(p_user uuid, p_kind text)
returns jsonb
language sql stable security definer set search_path = ''
as $$
  select coalesce(jsonb_agg(jsonb_build_object(
    'subject_id', s.subject_id, 'custom_title', s.custom_title,
    'level', s.level, 'lessons', s.lessons) order by s.created_at), '[]')
  from public.skills s where s.owner_id = p_user and s.kind = p_kind;
$$;

revoke execute on function public.skills_json(uuid, text)
  from public, anon, authenticated;

-- المقترحون للطالب الحالي مرتبين بالنسبة ثم قرب الصف، أو مقترح واحد
-- بـ [p_student] لصفحة التفاصيل.
create function public.match_candidates(p_student uuid default null)
returns jsonb
language sql stable security definer set search_path = ''
as $$
  with me as (
    select p.id, p.stage, p.grade, sp.gender, sp.birth_date
    from public.profiles p join public.student_private sp on sp.id = p.id
    where p.id = auth.uid()
  ),
  my_learn as (
    select public.skill_key(subject_id, custom_title) as k
    from public.skills where owner_id = auth.uid() and kind = 'learn'
  ),
  my_teach as (
    select public.skill_key(subject_id, custom_title) as k,
      subject_id, custom_title, level, created_at
    from public.skills where owner_id = auth.uid() and kind = 'teach'
  ),
  cands as (
    select p.id, p.display_name, p.username, p.stage, p.grade
    from me, public.profiles p
    join public.student_private sp on sp.id = p.id
    where p.id <> me.id
      and (p_student is null or p.id = p_student)
      and p.show_in_matching and p.consents_accepted_at is not null
      and p.stage = me.stage and sp.gender = me.gender
      and sp.birth_date between me.birth_date - interval '24 months'
                            and me.birth_date + interval '24 months'
      and not public.is_blocked_between(me.id, p.id)
  ),
  scored as (
    select c.*,
      -- أفضل مهارة يعلّمني إياها (الأعلى مستوى).
      (select jsonb_build_object('subject_id', s.subject_id,
          'custom_title', s.custom_title, 'level', s.level)
        from public.skills s
        where s.owner_id = c.id and s.kind = 'teach'
          and public.skill_key(s.subject_id, s.custom_title)
            in (select k from my_learn)
        order by array_position(
          array['advanced', 'intermediate', 'beginner'], s.level), s.created_at
        limit 1) as learn_from,
      (select count(*) from public.skills s
        where s.owner_id = c.id and s.kind = 'teach'
          and public.skill_key(s.subject_id, s.custom_title)
            in (select k from my_learn)) as hits,
      -- مهارة أعلّمها له (للمتبادل).
      (select jsonb_build_object('subject_id', t.subject_id,
          'custom_title', t.custom_title, 'level', t.level)
        from my_teach t
        where t.k in (select public.skill_key(s.subject_id, s.custom_title)
          from public.skills s where s.owner_id = c.id and s.kind = 'learn')
        order by t.created_at limit 1) as you_teach
    from cands c
  ),
  result as (
    select s.*, st.exchanges, st.rating,
      abs(s.grade - (select grade from me)) as grade_gap,
      round(50.0 * s.hits / greatest((select count(*) from my_learn), 1))::int
        as skills_score,
      case when s.you_teach is null then 0 else 30 end as mutual_score,
      case s.learn_from ->> 'level'
        when 'advanced' then 20 when 'intermediate' then 14 else 8
      end as level_score
    from scored s, public.student_stats(s.id) st
    where s.learn_from is not null
  )
  select coalesce(jsonb_agg(jsonb_build_object(
      'id', r.id, 'display_name', r.display_name, 'username', r.username,
      'stage', r.stage, 'grade', r.grade,
      -- جنس المقترح هو جنسي دائماً، فلا يكشف شيئاً.
      'gender', (select gender from me),
      'teaches', public.skills_json(r.id, 'teach'),
      'learns', public.skills_json(r.id, 'learn'),
      'learn_from', r.learn_from, 'you_teach', r.you_teach,
      'skills_score', r.skills_score, 'mutual_score', r.mutual_score,
      'level_score', r.level_score,
      'rating', r.rating, 'completed_exchanges', r.exchanges)
    order by r.skills_score + r.mutual_score + r.level_score desc,
      r.grade_gap), '[]')
  from result r;
$$;

revoke execute on function public.match_candidates(uuid) from public, anon;
grant execute on function public.match_candidates(uuid) to authenticated;

-- الملف العام لزميل من الجنس نفسه غير محظور (من التطابقات أو الجلسات).
-- لا يعيد تاريخ الميلاد ولا العمر ولا الجنس ولا وسائل التواصل.
create function public.student_public_profile(p_student uuid)
returns jsonb
language sql stable security definer set search_path = ''
as $$
  select jsonb_build_object(
    'id', p.id, 'display_name', p.display_name, 'username', p.username,
    'stage', p.stage, 'grade', p.grade, 'bio', coalesce(p.bio, ''),
    'teaches', public.skills_json(p.id, 'teach'),
    'learns', public.skills_json(p.id, 'learn'),
    'completed_sessions', st.exchanges, 'points', st.points)
  from public.profiles p, public.student_stats(p.id) st
  where p.id = p_student and p.id <> auth.uid()
    and public.same_gender(p.id)
    and not public.is_blocked_between(auth.uid(), p.id);
$$;

revoke execute on function public.student_public_profile(uuid)
  from public, anon;
grant execute on function public.student_public_profile(uuid)
  to authenticated;

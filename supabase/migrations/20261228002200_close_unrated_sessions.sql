-- حلقة: إغلاق الجلسة التي لم يقيّمها الطرفان بعد يوم من نهايتها.
-- من قيّم يحصل على التبادل ونقاطه (100) وإشعار «نقاط جديدة»، ومن لم يقيّم
-- لا يحصل على شيء ولا يستطيع التقييم بعدها (submit_rating يقبل القادمة فقط).
-- لذلك صار التبادل يُحسب للطالب متى اكتملت الجلسة وقيّمها هو؛ وهذا لا يغيّر
-- شيئاً قبل الإغلاق لأن الاكتمال كان يتطلب تقييم الطرفين.

create or replace function public.account_stats()
returns table (
  exchanges_count int,
  achievement_points int,
  rating numeric,
  incoming_requests_count int
)
language sql stable security definer set search_path = ''
as $$
  with me as (select auth.uid() as id),
  done as (
    select s.id from public.sessions s, me
    where s.status = 'completed' and me.id in (s.sender_id, s.receiver_id)
      -- لا يُحسب التبادل إلا لمن قيّم (الإغلاق التلقائي يكمل الجلسة للمقيّم).
      and exists (select 1 from public.session_ratings r
        where r.session_id = s.id and r.rater_id = me.id)
  )
  select
    (select count(*)::int from done),
    -- 100 نقطة لكل تبادل مكتمل، كما يعرضها سجل النقاط الحالي.
    (select count(*)::int * 100 from done),
    (select round(avg(r.stars), 1) from public.session_ratings r, me
      where r.session_id in (select id from done) and r.rater_id <> me.id),
    (select count(*)::int from public.exchange_requests q, me
      where q.receiver_id = me.id and q.status = 'pending'
        and q.starts_at > now());
$$;

create or replace function public.student_stats(p_user uuid)
returns table (exchanges int, points int, rating numeric)
language sql stable security definer set search_path = ''
as $$
  with done as (
    select s.id from public.sessions s
    where s.status = 'completed' and p_user in (s.sender_id, s.receiver_id)
      -- لا يُحسب التبادل إلا لمن قيّم (الإغلاق التلقائي يكمل الجلسة للمقيّم).
      and exists (select 1 from public.session_ratings r
        where r.session_id = s.id and r.rater_id = p_user)
  )
  select
    (select count(*)::int from done),
    -- 100 نقطة لكل تبادل، كما في account_stats.
    (select count(*)::int * 100 from done),
    (select round(avg(r.stars), 1) from public.session_ratings r
      where r.session_id in (select id from done) and r.rater_id <> p_user);
$$;

create or replace function public.my_achievements()
returns jsonb
language sql stable security definer set search_path = ''
as $$
  with me as (select auth.uid() as id),
  done as (
    select s.*, (s.sender_id = me.id) as i_sent
    from public.sessions s, me
    where s.status = 'completed' and me.id in (s.sender_id, s.receiver_id)
      -- لا يُحسب التبادل إلا لمن قيّم (الإغلاق التلقائي يكمل الجلسة للمقيّم).
      and exists (select 1 from public.session_ratings r
        where r.session_id = s.id and r.rater_id = me.id)
  ),
  -- أسابيع فيها تبادل مكتمل بتوقيت السعودية، وكل سلسلة متصلة لها رقم واحد.
  weeks as (
    select distinct date_trunc('week', completed_at at time zone 'Asia/Riyadh')
      as week
    from done
  ),
  streaks as (
    select count(*) as len
    from (
      select week - make_interval(weeks => row_number() over (order by week)::int)
        as streak
      from weeks
    ) w
    group by streak
  ),
  stats as (
    select
      (select count(*)::int from done) as total,
      (select coalesce(max(len), 0)::int from streaks) as best_streak
  )
  select jsonb_build_object(
    'exchanges', coalesce((
      select jsonb_agg(jsonb_build_object(
        'id', d.id,
        -- الزميل المحذوف بلا اسم، ويبقى تبادله في السجل والنقاط.
        'peer_username', coalesce(p.username, ''),
        'taught_skill', case when d.i_sent then d.first_skill
                        else d.second_skill end,
        'learned_skill', case when d.i_sent then d.second_skill
                         else d.first_skill end,
        'completed_at', coalesce(d.completed_at, d.starts_at),
        'points', 100
      ) order by coalesce(d.completed_at, d.starts_at) desc)
      from done d
      left join public.profiles p on p.id =
        case when d.i_sent then d.receiver_id else d.sender_id end
    ), '[]'::jsonb),
    'badges', jsonb_build_array(
      jsonb_build_object('badge', 'firstExchange', 'is_earned', st.total >= 1),
      -- كل تبادل مكتمل فيه جلسة تعليم من الطالب.
      jsonb_build_object('badge', 'inspiringTeacher', 'is_earned', st.total >= 3),
      jsonb_build_object('badge', 'weeklyStreak',
        'is_earned', st.best_streak >= 4),
      jsonb_build_object('badge', 'knowledgeAmbassador',
        'is_earned', st.total >= 5,
        'progress', least(st.total, 5), 'target', 5)
    ),
    'rating', (
      select round(avg(r.stars), 1) from public.session_ratings r, me
      where r.session_id in (select id from done) and r.rater_id <> me.id
    ),
    'monthly_goal', (select monthly_goal from public.profiles, me
                     where profiles.id = me.id)
  )
  from stats st;
$$;

-- الجلسات التي انتهت قبل يوم ولم تكتمل: تُكمل، ومن قيّم منها يُشعر بنقاطه.
-- بلا تقييم من أحد تُغلق أيضاً فلا تبقى «بانتظار تقييمك» للأبد.
create function public.close_unrated_sessions()
returns void
language sql security definer set search_path = ''
as $$
  with closed as (
    update public.sessions s
    set status = 'completed', completed_at = now()
    where s.status = 'upcoming'
      and s.starts_at + make_interval(mins => s.duration_minutes)
        + interval '1 day' < now()
    returning s.id
  )
  select public.notify(r.rater_id, 'pointsEarned', c.id::text,
    jsonb_build_object('points', 100))
  from closed c join public.session_ratings r on r.session_id = c.id;
$$;

revoke execute on function public.close_unrated_sessions()
  from public, anon, authenticated;

-- كل ساعة، فتُغلق الجلسة خلال ساعة من مرور يوم على نهايتها.
select cron.schedule('halqa-close-unrated', '0 * * * *',
  'select public.close_unrated_sessions()');

-- إنجازات الطالب الحالي بشكل AchievementsModel.fromMap: سجل التبادلات
-- المكتملة (بتقييم الطرفين)، والأوسمة الأربعة محسوبة هنا، والتقييم الذي
-- تلقاه، وهدفه الشهري. security definer لنفس سبب account_stats: تقييمات
-- الزميل مخفية بالسياسات، والدالة لا تعيد إلا بيانات صاحب الجلسة.
-- TODO(points): 100 نقطة لكل تبادل، وشروط الأوسمة من نصوصها في التصميم،
-- مؤقتاً حتى تُعتمد قواعد النقاط والأوسمة النهائية.

create function public.my_achievements()
returns jsonb
language sql stable security definer set search_path = ''
as $$
  with me as (select auth.uid() as id),
  done as (
    select s.*, (s.sender_id = me.id) as i_sent
    from public.sessions s, me
    where s.status = 'completed' and me.id in (s.sender_id, s.receiver_id)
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

revoke execute on function public.my_achievements() from public, anon;
grant execute on function public.my_achievements() to authenticated;

-- أرقام حساب الطالب الحالي في استدعاء واحد: التبادلات المكتملة، والنقاط،
-- ومتوسط التقييم الذي تلقاه، والطلبات الواردة المنتظرة.
-- security definer لأن تقييمات الزميل لا تظهر بالسياسات قبل إرسال الطرفين،
-- والدالة لا تعيد إلا أرقام صاحب الجلسة نفسه.

create function public.account_stats()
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
  )
  select
    (select count(*)::int from done),
    -- 100 نقطة لكل تبادل مكتمل، كما يعرضها سجل النقاط الحالي.
    -- TODO(points): قواعد النقاط والأوسمة النهائية مؤجلة.
    (select count(*)::int * 100 from done),
    (select round(avg(r.stars), 1) from public.session_ratings r, me
      where r.session_id in (select id from done) and r.rater_id <> me.id),
    (select count(*)::int from public.exchange_requests q, me
      where q.receiver_id = me.id and q.status = 'pending'
        and q.starts_at > now());
$$;

revoke execute on function public.account_stats() from public, anon;
grant execute on function public.account_stats() to authenticated;

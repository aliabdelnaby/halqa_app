-- قوائم المدير على صفحات: كل دالة تأخذ p_limit وp_offset (والتطبيق يطلب
-- عنصراً زائداً ليعرف إن بقي غيرها)، والتصفية صارت على الخادم لأن الجهاز لم
-- يعد يملك القائمة كاملة. وعدّادات التبويبات الفرعية وعدد الطلاب من
-- admin_list_counts() لأن الصفحة لا تعرف المجموع.
-- الإشعارات ورسائل الشات تُقرأ من جدوليهما مباشرة بـ range فلا تحتاج دوال.

-- الحد الأعلى لصفحة واحدة، حتى لا يطلب أحد القائمة كلها.
create function public.page_limit(p_limit integer)
returns integer
language sql immutable set search_path = ''
as $$ select least(greatest(coalesce(p_limit, 20), 1), 101); $$;

drop function public.admin_students();
create function public.admin_students(
  p_query text default '',
  p_filter text default 'all',
  p_limit integer default 21,
  p_offset integer default 0
)
returns table (
  id uuid,
  username text,
  display_name text,
  stage text,
  grade smallint,
  gender text,
  suspended boolean,
  exchanges integer,
  open_reports integer
)
language sql stable security definer set search_path = ''
as $$
  -- البحث كـ AdminStudentModel.matches: اسم المستخدم أو الاسم، بلا «@» أولى.
  with q as (
    select lower(regexp_replace(trim(coalesce(p_query, '')), '^@', '')) as text
  )
  select p.id, p.username, p.display_name, p.stage, p.grade, sp.gender,
    p.suspended_at is not null,
    (select count(*)::integer from public.sessions s
      where s.status = 'completed' and p.id in (s.sender_id, s.receiver_id)),
    (select count(*)::integer from public.student_reports r
      where r.reported_id = p.id and r.status = 'open')
  from public.profiles p
  join public.student_private sp on sp.id = p.id
  cross join q
  where public.is_staff()
    and p.role = 'student' and p.consents_accepted_at is not null
    and (q.text = ''
      or position(q.text in lower(coalesce(p.username, ''))) > 0
      or position(q.text in lower(coalesce(p.display_name, ''))) > 0)
    and case coalesce(p_filter, 'all')
      when 'male' then sp.gender = 'male'
      when 'female' then sp.gender = 'female'
      when 'suspended' then p.suspended_at is not null
      else true
    end
  order by p.created_at desc, p.id
  limit public.page_limit(p_limit) offset greatest(coalesce(p_offset, 0), 0);
$$;

drop function public.admin_reports();
create function public.admin_reports(
  p_status text default 'open',
  p_limit integer default 21,
  p_offset integer default 0
)
returns table (
  id uuid,
  reason text,
  note text,
  status text,
  created_at timestamptz,
  closed_at timestamptz,
  reporter_username text,
  reported_id uuid,
  reported_username text,
  reported_name text,
  reported_suspended boolean,
  reported_open_reports integer,
  chat_sessions integer
)
language sql stable security definer set search_path = ''
as $$
  select r.id, r.reason, r.note, r.status, r.created_at, r.closed_at,
    reporter.username, r.reported_id, reported.username, reported.display_name,
    reported.suspended_at is not null,
    (select count(*)::integer from public.student_reports o
      where o.reported_id = r.reported_id and o.status = 'open'),
    public.report_chat_sessions(r.reporter_id, r.reported_id)
  from public.student_reports r
  left join public.profiles reporter on reporter.id = r.reporter_id
  left join public.profiles reported on reported.id = r.reported_id
  where public.is_staff() and r.status = p_status
  order by r.created_at desc, r.id
  limit public.page_limit(p_limit) offset greatest(coalesce(p_offset, 0), 0);
$$;

drop function public.admin_support_requests();
create function public.admin_support_requests(
  p_status text default 'inReview',
  p_limit integer default 21,
  p_offset integer default 0
)
returns table (
  id uuid,
  type text,
  subject text,
  details text,
  status text,
  created_at timestamptz,
  resolved_at timestamptz,
  admin_reply text,
  requester_id uuid,
  requester_username text,
  requester_name text,
  requester_gender text
)
language sql stable security definer set search_path = ''
as $$
  select r.id, r.type, r.subject, r.details, r.status, r.created_at,
    r.resolved_at, r.admin_reply, r.requester_id, p.username, p.display_name,
    sp.gender
  from public.support_requests r
  left join public.profiles p on p.id = r.requester_id
  left join public.student_private sp on sp.id = r.requester_id
  where public.is_staff() and r.status = p_status
  order by r.created_at desc, r.id
  limit public.page_limit(p_limit) offset greatest(coalesce(p_offset, 0), 0);
$$;

drop function public.admin_pending_skills();
create function public.admin_pending_skills(
  p_limit integer default 21,
  p_offset integer default 0
)
returns table (
  id uuid,
  kind text,
  title text,
  created_at timestamptz,
  owner_id uuid,
  owner_username text,
  owner_name text
)
language sql stable security definer set search_path = ''
as $$
  select s.id, s.kind, s.custom_title, s.created_at, s.owner_id, p.username,
    p.display_name
  from public.skills s
  join public.profiles p on p.id = s.owner_id
  where public.is_staff() and s.subject_id is null and s.reviewed_at is null
  order by s.created_at desc, s.id
  limit public.page_limit(p_limit) offset greatest(coalesce(p_offset, 0), 0);
$$;

drop function public.admin_alerts();
create function public.admin_alerts(
  p_limit integer default 21,
  p_offset integer default 0
)
returns table (
  id uuid, type text, student_id uuid, username text, display_name text,
  target_id text, value int, created_at timestamptz, is_read boolean
)
language sql stable security definer set search_path = ''
as $$
  select a.id, a.type, a.student_id, p.username, p.display_name,
    a.target_id, a.value, a.created_at, a.read_at is not null
  from public.admin_alerts a
  left join public.profiles p on p.id = a.student_id
  where public.is_staff()
  order by a.created_at desc, a.id
  limit public.page_limit(p_limit) offset greatest(coalesce(p_offset, 0), 0);
$$;

-- عدّادات التبويبات الفرعية («مفتوحة 3 / مغلقة 12») وعدد الطلاب في الرأس.
create function public.admin_list_counts()
returns jsonb
language sql stable security definer set search_path = ''
as $$
  select case when public.is_staff() then jsonb_build_object(
    'students', (select count(*) from public.profiles
      where role = 'student' and consents_accepted_at is not null),
    'open_reports', (select count(*) from public.student_reports
      where status = 'open'),
    'closed_reports', (select count(*) from public.student_reports
      where status = 'closed'),
    'support_in_review', (select count(*) from public.support_requests
      where status = 'inReview'),
    'support_resolved', (select count(*) from public.support_requests
      where status = 'resolved')
  ) end;
$$;

revoke execute on function public.page_limit(integer) from public, anon;
revoke execute on function public.admin_students(text, text, integer, integer)
  from public, anon;
revoke execute on function public.admin_reports(text, integer, integer)
  from public, anon;
revoke execute on function public.admin_support_requests(text, integer, integer)
  from public, anon;
revoke execute on function public.admin_pending_skills(integer, integer)
  from public, anon;
revoke execute on function public.admin_alerts(integer, integer)
  from public, anon;
revoke execute on function public.admin_list_counts() from public, anon;

grant execute on function public.page_limit(integer) to authenticated;
grant execute on function public.admin_students(text, text, integer, integer)
  to authenticated;
grant execute on function public.admin_reports(text, integer, integer)
  to authenticated;
grant execute on function public.admin_support_requests(text, integer, integer)
  to authenticated;
grant execute on function public.admin_pending_skills(integer, integer)
  to authenticated;
grant execute on function public.admin_alerts(integer, integer)
  to authenticated;
grant execute on function public.admin_list_counts() to authenticated;

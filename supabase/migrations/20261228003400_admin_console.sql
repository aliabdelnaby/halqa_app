-- واجهة المدير داخل التطبيق (حساب role = admin يدخل من صفحة الدخول العادية
-- فتفتح واجهته بدل تبويبات الطالب). كلها دوال للمدير وحده (is_staff)، لأن
-- ملفات الطلاب من الجنس الآخر لا تُقرأ بالسياسات العادية.
--
-- إنشاء حساب المدير (مرة واحدة):
--   1. Authentication > Users > Add user: البريد وكلمة المرور، مع
--      «Auto Confirm User». لا يُنشأ له ملف طالب (انظر handle_new_user).
--   2. في SQL Editor (غيّر البريد واسم المستخدم):
--      insert into public.profiles (id, username, role, display_name)
--      select id, 'halqa_admin', 'admin', 'مدير حلقة'
--      from auth.users where email = 'admin@example.com';

-- ─── الحساب المُنشأ من لوحة Supabase بلا اسم مستخدم: بلا ملف طالب ───
-- التسجيل من التطبيق يرسل username وgender دائماً، فهذا لحسابات المدير فقط.
create or replace function public.handle_new_user()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  if new.raw_user_meta_data ->> 'username' is null then
    return new;
  end if;
  insert into public.profiles (id, username)
  values (new.id, new.raw_user_meta_data ->> 'username');
  insert into public.student_private (id, gender)
  values (new.id, new.raw_user_meta_data ->> 'gender');
  return new;
end;
$$;

-- ─── أرقام الرئيسية ───
-- الطلاب = من أكمل التسجيل (وافق على الشروط). لغير المدير ترجع null.
create function public.admin_overview()
returns jsonb
language sql stable security definer set search_path = ''
as $$
  with students as (
    select p.id, p.created_at, p.suspended_at, s.gender
    from public.profiles p
    join public.student_private s on s.id = p.id
    where p.role = 'student' and p.consents_accepted_at is not null
  )
  select case when public.is_staff() then jsonb_build_object(
    'students', (select count(*) from students),
    'male_students', (select count(*) from students where gender = 'male'),
    'female_students',
      (select count(*) from students where gender = 'female'),
    'new_students_week', (select count(*) from students
      where created_at > now() - interval '7 days'),
    'suspended_students',
      (select count(*) from students where suspended_at is not null),
    'pending_requests', (select count(*) from public.exchange_requests
      where status = 'pending' and starts_at > now()),
    'upcoming_sessions', (select count(*) from public.sessions
      where status = 'upcoming' and starts_at > now()),
    'completed_sessions', (select count(*) from public.sessions
      where status = 'completed'),
    'open_reports', (select count(*) from public.student_reports
      where status = 'open'),
    'open_support', (select count(*) from public.support_requests
      where status = 'inReview')
  ) end;
$$;

revoke execute on function public.admin_overview() from public, anon;
grant execute on function public.admin_overview() to authenticated;

-- ─── بلاغات الطلاب (قائمة ⋮): المراجعة والإغلاق وإيقاف الحساب ───
-- الإيقاف يمر بمشغّل cancel_on_suspend كما من لوحة Supabase.

-- البلاغات الأحدث أولاً بأسماء الطرفين وحالة إيقاف المُبلَّغ عنه وعدد بلاغاته
-- المفتوحة. لغير المدير ترجع فارغة.
create function public.admin_reports()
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
  reported_open_reports integer
)
language sql stable security definer set search_path = ''
as $$
  select r.id, r.reason, r.note, r.status, r.created_at, r.closed_at,
    reporter.username, r.reported_id, reported.username, reported.display_name,
    reported.suspended_at is not null,
    (select count(*)::integer from public.student_reports o
      where o.reported_id = r.reported_id and o.status = 'open')
  from public.student_reports r
  left join public.profiles reporter on reporter.id = r.reporter_id
  left join public.profiles reported on reported.id = r.reported_id
  where public.is_staff()
  order by r.created_at desc
  limit 300;
$$;

create function public.admin_close_report(p_report uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_staff() then
    raise exception 'not_allowed';
  end if;
  update public.student_reports
  set status = 'closed', closed_at = now()
  where id = p_report and status = 'open';
end;
$$;

-- الإيقاف للطلاب فقط (لا يوقف المدير مديراً)، ووقت الإيقاف الأول يبقى إن
-- تكرر الطلب.
create function public.admin_set_suspended(p_student uuid, p_suspended boolean)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_staff() then
    raise exception 'not_allowed';
  end if;
  update public.profiles
  set suspended_at = case
    when p_suspended then coalesce(suspended_at, now()) else null end
  where id = p_student and role = 'student';
end;
$$;

revoke execute on function public.admin_reports() from public, anon;
revoke execute on function public.admin_close_report(uuid) from public, anon;
revoke execute on function public.admin_set_suspended(uuid, boolean)
  from public, anon;
grant execute on function public.admin_reports() to authenticated;
grant execute on function public.admin_close_report(uuid) to authenticated;
grant execute on function public.admin_set_suspended(uuid, boolean)
  to authenticated;

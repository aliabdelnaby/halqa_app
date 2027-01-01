-- تنبيهات المدير: ما يحدث ولا يدخل أي قائمة مراجعة، فلا يعرفه المدير إلا
-- بفتح بيانات كل طالب. تكتبها مشغّلات على الجداول نفسها حين يبلغ الطالب حداً،
-- والحدود في app_settings (مفاتيح alert_*) يعدّلها المدير من Table Editor.
-- التنبيه نفسه (النوع والطالب والهدف) لا يتكرر خلال 7 أيام.
-- لا عقوبة تلقائية: التنبيه يفتح بيانات الطالب والمدير يقرر.

insert into public.app_settings (key, value) values
  ('alert_reports_count', '3'),        -- بلاغات مفتوحة من طلاب مختلفين
  ('alert_session_soon_hours', '24'),  -- بلاغ وبين الطرفين جلسة خلال كذا ساعة
  ('alert_no_shows', '2'),             -- «زميلي لم يحضر» عليه
  ('alert_blocks_count', '3'),         -- طلاب حظروه
  ('alert_rejections_week', '5'),      -- طلبات رُفضت له خلال 7 أيام
  ('alert_contact_attempts', '3'),     -- محاولات نشر رقم أو رابط خلال يوم
  ('alert_low_ratings', '3'),          -- تقييمات بنجمة أو نجمتين
  ('alert_screenshots', '3'),          -- جلسات مختلفة أخذ فيها لقطة شاشة
  ('alert_late_cancels', '2'),         -- إلغاءات متأخرة خلال 30 يوماً
  ('alert_late_cancel_hours', '2'),    -- الإلغاء قبل الموعد بأقل من كذا ساعة
  ('alert_stale_hours', '48')          -- بلاغ أو طلب دعم بلا رد
on conflict (key) do nothing;

create function public.alert_setting(p_key text, p_default int)
returns int
language sql stable security definer set search_path = ''
as $$
  select coalesce(
    (select (value #>> '{}')::int from public.app_settings where key = p_key),
    p_default);
$$;

create table public.admin_alerts (
  id uuid primary key default gen_random_uuid(),
  type text not null check (type in (
    'manyReports', 'reportBeforeSession', 'repeatOffender',
    'repeatedNoShows', 'manyBlocks', 'manyRejections', 'contactAttempts',
    'lowRatings', 'repeatedScreenshots', 'lateCancellations',
    'staleReport', 'staleSupport'
  )),
  -- الطالب المعني (null لتنبيه بلاغ أو طلب دعم بلا رد).
  student_id uuid references public.profiles (id) on delete cascade,
  -- الجلسة أو البلاغ أو طلب الدعم حسب النوع.
  target_id text,
  -- الرقم الذي بلغه (عدد البلاغات، الساعات...).
  value int,
  created_at timestamptz not null default now(),
  read_at timestamptz
);

create index admin_alerts_created_idx on public.admin_alerts (created_at desc);

-- لا سياسات: تُقرأ وتُكتب عبر الدوال فقط.
alter table public.admin_alerts enable row level security;

-- سجل الإيقاف، لأن suspended_at يُمسح عند إعادة الحساب فيضيع أنه أُوقف.
create table public.suspension_log (
  student_id uuid not null references public.profiles (id) on delete cascade,
  suspended_at timestamptz not null default now()
);
alter table public.suspension_log enable row level security;

insert into public.suspension_log (student_id, suspended_at)
select id, suspended_at from public.profiles where suspended_at is not null;

-- محاولات نشر وسيلة تواصل في الشات (الفلتر يمنعها في التطبيق قبل الإرسال).
create table public.contact_attempts (
  student_id uuid not null references public.profiles (id) on delete cascade,
  created_at timestamptz not null default now()
);
alter table public.contact_attempts enable row level security;

create function public.raise_admin_alert(
  p_type text, p_student uuid, p_target text, p_value int
) returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if exists (
    select 1 from public.admin_alerts a
    where a.type = p_type
      and a.student_id is not distinct from p_student
      and a.target_id is not distinct from p_target
      and a.created_at > now() - interval '7 days'
  ) then
    return;
  end if;
  insert into public.admin_alerts (type, student_id, target_id, value)
  values (p_type, p_student, p_target, p_value);
end;
$$;

-- ─── البلاغ: كثرة البلاغات، وجلسة قريبة، ومخالف سبق إيقافه ───
create function public.alerts_on_report()
returns trigger
language plpgsql security definer set search_path = ''
as $$
declare
  v_count int;
  v_session record;
begin
  if new.reported_id is null then
    return new;
  end if;

  select count(distinct r.reporter_id) into v_count
  from public.student_reports r
  where r.reported_id = new.reported_id and r.status = 'open';
  if v_count >= public.alert_setting('alert_reports_count', 3) then
    perform public.raise_admin_alert(
      'manyReports', new.reported_id, null, v_count);
  end if;

  select s.id, s.starts_at into v_session
  from public.sessions s
  where s.status = 'upcoming' and s.starts_at > now()
    and s.starts_at <= now() + make_interval(
      hours => public.alert_setting('alert_session_soon_hours', 24))
    and ((s.sender_id = new.reporter_id and s.receiver_id = new.reported_id)
      or (s.sender_id = new.reported_id and s.receiver_id = new.reporter_id))
  order by s.starts_at
  limit 1;
  if found then
    perform public.raise_admin_alert('reportBeforeSession', new.reported_id,
      v_session.id::text,
      ceil(extract(epoch from v_session.starts_at - now()) / 3600)::int);
  end if;

  select count(*) into v_count
  from public.suspension_log l where l.student_id = new.reported_id;
  if v_count > 0 and exists (
    select 1 from public.profiles p
    where p.id = new.reported_id and p.suspended_at is null
  ) then
    perform public.raise_admin_alert(
      'repeatOffender', new.reported_id, new.id::text, v_count);
  end if;
  return new;
end;
$$;

create trigger student_reports_admin_alerts
  after insert on public.student_reports
  for each row execute function public.alerts_on_report();

-- ─── إلغاء الجلسة: الغياب المتكرر، والإلغاء المتأخر المتكرر ───
-- الإلغاء التلقائي (الحظر والإيقاف) سببه other بلا نص فلا يُحسب.
create function public.alerts_on_session_cancel()
returns trigger
language plpgsql security definer set search_path = ''
as $$
declare
  v_absent uuid;
  v_count int;
  v_late interval := make_interval(
    hours => public.alert_setting('alert_late_cancel_hours', 2));
begin
  if new.status <> 'cancelled' or old.status = 'cancelled' then
    return new;
  end if;

  if new.cancel_reason = 'peerNoShow' then
    v_absent := case when new.cancelled_by = new.sender_id
      then new.receiver_id else new.sender_id end;
    if v_absent is null then
      return new;
    end if;
    select count(*) into v_count
    from public.sessions s
    where s.status = 'cancelled' and s.cancel_reason = 'peerNoShow'
      and v_absent in (s.sender_id, s.receiver_id)
      and s.cancelled_by is distinct from v_absent;
    if v_count >= public.alert_setting('alert_no_shows', 2) then
      perform public.raise_admin_alert(
        'repeatedNoShows', v_absent, null, v_count);
    end if;
  elsif new.cancelled_by is not null
    and (new.cancel_reason in ('scheduleConflict', 'emergency')
      or new.cancel_note is not null)
    and new.starts_at - coalesce(new.cancelled_at, now()) < v_late then
    select count(*) into v_count
    from public.sessions s
    where s.status = 'cancelled' and s.cancelled_by = new.cancelled_by
      and (s.cancel_reason in ('scheduleConflict', 'emergency')
        or s.cancel_note is not null)
      and s.starts_at - s.cancelled_at < v_late
      and s.cancelled_at > now() - interval '30 days';
    if v_count >= public.alert_setting('alert_late_cancels', 2) then
      perform public.raise_admin_alert(
        'lateCancellations', new.cancelled_by, null, v_count);
    end if;
  end if;
  return new;
end;
$$;

create trigger sessions_admin_alerts
  after update of status on public.sessions
  for each row execute function public.alerts_on_session_cancel();

-- ─── الحظر: حظره أكثر من طالب ───
create function public.alerts_on_block()
returns trigger
language plpgsql security definer set search_path = ''
as $$
declare
  v_count int;
begin
  select count(*) into v_count
  from public.blocks b where b.blocked_id = new.blocked_id;
  if v_count >= public.alert_setting('alert_blocks_count', 3) then
    perform public.raise_admin_alert(
      'manyBlocks', new.blocked_id, null, v_count);
  end if;
  return new;
end;
$$;

create trigger blocks_admin_alerts
  after insert on public.blocks
  for each row execute function public.alerts_on_block();

-- ─── التقييم: تقييمات منخفضة متكررة لمن قيّمه زملاؤه ───
create function public.alerts_on_rating()
returns trigger
language plpgsql security definer set search_path = ''
as $$
declare
  v_rated uuid;
  v_count int;
begin
  if new.stars > 2 then
    return new;
  end if;
  select case when s.sender_id = new.rater_id
    then s.receiver_id else s.sender_id end into v_rated
  from public.sessions s where s.id = new.session_id;
  if v_rated is null then
    return new;
  end if;
  select count(*) into v_count
  from public.session_ratings r
  join public.sessions s on s.id = r.session_id
  where v_rated in (s.sender_id, s.receiver_id)
    and r.rater_id <> v_rated and r.stars <= 2;
  if v_count >= public.alert_setting('alert_low_ratings', 3) then
    perform public.raise_admin_alert('lowRatings', v_rated, null, v_count);
  end if;
  return new;
end;
$$;

create trigger session_ratings_admin_alerts
  after insert on public.session_ratings
  for each row execute function public.alerts_on_rating();

-- ─── الطلبات: رفض متكرر خلال أسبوع (إزعاج بالطلبات) ───
create function public.alerts_on_request_rejected()
returns trigger
language plpgsql security definer set search_path = ''
as $$
declare
  v_count int;
begin
  if new.status <> 'rejected' or old.status <> 'pending'
    or new.sender_id is null then
    return new;
  end if;
  select count(*) into v_count
  from public.exchange_requests r
  where r.sender_id = new.sender_id and r.status = 'rejected'
    and r.responded_at > now() - interval '7 days';
  if v_count >= public.alert_setting('alert_rejections_week', 5) then
    perform public.raise_admin_alert(
      'manyRejections', new.sender_id, null, v_count);
  end if;
  return new;
end;
$$;

create trigger exchange_requests_admin_alerts
  after update of status on public.exchange_requests
  for each row execute function public.alerts_on_request_rejected();

-- ─── لقطات الشاشة في جلسات مختلفة ───
create function public.alerts_on_screenshot()
returns trigger
language plpgsql security definer set search_path = ''
as $$
declare
  v_count int;
begin
  if new.kind <> 'screenshot' then
    return new;
  end if;
  select count(distinct m.session_id) into v_count
  from public.session_messages m
  where m.sender_id = new.sender_id and m.kind = 'screenshot';
  if v_count >= public.alert_setting('alert_screenshots', 3) then
    perform public.raise_admin_alert(
      'repeatedScreenshots', new.sender_id, null, v_count);
  end if;
  return new;
end;
$$;

create trigger session_messages_admin_alerts
  after insert on public.session_messages
  for each row execute function public.alerts_on_screenshot();

-- ─── سجل الإيقاف ───
create function public.log_suspension()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  insert into public.suspension_log (student_id) values (new.id);
  return new;
end;
$$;

create trigger profiles_log_suspension
  after update of suspended_at on public.profiles
  for each row
  when (old.suspended_at is null and new.suspended_at is not null)
  execute function public.log_suspension();

-- ─── محاولة نشر وسيلة تواصل: يستدعيها التطبيق حين يمنعها الفلتر ───
create function public.log_contact_attempt()
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  v_count int;
begin
  if auth.uid() is null then
    return;
  end if;
  delete from public.contact_attempts
  where student_id = auth.uid() and created_at < now() - interval '1 day';
  insert into public.contact_attempts (student_id) values (auth.uid());
  select count(*) into v_count
  from public.contact_attempts where student_id = auth.uid();
  if v_count >= public.alert_setting('alert_contact_attempts', 3) then
    perform public.raise_admin_alert(
      'contactAttempts', auth.uid(), null, v_count);
  end if;
end;
$$;

-- ─── بلاغ أو طلب دعم بلا رد (كل ساعة) ───
create function public.raise_stale_alerts()
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  v_after interval := make_interval(
    hours => public.alert_setting('alert_stale_hours', 48));
  r record;
begin
  for r in
    select id, created_at from public.student_reports
    where status = 'open' and created_at < now() - v_after
  loop
    perform public.raise_admin_alert('staleReport', null, r.id::text,
      (extract(epoch from now() - r.created_at) / 3600)::int);
  end loop;
  for r in
    select id, created_at from public.support_requests
    where status = 'inReview' and created_at < now() - v_after
  loop
    perform public.raise_admin_alert('staleSupport', null, r.id::text,
      (extract(epoch from now() - r.created_at) / 3600)::int);
  end loop;
end;
$$;

select cron.schedule('halqa-stale-alerts', '30 * * * *',
  $$ select public.raise_stale_alerts(); $$);

-- ─── قراءة المدير ───
create function public.admin_alerts()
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
  order by a.created_at desc
  limit 100;
$$;

create function public.admin_read_alert(p_alert uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_staff() then
    raise exception 'not_allowed';
  end if;
  update public.admin_alerts set read_at = now()
  where id = p_alert and read_at is null;
end;
$$;

create function public.admin_read_all_alerts()
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_staff() then
    raise exception 'not_allowed';
  end if;
  update public.admin_alerts set read_at = now() where read_at is null;
end;
$$;

-- الأرقام نفسها مع عدد التنبيهات غير المقروءة لنقطة الجرس.
create or replace function public.admin_overview()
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
      where status = 'inReview'),
    'pending_skills', (select count(*) from public.skills
      where subject_id is null and reviewed_at is null),
    'unread_alerts', (select count(*) from public.admin_alerts
      where read_at is null)
  ) end;
$$;

-- دوال المشغّلات والدوال الداخلية لا يستدعيها أحد مباشرة.
revoke execute on function public.alert_setting(text, int)
  from public, anon, authenticated;
revoke execute on function public.raise_admin_alert(text, uuid, text, int)
  from public, anon, authenticated;
revoke execute on function public.raise_stale_alerts()
  from public, anon, authenticated;
revoke execute on function public.alerts_on_report()
  from public, anon, authenticated;
revoke execute on function public.alerts_on_session_cancel()
  from public, anon, authenticated;
revoke execute on function public.alerts_on_block()
  from public, anon, authenticated;
revoke execute on function public.alerts_on_rating()
  from public, anon, authenticated;
revoke execute on function public.alerts_on_request_rejected()
  from public, anon, authenticated;
revoke execute on function public.alerts_on_screenshot()
  from public, anon, authenticated;
revoke execute on function public.log_suspension()
  from public, anon, authenticated;

revoke execute on function public.log_contact_attempt() from public, anon;
revoke execute on function public.admin_alerts() from public, anon;
revoke execute on function public.admin_read_alert(uuid) from public, anon;
revoke execute on function public.admin_read_all_alerts() from public, anon;

grant execute on function public.log_contact_attempt() to authenticated;
grant execute on function public.admin_alerts() to authenticated;
grant execute on function public.admin_read_alert(uuid) to authenticated;
grant execute on function public.admin_read_all_alerts() to authenticated;
grant execute on function public.admin_overview() to authenticated;
